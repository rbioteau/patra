import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patra/src/api/client_identity.dart';
import 'package:patra/src/api/kavita_client.dart';
import 'package:patra/src/api/models.dart';
import 'package:patra/src/app.dart';
import 'package:patra/src/auth/session.dart';
import 'package:patra/src/catalogue/catalogue_provider.dart';
import 'package:patra/src/downloads/downloads_provider.dart';
import 'package:patra/src/downloads/downloads_service.dart';
import 'package:patra/src/features/login/login_screen.dart';
import 'package:patra/src/features/profiles/profile_picker_screen.dart';

import 'test_support.dart';

/// A Kavita server with one library and one series.
class _StubAdapter implements HttpClientAdapter {
  /// Every page of a chapter the app has asked for, which is what "nothing is
  /// fetched before the reader has answered" is measured in.
  final pages = <int>[];

  /// Holds every page request open, so a test can look at the app in the
  /// middle of a fetch.
  Completer<void>? gate;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    ResponseBody json(Object body) => ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
    if (options.path == '/api/Reader/image') {
      pages.add(int.parse('${options.queryParameters['page']}'));
      if (gate case final held?) await held.future;
      return ResponseBody.fromBytes(
        List<int>.filled(4, 9),
        200,
        headers: {
          Headers.contentTypeHeader: ['image/jpeg'],
        },
      );
    }
    return switch (options.path) {
      '/api/Library/libraries' => json([
        {'id': 1, 'name': 'Mangas', 'type': 0},
      ]),
      '/api/Series/on-deck' => json([
        {
          'id': 5,
          'name': 'Blame!',
          'libraryId': 1,
          'pages': 200,
          'pagesRead': 40,
        },
      ]),
      _ => json(const <Object>[]),
    };
  }

  @override
  void close({bool force = false}) {}
}

final _profile = Profile(
  baseUrl: 'https://kavita.example',
  accountId: 1,
  username: 'romain',
  token: 'token',
  apiKey: 'key',
);

Widget _app({
  AuthState auth = const AuthState(),
  Directory? downloadsRoot,
  SignIn? signIn,
  _StubAdapter? adapter,
}) {
  final client = KavitaClient(
    baseUrl: 'https://kavita.example',
    token: 'token',
    username: 'romain',
    apiKey: 'key',
  );
  final server = adapter ?? _StubAdapter();
  client.httpClient.httpClientAdapter = server;
  client.bareHttpClient.httpClientAdapter = server;

  return ProviderScope(
    overrides: [
      testKeychain(),
      // Through `atLaunch`, as main() does: these tests say what the device
      // remembered, and the app answers with the screen that opens on it.
      initialAuthStateProvider.overrideWithValue(auth.atLaunch()),
      kavitaClientProvider.overrideWithValue(client),
      if (signIn != null) signInProvider.overrideWithValue(signIn),
      if (downloadsRoot != null) ...[
        downloadsRootProvider.overrideWithValue(downloadsRoot),
        // The catalogue is filed beside the saved chapters and needs a root
        // of its own: unrooted it asks path_provider, which on a test binding
        // never answers at all rather than failing. Beside and not inside —
        // the two stores both file by profile, and sharing a root would put
        // a spine where `DownloadsService.scan` sweeps.
        catalogueRootProvider.overrideWithValue(
          Directory('${downloadsRoot.path}/catalogue'),
        ),
      ],
    ],
    child: const PatraApp(),
  );
}

void main() {
  // Secure storage and the image cache both reach for the binding.
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('with no remembered profile, the login form is shown', (
    tester,
  ) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    // Tests run under the default 'en' locale.
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
    // Fields carry their label above them, in the section-label style.
    expect(find.text('SERVER ADDRESS'), findsOneWidget);
    expect(
      find.text('Leaf by leaf. A reader for your Kavita library.'),
      findsOneWidget,
    );
    // Not "tokens": the JWT is never written down, and what the keychain
    // holds is the account's auth key (ADR-0004). The footer is the app's
    // one claim about what it keeps, made on the screen that asks for a
    // password, so it has to be true.
    expect(
      find.textContaining('Sign-in kept in secure storage'),
      findsOneWidget,
    );
  });

  testWidgets('a lone profile needing a password lands on its own form', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        auth: AuthState(
          // Remembered but signed out: no active session, and no key left.
          profiles: [Profile(baseUrl: 'https://a.example', username: 'rb')],
        ),
      ),
    );
    await tester.pumpAndSettle();

    // No picker: there is nobody to choose between, and asking a question
    // with one answer is a tap this device never had to make.
    expect(find.byType(ProfilePickerScreen), findsNothing);
    expect(find.byType(LoginScreen), findsOneWidget);
    // The address and the name are already here; the password is the whole
    // of what is missing.
    expect(find.text('rb'), findsOneWidget);
    expect(find.text('SERVER ADDRESS'), findsNothing);
    expect(find.text('PASSWORD'), findsOneWidget);
  });

  testWidgets('the last profile needing a password is not a dead end', (
    tester,
  ) async {
    // One profile left, and it is not mine: the form comes up prefilled for
    // somebody else, on an address I may have nothing to do with. Before
    // there was a way out of it — the list this screen replaced carried an
    // add slot — and there has to be one still, or the device is somebody
    // else's for good.
    await tester.pumpWidget(
      _app(
        auth: AuthState(
          profiles: [Profile(baseUrl: 'https://a.example', username: 'lea')],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('SERVER ADDRESS'), findsNothing);
    await tester.tap(find.text('Use another server'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    // The field appears holding what was assumed, and the name stays: the
    // way out takes nothing away, so there is nothing to go back from. A
    // mistyped tap must not cost the one address this device remembers.
    expect(find.text('SERVER ADDRESS'), findsOneWidget);
    expect(find.text('https://a.example'), findsOneWidget);
    expect(find.text('lea'), findsOneWidget);
  });

  testWidgets('and the way out really reaches another server', (tester) async {
    String? signedInTo;
    await tester.pumpWidget(
      _app(
        auth: AuthState(
          profiles: [Profile(baseUrl: 'https://a.example', username: 'lea')],
        ),
        signIn:
            ({
              required String baseUrl,
              required String username,
              required Credential credential,
              ClientIdentity identity = const ClientIdentity.unknown(),
            }) async {
              signedInTo = '$username@$baseUrl';
              throw DioException(
                requestOptions: RequestOptions(path: '/api/Account/login'),
                type: DioExceptionType.connectionError,
              );
            },
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Use another server'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'https://mine.example');
    await tester.enterText(fields.at(1), 'romain');
    await tester.enterText(fields.at(2), 'hunter2');
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    // Not the assumed address, and not somebody else's name: the whole point
    // of the door is that it leads somewhere.
    expect(signedInTo, 'romain@https://mine.example');
  });

  testWidgets('a device with several profiles opens on the picker', (
    tester,
  ) async {
    // The shape this ticket exists for: somebody read last, and on a shared
    // device that is a previous reader rather than the current one.
    await tester.pumpWidget(
      _app(
        auth: AuthState(
          profiles: [
            _profile,
            Profile(
              baseUrl: 'https://kavita.example',
              accountId: 2,
              username: 'lea',
              apiKey: 'key-lea',
            ),
          ],
          activeId: _profile.id,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ProfilePickerScreen), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.text('romain'), findsOneWidget);
    expect(find.text('lea'), findsOneWidget);
  });

  testWidgets('a lone profile opens in itself even after a switch', (
    tester,
  ) async {
    final root = Directory.systemTemp.createTempSync('patra-lone-test');
    addTearDown(() => root.deleteSync(recursive: true));
    tester.view.physicalSize = const Size(1200, 2200);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    // `switchProfile` writes "nobody is active" through to the keychain, and
    // a single-profile device has nobody to switch to — so this is what its
    // every start would look like if `atLaunch` did not answer for it.
    await tester.pumpWidget(
      _app(
        auth: AuthState(profiles: [_profile]),
        downloadsRoot: root,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ProfilePickerScreen), findsNothing);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('an active session lands on the four-tab shell', (tester) async {
    final root = Directory.systemTemp.createTempSync('patra-widget-test');
    addTearDown(() => root.deleteSync(recursive: true));
    // Room for the shelves, so nothing overflows during the test.
    tester.view.physicalSize = const Size(1200, 2200);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _app(
        auth: AuthState(profiles: [_profile], activeId: _profile.id),
        downloadsRoot: root,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    for (final tab in ['Home', 'Library', 'Downloads', 'Settings']) {
      expect(find.text(tab), findsOneWidget, reason: '$tab tab is present');
    }
    // The home screen's one list rendered what the stub server is serving.
    expect(find.text('ON DECK'), findsOneWidget);
    expect(find.text('Blame!'), findsOneWidget);
    // Nothing to continue, so the hero is absent rather than empty.
    expect(find.text('CONTINUE'), findsNothing);

    await tester.tap(find.text('Downloads'));
    await tester.pumpAndSettle();
    expect(find.textContaining('No saved chapters'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Language'), findsOneWidget);
    expect(
      find.text('System'),
      findsOneWidget,
      reason: 'the language follows the device until somebody chooses one',
    );
    // Not a sign-out: there are two verbs and that was neither. The card at
    // the top of this screen switches profile; the button at the bottom of
    // it removes this one.
    expect(find.text('Sign out'), findsNothing);
  });

  testWidgets('a cold start asks before the batch goes on', (tester) async {
    final root = Directory.systemTemp.createTempSync('patra-cold-start');
    addTearDown(() => root.deleteSync(recursive: true));
    mockPathProvider();
    tester.view.physicalSize = const Size(1200, 2200);
    tester.view.devicePixelRatio = 2;
    // A status bar to pay for, so "under the app bar" is a claim with
    // something in front of it.
    tester.view.padding = const FakeViewPadding(top: 118);
    tester.view.viewPadding = const FakeViewPadding(top: 118);
    addTearDown(tester.view.reset);
    // What the previous run was closed in the middle of, written down the way
    // the queue writes it down.
    await DownloadsService(root: root, profileId: _profile.id).writeQueue({
      7: DownloadQueueRecord(
        request: const SavedChapter(
          chapterId: 7,
          seriesId: 5,
          volumeId: 1,
          libraryId: 1,
          seriesName: 'Blame!',
          title: 'Chapter 1',
          pages: 2,
          bytes: 0,
        ),
        status: DownloadQueueStatus.paused,
        priority: 0,
      ),
    });
    final server = _StubAdapter();

    await tester.pumpWidget(
      _app(
        auth: AuthState(profiles: [_profile], activeId: _profile.id),
        downloadsRoot: root,
        adapter: server,
      ),
    );
    await tester.pumpAndSettle();

    // The one question a launch asks, in words, over whatever the app opened
    // on — and not one page fetched behind it, however long it sits there.
    expect(
      find.text('One download stopped when the app closed.'),
      findsOneWidget,
    );
    expect(server.pages, isEmpty);
    // Hung under the app bar of the screen it opened on, which is what keeps
    // it off the status bar and what the notch has already been paid for —
    // the strip asks for no inset of its own, and would sit twice as low if
    // it did.
    final appBar = tester.getBottomLeft(find.byType(AppBar)).dy;
    expect(appBar, greaterThanOrEqualTo(59));
    final strip = tester.getTopLeft(
      find.text('One download stopped when the app closed.'),
    );
    expect(
      strip.dy,
      greaterThanOrEqualTo(appBar),
      reason: 'the strip hangs under the app bar, not over the status bar',
    );

    // And the tab that *lists* the copies is the answer to the strip that
    // points at them: arriving there closes the question, and the copy is
    // still paused — visiting a tab decides nothing about it.
    await tester.tap(find.text('Downloads'));
    await tester.pumpAndSettle();

    expect(
      find.text('One download stopped when the app closed.'),
      findsNothing,
      reason: 'the question is closed once the reader has seen the copies',
    );
    expect(find.text('Paused'), findsOneWidget);
    expect(find.text('Resume'), findsOneWidget);
    expect(server.pages, isEmpty);
  });

  testWidgets('a reader may open a series while the question is up', (
    tester,
  ) async {
    // The question was a `MaterialBanner`, which wraps its content in a
    // `Hero`; shown in every tab's Scaffold at once, that was two heroes with
    // one tag in one route, and pushing a screen threw. What is drawn now is
    // a plain strip, and this is the path that used to break: the reader opens
    // a series with the question still standing.
    final root = Directory.systemTemp.createTempSync('patra-strip-push-test');
    addTearDown(() => root.deleteSync(recursive: true));
    mockPathProvider();
    tester.view.physicalSize = const Size(1200, 2200);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await DownloadsService(root: root, profileId: _profile.id).writeQueue({
      7: DownloadQueueRecord(
        request: const SavedChapter(
          chapterId: 7,
          seriesId: 5,
          volumeId: 1,
          libraryId: 1,
          seriesName: 'Blame!',
          title: 'Chapter 1',
          pages: 2,
          bytes: 0,
        ),
        status: DownloadQueueStatus.paused,
        priority: 0,
      ),
    });

    await tester.pumpWidget(
      _app(
        auth: AuthState(profiles: [_profile], activeId: _profile.id),
        downloadsRoot: root,
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('One download stopped when the app closed.'),
      findsOneWidget,
    );

    // A second tab first, which is what the hero collision needed: the strip
    // stands in every screen that carries it, and two of them in one route
    // were two heroes with one tag.
    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(
      find.text('One download stopped when the app closed.'),
      findsOneWidget,
    );

    // `pumpAndSettle` is half the assertion: a hero collision is an assertion
    // error, and one would fail the test here.
    await tester.tap(find.text('Blame!').first);
    await tester.pumpAndSettle();

    expect(find.byType(BackButton), findsOneWidget);
  });

  testWidgets('leaving the foreground pauses a batch the app is running', (
    tester,
  ) async {
    final root = Directory.systemTemp.createTempSync('patra-background-test');
    addTearDown(() => root.deleteSync(recursive: true));
    mockPathProvider();
    tester.view.physicalSize = const Size(1200, 2200);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    // Every page held open, so the app is caught in the middle of the fetch.
    final server = _StubAdapter()..gate = Completer<void>();

    await tester.pumpWidget(
      _app(
        auth: AuthState(profiles: [_profile], activeId: _profile.id),
        downloadsRoot: root,
        adapter: server,
      ),
    );
    await tester.pumpAndSettle();
    final container = ProviderScope.containerOf(
      tester.element(find.byType(NavigationBar)),
    );
    unawaited(
      container
          .read(downloadsProvider.notifier)
          .save(
            const SavedChapter(
              chapterId: 7,
              seriesId: 5,
              volumeId: 1,
              libraryId: 1,
              seriesName: 'Blame!',
              title: 'Chapter 1',
              pages: 2,
              bytes: 0,
            ),
          ),
    );
    await pumpUntil(
      tester,
      () =>
          container.read(downloadsProvider).value?.inFlight.containsKey(7) ??
          false,
    );

    // The OS takes the app away. The platform's own transition is what the
    // queue listens to, so this is the whole path a device takes.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    final paused = container.read(downloadsProvider).value!;
    expect(paused.pausedByApp, contains(7));
    expect(paused.inFlight, isEmpty);
    expect(paused.failed, isEmpty);

    // And the reader coming back is not asked anything: it goes on.
    server.gate!.complete();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await pumpUntil(
      tester,
      () =>
          container.read(downloadsProvider).value?.saved.containsKey(7) ??
          false,
    );
    expect(find.textContaining('stopped when the app closed'), findsNothing);
  });

  testWidgets('the navigation bar drops its labels when they do not fit', (
    tester,
  ) async {
    final root = Directory.systemTemp.createTempSync('patra-nav-test');
    addTearDown(() => root.deleteSync(recursive: true));
    addTearDown(tester.view.reset);

    Future<NavigationBar> pumpAt(Size physicalSize) async {
      tester.view.physicalSize = physicalSize;
      tester.view.devicePixelRatio = 3;
      await tester.pumpWidget(
        _app(
          auth: AuthState(profiles: [_profile], activeId: _profile.id),
          downloadsRoot: root,
        ),
      );
      await tester.pumpAndSettle();
      return tester.widget<NavigationBar>(find.byType(NavigationBar));
    }

    // A phone in portrait: four labels cannot share the width.
    final narrow = await pumpAt(const Size(1240, 2772));
    expect(narrow.labelBehavior, NavigationDestinationLabelBehavior.alwaysHide);

    // A tablet, or the same phone in landscape: they fit.
    final wide = await pumpAt(const Size(3000, 2000));
    expect(wide.labelBehavior, NavigationDestinationLabelBehavior.alwaysShow);
  });

  group('opening a remembered profile', () {
    final remembered = Profile(
      baseUrl: 'https://kavita.example',
      accountId: 1,
      username: 'romain',
      apiKey: 'the-auth-key',
    );

    /// The other face on the device, so these run on the picker rather than
    /// on the one-profile shortcut past it.
    final other = Profile(
      baseUrl: 'https://kavita.example',
      accountId: 2,
      username: 'lea',
      apiKey: 'key-lea',
    );

    testWidgets('costs one tap and no password', (tester) async {
      final root = Directory.systemTemp.createTempSync('patra-resume-test');
      addTearDown(() => root.deleteSync(recursive: true));
      tester.view.physicalSize = const Size(1200, 2200);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);

      Map<String, String>? sentWith;
      await tester.pumpWidget(
        _app(
          auth: AuthState(profiles: [remembered, other]),
          downloadsRoot: root,
          signIn:
              ({
                required String baseUrl,
                required String username,
                required Credential credential,
                ClientIdentity identity = const ClientIdentity.unknown(),
              }) async {
                sentWith = {
                  'username': username,
                  'credential': switch (credential) {
                    PasswordCredential(:final value) => 'password $value',
                    AuthKeyCredential(:final value) => 'key $value',
                  },
                };
                return const LoginResult(
                  username: 'romain',
                  token: 'fresh-token',
                  apiKey: 'the-auth-key',
                );
              },
        ),
      );
      await tester.pumpAndSettle();

      // Both faces open with a tap: neither is marked as wanting a password.
      expect(find.text('Sign in'), findsNothing);
      await tester.tap(find.text('romain'));
      await tester.pumpAndSettle();

      expect(sentWith, {
        'username': 'romain',
        'credential': 'key the-auth-key',
      });
      expect(find.byType(NavigationBar), findsOneWidget);
    });

    testWidgets('asks for the password again once the key is refused', (
      tester,
    ) async {
      // This is the one path here that *awaits* a write: dropping the
      // credential is what the rethrow waits on, and an unmocked keychain
      // never answers on Linux.
      await tester.pumpWidget(
        _app(
          auth: AuthState(profiles: [remembered, other]),
          signIn:
              ({
                required String baseUrl,
                required String username,
                required Credential credential,
                ClientIdentity identity = const ClientIdentity.unknown(),
              }) async {
                throw DioException(
                  requestOptions: RequestOptions(path: '/api/Account/login'),
                  response: Response(
                    requestOptions: RequestOptions(path: '/api/Account/login'),
                    statusCode: 401,
                  ),
                  type: DioExceptionType.badResponse,
                );
              },
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('romain'));
      // Not `pumpAndSettle`: the form lands with the password field focused,
      // and a blinking cursor is an animation that never settles.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1000));

      // Not the bad-credentials wording: no password was sent, so nothing
      // the person typed was rejected.
      expect(
        find.text(
          'The saved sign-in for romain on kavita.example was refused. '
          'Your password is needed again.',
        ),
        findsOneWidget,
        reason: 'it names the person: a server can hold several profiles',
      );
      // The form is up knowing this person's server and name: the only thing
      // missing is the password, so the address is not asked for at all.
      expect(find.text('SERVER ADDRESS'), findsNothing);
      expect(find.text('PASSWORD'), findsOneWidget);
      expect(find.text('romain'), findsOneWidget);
    });

    testWidgets('typing the password there puts the profile back', (
      tester,
    ) async {
      // The other half of the refusal: the form is not a dead end, and what
      // it earns is a *replacement* key rather than a one-off session — the
      // next launch must not ask again.
      // This one really enters a session, so the shelves fetch and the
      // catalogue is written: without a documents directory that write asks
      // a channel nothing answers, and the test hangs rather than failing.
      mockPathProvider();
      // Refuses the stored key, accepts a typed password. Two profiles, so
      // the device opens on the picker and the refusal is earned by a tap
      // rather than by the launch.
      var asked = 0;
      await tester.pumpWidget(
        _app(
          auth: AuthState(profiles: [remembered, other]),
          signIn:
              ({
                required String baseUrl,
                required String username,
                required Credential credential,
                ClientIdentity identity = const ClientIdentity.unknown(),
              }) async {
                asked++;
                if (credential is AuthKeyCredential) {
                  throw DioException(
                    requestOptions: RequestOptions(path: '/api/Account/login'),
                    response: Response(
                      requestOptions: RequestOptions(
                        path: '/api/Account/login',
                      ),
                      statusCode: 401,
                    ),
                    type: DioExceptionType.badResponse,
                  );
                }
                return LoginResult(
                  username: username,
                  token: signedToken(1),
                  apiKey: 'a-brand-new-key',
                );
              },
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('romain'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('PASSWORD'), findsOneWidget);

      await tester.enterText(
        find.byType(TextFormField).last,
        'the-real-password',
      );
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(asked, 2, reason: 'the key first, then what was typed');
      // In, and remembered by the new key rather than the refused one.
      expect(find.byType(NavigationBar), findsOneWidget);
      final profile = tester
          .container()
          .read(authProvider)
          .profiles
          .firstWhere((p) => p.id == remembered.id);
      expect(profile.apiKey, 'a-brand-new-key');
    });

    testWidgets('opens anyway when the server cannot be reached', (
      tester,
    ) async {
      final root = Directory.systemTemp.createTempSync('patra-offline-test');
      addTearDown(() => root.deleteSync(recursive: true));
      tester.view.physicalSize = const Size(1200, 2200);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _app(
          auth: AuthState(profiles: [remembered, other]),
          downloadsRoot: root,
          signIn:
              ({
                required String baseUrl,
                required String username,
                required Credential credential,
                ClientIdentity identity = const ClientIdentity.unknown(),
              }) async {
                throw DioException(
                  requestOptions: RequestOptions(path: '/api/Account/login'),
                  type: DioExceptionType.connectionError,
                );
              },
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('romain'));
      await tester.pumpAndSettle();

      // What a saved chapter on a train is for: the key is already here, so
      // being offline is not the same fact as being refused.
      expect(find.byType(NavigationBar), findsOneWidget);
    });
  });

  testWidgets('two accounts on one server are two faces', (tester) async {
    // One address, two people, each with their own credential — and the name
    // is what tells them apart, since the host under both would be the same
    // word twice.
    await tester.pumpWidget(
      _app(
        auth: AuthState(
          profiles: [
            _profile,
            Profile(
              baseUrl: 'https://kavita.example',
              accountId: 2,
              username: 'lea',
              apiKey: 'key-lea',
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('romain'), findsOneWidget);
    expect(find.text('lea'), findsOneWidget);
    expect(find.text('kavita.example'), findsNothing);
  });

  group('adding a profile from the picker', () {
    /// Opens the picker on [profiles] and taps its add slot.
    Future<void> add(WidgetTester tester, List<Profile> profiles) async {
      await tester.pumpWidget(_app(auth: AuthState(profiles: profiles)));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add a profile'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
    }

    testWidgets('asks for a name and a password when one server is known', (
      tester,
    ) async {
      await add(tester, [
        _profile,
        Profile(
          baseUrl: 'https://kavita.example',
          accountId: 2,
          username: 'lea',
          apiKey: 'key-lea',
        ),
      ]);

      // Nobody should have to type an address the device already knows —
      // which on a family tablet is every address there is.
      expect(find.text('SERVER ADDRESS'), findsNothing);
      expect(find.text('USERNAME'), findsOneWidget);
      expect(find.text('PASSWORD'), findsOneWidget);
      // …and the way out of that assumption, for the second Kavita nobody
      // could otherwise reach.
      expect(find.text('Use another server'), findsOneWidget);
    });

    testWidgets('is a drill-down, so the system back button comes back', (
      tester,
    ) async {
      await add(tester, [
        _profile,
        Profile(
          baseUrl: 'https://kavita.example',
          accountId: 2,
          username: 'lea',
          apiKey: 'key-lea',
        ),
      ]);
      expect(find.byType(LoginScreen), findsOneWidget);

      // What Android's back button does. Reached with `go` this used to
      // leave Patra altogether, which is the failure CLAUDE.md's rule about
      // push and go is written to prevent.
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(find.byType(ProfilePickerScreen), findsOneWidget);
      expect(find.text('Add a profile'), findsOneWidget);
    });

    testWidgets('asks for the address too when several servers are known', (
      tester,
    ) async {
      await add(tester, [
        _profile,
        Profile(
          baseUrl: 'https://other.example',
          accountId: 1,
          username: 'romain',
          apiKey: 'key-other',
        ),
      ]);

      expect(find.text('SERVER ADDRESS'), findsOneWidget);
      expect(find.text('USERNAME'), findsOneWidget);
      expect(find.text('PASSWORD'), findsOneWidget);
    });
  });

  group('the server address field refuses what dio could not use', () {
    /// Types an address and submits; returns with the form settled.
    Future<void> submit(WidgetTester tester, String address) async {
      await tester.pumpWidget(_app());
      await tester.pumpAndSettle();
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), address);
      await tester.enterText(fields.at(1), 'romain');
      await tester.enterText(fields.at(2), 'hunter2');
      await tester.tap(find.text('Sign in'));
      await tester.pumpAndSettle();
    }

    const invalid = 'Enter a full address, starting with http:// or https://';

    testWidgets('a host with a port parses as a scheme, and is caught', (
      tester,
    ) async {
      // `Uri.tryParse('kavita.local:5000')` reports hasScheme = true with a
      // *scheme* of "kavita.local", so the old check passed it to dio, which
      // failed later with something nobody could act on.
      await submit(tester, 'kavita.local:5000');
      expect(find.text(invalid), findsOneWidget);
    });

    testWidgets('a scheme we cannot speak, and a scheme with no host', (
      tester,
    ) async {
      for (final address in ['ftp://kavita.lan', 'http://', 'notaurl']) {
        await submit(tester, address);
        expect(find.text(invalid), findsOneWidget, reason: address);
      }
    });

    testWidgets('a local server on plain http is a valid address', (
      tester,
    ) async {
      await submit(tester, 'http://192.168.1.10:5000');

      expect(find.text(invalid), findsNothing);
      // It got as far as the network, which in a test answers 400 — so the
      // screen shows the classified message rather than a dio dump.
      expect(find.textContaining('DioException'), findsNothing);
      expect(
        find.textContaining('192.168.1.10'),
        findsWidgets,
        reason: 'the failure should name the server that was tried',
      );
    });

    testWidgets('the refusal is what says cleartext is allowed', (
      tester,
    ) async {
      // A standing caption under the field used to say a local server may be
      // plain http, in two French lines, to everybody, in advance. The
      // message above says it too — and only to the person who has just got
      // it wrong, which is the one moment the question is being asked.
      await tester.pumpWidget(_app());
      await tester.pumpAndSettle();
      expect(find.textContaining('http://'), findsNothing);

      await submit(tester, 'kavita.local');
      expect(find.text(invalid), findsOneWidget);
      expect(invalid, contains('http://'));
    });
  });
}
