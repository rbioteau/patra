import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart'
    show
        Border,
        BoxDecoration,
        Color,
        Container,
        Icons,
        InkWell,
        ThemeData,
        ValueKey;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:patra/src/api/models.dart';
import 'package:patra/src/catalogue/catalogue_provider.dart';
import 'package:patra/src/catalogue/catalogue_store.dart';
import 'package:patra/src/downloads/downloads_service.dart';
import 'package:patra/src/downloads/network_kind.dart';
import 'package:patra/src/external_links.dart';
import 'package:patra/src/keychain.dart';
import 'package:patra/src/lock/biometrics.dart';
import 'package:patra/src/lock/profile_lock.dart';
import 'package:patra/src/settings/profile_preferences.dart';
import 'package:patra/src/settings/reading_settings.dart';
import 'package:patra/src/theme.dart';

/// Pumps until [ready], alternating frames with the real event loop.
///
/// What these suites wait on is real filesystem IO — a download writes its
/// pages and its queue through `dart:io` — and a test binding only advances
/// that inside `runAsync`: the frames drain the continuations the queue's own
/// futures leave behind, and `runAsync` is the only thing that lets the writes
/// themselves finish. A fixed frame budget would be a race even then, which is
/// why this gives up after [frames] turns rather than asserting.
Future<void> pumpUntil(
  WidgetTester tester,
  bool Function() ready, {
  int frames = 400,
}) async {
  for (var i = 0; i < frames && !ready(); i++) {
    await tester.pump(const Duration(milliseconds: 10));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5)),
    );
  }
}

/// The outward links, recorded rather than opened.
///
/// A test cannot open a browser, so this is what makes the two things that
/// can be wrong about an outward row checkable: the address it carries, and
/// whether a tap fires at all.
class MemoryLinks implements ExternalLinks {
  final opened = <String>[];

  @override
  Future<bool> open(String url) async {
    opened.add(url);
    return true;
  }
}

/// The palette the layout suites pinned at 820x1180 are drawn in: night,
/// unless the run asks for paper with `--dart-define=PATRA_PAPER=true`. CI
/// runs those suites a second time that way (`.github/workflows/build.yml`),
/// so a palette can never move a layout (#166).
const testPalette = bool.fromEnvironment('PATRA_PAPER')
    ? PatraColors.paper
    : PatraColors.night;

/// [patraTheme] in [testPalette].
ThemeData testTheme() => patraTheme(colors: testPalette);

/// The colour of the reachability dot inside Settings' profile card.
///
/// Named by its size rather than by being the only circle in the card: since
/// the card became the active profile's own, there are two circles in it and
/// the 40pt one is the face. Shared because two suites ask the same question
/// of the same widget, and they were two copies that one change broke twice.
Color serverDotColour(WidgetTester tester, {String host = 'kavita.example'}) {
  final mark = serverDot(tester, host: host);
  // A ring carries its colour on its edge, a disc and a point on their fill.
  final ring = mark.decoration as BoxDecoration?;
  if (ring != null) return (ring.border! as Border).top.color;
  final fill = (mark.child! as Container).decoration! as BoxDecoration;
  return fill.color!;
}

/// The server's state mark on the profile card in Settings — a disc where it
/// answers, a ring where it does not, a point while asking (#166) — and the
/// state it is drawn for, in its key.
Container serverDot(WidgetTester tester, {String host = 'kavita.example'}) {
  // `textContaining`: the card's second line is one `Text.rich` carrying
  // the host, the release and the status word at once, so the host is no
  // longer a text node of its own.
  final card = find
      .ancestor(of: find.textContaining(host), matching: find.byType(InkWell))
      .first;
  return tester
      .widgetList<Container>(
        find.descendant(of: card, matching: find.byType(Container)),
      )
      .firstWhere(
        (c) =>
            c.key is ValueKey<String> &&
            (c.key! as ValueKey<String>).value.startsWith('serverState:'),
      );
}

/// Points path_provider at a temp directory for the duration of a test.
///
/// Widget tests that render covers pull in cached_network_image, whose cache
/// manager asks for the temporary directory; without a handler the channel
/// throws MissingPluginException asynchronously and fails the test at a
/// random moment.
Directory mockPathProvider() {
  final dir = Directory.systemTemp.createTempSync('patra-test');
  const channel = MethodChannel('plugins.flutter.io/path_provider');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(channel, (call) async => dir.path);
  addTearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    if (dir.existsSync()) dir.deleteSync(recursive: true);
  });
  return dir;
}

/// The device's keychain, standing in for the real one: one map, and a test
/// can read back exactly what was written.
///
/// This replaces a mock of `flutter_secure_storage`'s **method channel**,
/// which fourteen suites used to carry. On a test binding that plugin has no
/// platform behind it — on Linux it reaches for libsecret through the desktop
/// implementation and simply never answers, so a `write` **hung** the test
/// rather than failing it, which reads as a stuck suite rather than a missing
/// stand-in. Nothing reaches the channel now: every store here takes a
/// [Keychain].
class MemoryKeychain implements Keychain {
  MemoryKeychain([Map<String, String>? initial]) : values = {...?initial};

  final Map<String, String> values;

  /// So a test can tell "written once" from "written on every build".
  int writes = 0;

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<Map<String, String>> readAll() async => {...values};

  @override
  Future<void> write(String key, String value) async {
    writes++;
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async => values.remove(key);
}

/// A keychain in the tree, for a test that reaches one through a provider
/// rather than building a store itself.
///
/// The same move as [testCatalogue], and the only override needed: the four
/// stateless stores are derived from [keychainProvider], so standing in for
/// it stands in for all of them. Pass a [MemoryKeychain] where the test wants
/// to seed a row or read one back.
Override testKeychain([MemoryKeychain? keychain]) =>
    keychainProvider.overrideWithValue(keychain ?? MemoryKeychain());

/// The network a download starts on. The platform is not there to ask under a
/// test binding — the question is never answered, and a tap that starts a
/// download waits on it for good — so a test that taps one says which network
/// it is on: Wi-Fi unless it asks for mobile data.
Override testNetwork({bool mobileData = false}) =>
    onMobileDataProvider.overrideWithValue(() async => mobileData);

/// A token Kavita could have signed for [accountId], which is what the app
/// reads its own account id back out of (`accountIdFrom`, the `nameid`
/// claim).
///
/// Shared because a stub that answers a sign-in with anything else makes a
/// *second* profile of the person who just signed in: `Profile.id` falls back
/// to the username when no id can be read, so the row the device already
/// held is not the row the sign-in resolves onto.
///
/// Nothing verifies the signature — the app deliberately does not either —
/// so the third segment is a word. `test/account_id_test.dart` builds its own
/// tokens rather than using this: what it tests is the reading of odd ones.
String signedToken(int accountId, {String signature = 'signature'}) {
  String segment(Object claims) =>
      base64Url.encode(utf8.encode(jsonEncode(claims))).replaceAll('=', '');
  return '${segment({'alg': 'HS512'})}.'
      '${segment({'nameid': '$accountId'})}.$signature';
}

/// A chapter already on disk under [profileId]'s store, written the way a
/// finished download is: page files first, `meta.json` last.
///
/// Shared because every fixture here has to go **through the service**. A
/// chapter directory written straight into the downloads root is what the
/// previous, profile-less layout wrote, and `scan` now deletes those rather
/// than listing them — so a hand-built path does not merely file the chapter
/// somewhere odd, it makes the test that reads it back quietly vacuous.
Future<SavedChapter> saveChapterFixture(
  Directory root,
  String profileId, {
  required int chapterId,
  String seriesName = 'Blame!',
  String title = 'Chapter 1',
  int pages = 1,
  int bytes = 3,
  int pagesRead = 0,
  int seriesId = 5,
  int volumeId = 1,
  int libraryId = 1,
  MangaFormat format = MangaFormat.unknown,
  String? language,
  String? pageHtml,
}) async {
  final chapter = SavedChapter(
    chapterId: chapterId,
    seriesId: seriesId,
    volumeId: volumeId,
    libraryId: libraryId,
    seriesName: seriesName,
    title: title,
    pages: pages,
    bytes: bytes,
    pagesRead: pagesRead,
    format: format,
    language: language,
  );
  final dir = (await DownloadsService(
    root: root,
    profileId: profileId,
  ).chapterDir(chapterId))..createSync(recursive: true);
  for (var page = 0; page < pages; page++) {
    final file = File('${dir.path}/${DownloadsService.pageFileName(page)}');
    // A book is stored as the pages the server laid its words out into, so
    // its page files are HTML rather than pictures.
    if (pageHtml == null) {
      file.writeAsBytesSync(const [0]);
    } else {
      file.writeAsStringSync(pageHtml);
    }
  }
  File('${dir.path}/meta.json').writeAsStringSync(jsonEncode(chapter.toJson()));
  return chapter;
}

/// A loaded store holding a lock per entry of [pins], on a keychain of its
/// own.
Future<ProfileLockStore> lockStore([
  Map<String, String> pins = const {},
]) async {
  final store = ProfileLockStore(keychain: MemoryKeychain());
  for (final entry in pins.entries) {
    await store.set(entry.key, entry.value);
  }
  return store;
}

/// A device that offers biometrics, or does not, and recognises whoever asks,
/// or does not — the four cases the unlock surface has to answer for, none of
/// which a test binding can produce for itself.
class FakeBiometrics implements Biometrics {
  FakeBiometrics({this.offered = false, this.recognises = false});

  final bool offered;
  final bool recognises;

  /// How many times the OS prompt was asked for, so a test can tell "the
  /// prompt was never shown" from "it was shown and refused".
  int prompts = 0;

  @override
  Future<bool> available() async => offered;

  @override
  Future<bool> prompt(String reason) async {
    prompts++;
    return recognises;
  }
}

/// A loaded preferences store on a keychain of its own, standing in for what
/// the flat keys held before anybody had a profile — all of them but the
/// reading direction, which #58 stopped this device from holding at all.
Future<ProfilePreferencesStore> preferencesStore({
  MemoryKeychain? keychain,
  bool deviceMagnify = false,
  double deviceWidthFactor = 1.0,
  double deviceBookTextSize = defaultBookTextSize,
  double deviceBookLineHeight = defaultBookLineHeight,
  Locale? deviceLanguage,
}) async {
  final store = ProfilePreferencesStore(
    keychain: keychain ?? MemoryKeychain(),
    deviceMagnify: deviceMagnify,
    deviceWidthFactor: deviceWidthFactor,
    deviceBookTextSize: deviceBookTextSize,
    deviceBookLineHeight: deviceBookLineHeight,
    deviceLanguage: deviceLanguage,
  );
  await store.load();
  return store;
}

/// One volume of one chapter, twelve pages into thirty — what a series that
/// has actually been opened leaves behind in `series/<id>.json`, and enough
/// for `resumePoint` to find a chapter genuinely under way.
///
/// Shared because more than one suite needs the same one: the catalogue's own
/// tests read it back through the store, and Home's offline tests need the
/// Continue card to have somewhere to resume from.
const catalogueVolumesFixture = [
  Volume(
    id: 1,
    name: '1',
    minNumber: 1,
    pages: 30,
    pagesRead: 12,
    chapters: [
      Chapter(
        id: 101,
        title: '',
        titleName: '',
        range: '12',
        minNumber: 12,
        pages: 30,
        pagesRead: 12,
        isSpecial: false,
        sortOrder: 12,
        format: MangaFormat.archive,
      ),
    ],
  ),
];

/// A catalogue on a temp directory, for a screen test that hands the tree a
/// client rather than signing one in.
///
/// Every fetch provider now writes what it fetched into the catalogue, and
/// the real store is keyed on the session — which these harnesses do not
/// have, exactly as they have no real client. Overriding the store is the
/// same move as overriding [kavitaClientProvider], and for the same reason:
/// what is under test is the screen, not the scoping. A test *about* the
/// scoping overrides [catalogueRootProvider] and lets the real provider key
/// the store.
Override testCatalogue({String profileId = 'test'}) {
  final root = Directory.systemTemp.createTempSync('patra-catalogue-test');
  addTearDown(() {
    if (root.existsSync()) root.deleteSync(recursive: true);
  });
  return catalogueStoreProvider.overrideWithValue(
    CatalogueStore(root: root, profileId: profileId),
  );
}

/// A server that is not there: every request fails to *reach* it.
///
/// Shared because more than one suite needs the state rather than the
/// response — a `DioException.connectionError` is what flips
/// `offlineProvider`, what `serverRetry` bounds, and what a resolved failure
/// is made of. [requests] is there so a test can tell "the catalogue
/// answered instead" from "nothing was ever asked", and [paths] so it can
/// tell what was *not* asked for — which is the only way to pin an endpoint
/// this app must never call.
class UnreachableServer implements HttpClientAdapter {
  final paths = <String>[];

  /// Derived rather than counted: two fields that can never legitimately
  /// disagree are one field and a bug waiting to be written.
  int get requests => paths.length;

  @override
  Future<ResponseBody> fetch(RequestOptions options, _, _) async {
    paths.add(options.path);
    throw DioException.connectionError(
      requestOptions: options,
      reason: 'offline',
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Switches the series screen to its sectioned view — the storyline as
/// Kavita cuts it, volumes then chapters then specials, in reading order.
///
/// The screen opens in the reading-position view, which groups the rows by
/// what is left to read and folds the finished ones away, so a test that pins
/// the sections or a row already read has to ask for them. Two taps now: the
/// orders live in a sheet, and the control that opens it is an icon — which
/// is what makes the first tap language-independent where the second one,
/// the order's own name, is not.
Future<void> showSections(WidgetTester tester) async {
  await tester.tap(find.byIcon(Icons.swap_vert));
  await tester.pumpAndSettle();
  final oldest = find.text('Oldest').evaluate().isEmpty
      ? find.text('Plus anciens')
      : find.text('Oldest');
  await tester.tap(oldest);
  await tester.pumpAndSettle();
}

/// The nearest [Opacity] above the row labelled [label] — 0.4 is the dimming
/// that says a row cannot be opened.
///
/// Shared because more than one suite asks it: the series screen dims a row
/// it will not open, and what says so is a number in the widget tree rather
/// than anything a reader is told.
double rowOpacity(WidgetTester tester, String label) => tester
    .widget<Opacity>(
      find.ancestor(of: find.text(label), matching: find.byType(Opacity)).first,
    )
    .opacity;
