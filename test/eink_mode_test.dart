import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:patra/l10n/generated/app_localizations.dart';
import 'package:patra/l10n/localization_delegates.dart';
import 'package:patra/src/api/kavita_client.dart';
import 'package:patra/src/app.dart';
import 'package:patra/src/auth/session.dart';
import 'package:patra/src/branding/patra_launch.dart';
import 'package:patra/src/downloads/downloads_provider.dart';
import 'package:patra/src/downloads/image_cache_store.dart';
import 'package:patra/src/features/launch/launch_animation.dart';
import 'package:patra/src/features/settings/settings_screen.dart';
import 'package:patra/src/keychain.dart';
import 'package:patra/src/lock/biometrics.dart';
import 'package:patra/src/lock/profile_lock.dart';
import 'package:patra/src/motion.dart';
import 'package:patra/src/settings/eink_mode.dart';
import 'package:patra/src/theme.dart';

import 'test_support.dart';

/// The e-ink mode (#164, ADR-0014): a setting of the device's, read before the
/// first frame, that reduces motion everywhere the platform's flag would.

final _romain = Profile(
  baseUrl: 'https://kavita.example',
  accountId: 1,
  username: 'romain',
  apiKey: 'key',
  token: 'token',
);

final _lea = Profile(
  baseUrl: 'https://kavita.example',
  accountId: 2,
  username: 'lea',
  apiKey: 'key2',
  token: 'token2',
);

/// A keychain that can be read from and written to by nobody.
class _BrokenKeychain implements Keychain {
  @override
  Future<String?> read(String key) => throw Exception('locked');

  @override
  Future<Map<String, String>> readAll() => throw Exception('locked');

  @override
  Future<void> write(String key, String value) => throw Exception('locked');

  @override
  Future<void> delete(String key) => throw Exception('locked');
}

Future<EinkModeStore> _store(MemoryKeychain keychain) async {
  final store = EinkModeStore(keychain);
  await store.load();
  return store;
}

/// An image cache that answers at once, without the cache manager.
class _Cache extends ImageCacheStore {
  @override
  Future<int> size() async => 0;
}

class _Adapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(RequestOptions options, _, _) async =>
      ResponseBody.fromString(
        '[]',
        200,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  @override
  void close({bool force = false}) {}
}

Future<void> _pumpSettings(WidgetTester tester, MemoryKeychain keychain) async {
  tester.view.physicalSize = const Size(780, 3000);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  final client = KavitaClient(
    baseUrl: _romain.baseUrl,
    token: 'token',
    username: 'romain',
    apiKey: 'key',
  );
  client.httpClient.httpClientAdapter = _Adapter();
  client.bareHttpClient.httpClientAdapter = _Adapter();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        testKeychain(keychain),
        testNetwork(),
        initialAuthStateProvider.overrideWithValue(
          AuthState(profiles: [_romain], activeId: _romain.id),
        ),
        kavitaClientProvider.overrideWithValue(client),
        profileLockStoreProvider.overrideWithValue(await lockStore()),
        biometricsProvider.overrideWithValue(FakeBiometrics()),
        downloadsRootProvider.overrideWithValue(mockPathProvider()),
        imageCacheStoreProvider.overrideWithValue(_Cache()),
        einkModeStoreProvider.overrideWithValue(await _store(keychain)),
      ],
      child: MaterialApp.router(
        localizationsDelegates: patraLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: patraTheme(),
        routerConfig: GoRouter(
          initialLocation: '/settings',
          routes: [
            GoRoute(
              path: '/settings',
              builder: (_, _) => const SettingsScreen(),
            ),
          ],
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('the store', () {
    test('is off on a device where nobody has chosen', () async {
      final store = await _store(MemoryKeychain());
      expect(store.isOn, isFalse);
    });

    test('keeps a choice, in both directions', () async {
      // "Off" is written rather than deleted: on a device whose maker makes
      // the mode the default (#167), an explicit no has to outrank it.
      final keychain = MemoryKeychain();
      await (await _store(keychain)).choose(true);
      expect(keychain.values['einkMode'], 'true');
      expect((await _store(keychain)).isOn, isTrue);

      await (await _store(keychain)).choose(false);
      expect(keychain.values['einkMode'], 'false');
      expect((await _store(keychain)).isOn, isFalse);
    });

    test('falls back to off where the keychain cannot be read', () async {
      final store = EinkModeStore(_BrokenKeychain());
      await store.load();
      expect(store.isOn, isFalse);
    });

    test('keeps a choice for the session it could not write', () async {
      final store = EinkModeStore(_BrokenKeychain());
      await store.choose(true);
      expect(store.isOn, isTrue);
    });

    test('writes nothing but its own row', () async {
      // Sent nowhere: the store's only dependency is the device's keychain,
      // and it touches one key of it.
      final keychain = MemoryKeychain();
      await (await _store(keychain)).choose(true);
      expect(keychain.values.keys, ['einkMode']);
    });
  });

  group('the mode', () {
    test('reduces motion', () async {
      final container = ProviderContainer(
        overrides: [
          testKeychain(),
          einkModeStoreProvider.overrideWithValue(
            await _store(MemoryKeychain({'einkMode': 'true'})),
          ),
        ],
      );
      addTearDown(container.dispose);
      expect(container.read(reduceMotionProvider), isTrue);

      await container.read(einkModeProvider.notifier).set(false);
      expect(container.read(reduceMotionProvider), isFalse);
    });

    test('belongs to the device: it survives a handover', () async {
      // `SessionScope` builds the app again on a container of its own and
      // hands it what `main()` read — the store, not the value it held then.
      final keychain = MemoryKeychain();
      final store = await _store(keychain);
      Override auth(Profile active) =>
          initialAuthStateProvider.overrideWithValue(
            AuthState(profiles: [_romain, _lea], activeId: active.id),
          );

      final his = ProviderContainer(
        overrides: [
          testKeychain(keychain),
          einkModeStoreProvider.overrideWithValue(store),
          auth(_romain),
        ],
      );
      addTearDown(his.dispose);
      await his.read(einkModeProvider.notifier).set(true);

      final hers = ProviderContainer(
        overrides: [
          testKeychain(keychain),
          einkModeStoreProvider.overrideWithValue(store),
          auth(_lea),
        ],
      );
      addTearDown(hers.dispose);
      expect(hers.read(einkModeProvider), isTrue);
    });

    test('belongs to the device: forgetting a profile keeps it', () async {
      final keychain = MemoryKeychain();
      final container = ProviderContainer(
        overrides: [
          testKeychain(keychain),
          einkModeStoreProvider.overrideWithValue(await _store(keychain)),
          initialAuthStateProvider.overrideWithValue(
            AuthState(profiles: [_romain, _lea], activeId: _romain.id),
          ),
        ],
      );
      addTearDown(container.dispose);
      await container.read(einkModeProvider.notifier).set(true);

      await container.read(authProvider.notifier).forget(_romain.id);
      expect(container.read(einkModeProvider), isTrue);
      expect(keychain.values['einkMode'], 'true');
    });
  });

  group('the gate follows it', () {
    Widget gate(EinkModeStore store) => ProviderScope(
      overrides: [
        testKeychain(),
        initialAuthStateProvider.overrideWithValue(
          const AuthState().atLaunch(),
        ),
        isLaunchProvider.overrideWithValue(false),
        einkModeStoreProvider.overrideWithValue(store),
      ],
      child: const PatraApp(),
    );

    BuildContext screen(WidgetTester tester) =>
        tester.element(find.byType(Navigator).first);

    testWidgets('from the first frame', (tester) async {
      await tester.pumpWidget(
        gate(await _store(MemoryKeychain({'einkMode': 'true'}))),
      );
      expect(MediaQuery.disableAnimationsOf(screen(tester)), isTrue);
      expect(Theme.of(screen(tester)).splashFactory, NoSplash.splashFactory);
    });

    testWidgets('and at once when it is switched', (tester) async {
      await tester.pumpWidget(gate(await _store(MemoryKeychain())));
      expect(MediaQuery.disableAnimationsOf(screen(tester)), isFalse);

      final container = ProviderScope.containerOf(screen(tester));
      await container.read(einkModeProvider.notifier).set(true);
      await tester.pump();
      expect(MediaQuery.disableAnimationsOf(screen(tester)), isTrue);
    });

    testWidgets('and so does the palette: ink on paper, night without it', (
      tester,
    ) async {
      // #166: the app is drawn in the paper palette on an e-ink panel, from
      // the first frame and at once when the mode is switched either way.
      await tester.pumpWidget(
        gate(await _store(MemoryKeychain({'einkMode': 'true'}))),
      );
      expect(PatraColors.of(screen(tester)), same(PatraColors.paper));
      expect(Theme.of(screen(tester)).brightness, Brightness.light);

      final container = ProviderScope.containerOf(screen(tester));
      await container.read(einkModeProvider.notifier).set(false);
      await tester.pump();
      expect(PatraColors.of(screen(tester)), same(PatraColors.night));
      expect(Theme.of(screen(tester)).brightness, Brightness.dark);
    });
  });

  group('switching it', () {
    testWidgets('never plays the launch again', (tester) async {
      // Switching motion off and back on must not build the app again under
      // the splash: what is under `MaterialApp`'s theme is kept, so a launch
      // that is over stays over. It played the whole animation again the
      // moment the mode was turned off, because the theme's wrapper changed
      // type and took everything under it with it.
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            testKeychain(),
            initialAuthStateProvider.overrideWithValue(
              const AuthState().atLaunch(),
            ),
            isLaunchProvider.overrideWithValue(true),
            einkModeStoreProvider.overrideWithValue(
              await _store(MemoryKeychain()),
            ),
          ],
          child: const PatraApp(),
        ),
      );
      final splash = find.byKey(patraLaunchSplashKey);
      expect(splash, findsOneWidget);
      // A frame at a time: the animation's clock starts on its first tick.
      for (var i = 0; i < 7; i++) {
        await tester.pump(const Duration(seconds: 1));
      }
      expect(splash, findsNothing, reason: 'the launch is over');

      final container = ProviderScope.containerOf(
        tester.element(find.byType(Navigator).first),
      );
      await container.read(einkModeProvider.notifier).set(true);
      await tester.pump();
      await container.read(einkModeProvider.notifier).set(false);
      await tester.pump();
      expect(splash, findsNothing, reason: 'and switching does not reopen it');
      await tester.pump(const Duration(seconds: 6));
    });
  });

  group('Settings', () {
    testWidgets('offers the switch, worded, and it turns the mode on', (
      tester,
    ) async {
      final keychain = MemoryKeychain();
      await _pumpSettings(tester, keychain);

      expect(find.text('E-ink screen'), findsOneWidget);
      expect(
        find.textContaining('Nothing moves', findRichText: true),
        findsOneWidget,
      );
      final container = ProviderScope.containerOf(
        tester.element(find.byType(SettingsScreen)),
      );
      expect(container.read(einkModeProvider), isFalse);

      await tester.tap(find.text('E-ink screen'));
      await tester.pump();
      expect(container.read(einkModeProvider), isTrue);
      expect(keychain.values['einkMode'], 'true');
      expect(
        tester
            .widget<Switch>(
              find.descendant(
                of: find.ancestor(
                  of: find.text('E-ink screen'),
                  matching: find.byType(InkWell),
                ),
                matching: find.byType(Switch),
              ),
            )
            .value,
        isTrue,
      );
    });
  });
}
