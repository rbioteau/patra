import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Navigator;
import 'package:patra/src/app.dart';
import 'package:patra/src/auth/session.dart';
import 'package:patra/src/features/launch/launch_animation.dart';
import 'package:patra/src/features/launch/launch_window.dart';
import 'package:patra/src/settings/eink_mode.dart';
import 'package:patra/src/theme.dart';

import 'test_support.dart';

/// The window the OS paints while the process starts follows the e-ink mode
/// (#170), so a cold start on an e-ink panel opens on paper rather than
/// cutting to it from the night ink at Flutter's first frame.

/// A [LaunchWindow] that only remembers what it was told.
class _Told extends LaunchWindow {
  final said = <bool>[];

  @override
  Future<void> follow({required bool paper}) async => said.add(paper);
}

/// The `<color>` or `<style>` element named [name] in [file], whole.
String? _element(String file, String tag, String name) => RegExp(
  '<$tag name="$name"[^>]*>(.*?)</$tag>',
  dotAll: true,
).firstMatch(File(file).readAsStringSync())?.group(1);

Color _hexColour(String hex) =>
    Color(int.parse(hex.trim().substring(1), radix: 16) | 0xFF000000);

const _res = 'android/app/src/main/res';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(LaunchWindow.channelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  group('the launch window is told', () {
    tearDown(() {
      messenger.setMockMethodCallHandler(channel, null);
      debugDefaultTargetPlatformOverride = null;
    });

    test('paper or the ink, on Android', () async {
      final calls = <MethodCall>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return null;
      });
      await const LaunchWindow().follow(paper: true);
      await const LaunchWindow().follow(paper: false);
      expect(calls.map((c) => (c.method, c.arguments)), [
        ('follow', true),
        ('follow', false),
      ]);
    });

    test('nothing where the launch screen cannot be chosen', () async {
      // iOS's is a storyboard, fixed at build time.
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      var asked = false;
      messenger.setMockMethodCallHandler(channel, (call) async {
        asked = true;
        return null;
      });
      await const LaunchWindow().follow(paper: true);
      expect(asked, isFalse);
    });

    test('and never fails a switch over it', () async {
      // Nothing on the channel: a test binding, a desktop build.
      await const LaunchWindow().follow(paper: true);

      messenger.setMockMethodCallHandler(
        channel,
        (call) async => throw PlatformException(code: 'nope'),
      );
      await const LaunchWindow().follow(paper: true);
    });
  });

  group('the app tells it', () {
    Future<_Told> pump(WidgetTester tester, MemoryKeychain keychain) async {
      final told = _Told();
      final store = EinkModeStore(keychain);
      await store.load();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            testKeychain(),
            initialAuthStateProvider.overrideWithValue(
              const AuthState().atLaunch(),
            ),
            isLaunchProvider.overrideWithValue(false),
            einkModeStoreProvider.overrideWithValue(store),
            launchWindowProvider.overrideWithValue(told),
          ],
          child: const PatraApp(),
        ),
      );
      return told;
    }

    testWidgets('at once, whatever the mode is', (tester) async {
      // Including a mode nobody switched — the default #167 gives an e-ink
      // maker — and one the system may have forgotten, after a reinstall.
      expect((await pump(tester, MemoryKeychain())).said, [false]);
      expect((await pump(tester, MemoryKeychain({'einkMode': 'true'}))).said, [
        true,
      ]);
    });

    testWidgets('and again on every switch', (tester) async {
      final told = await pump(tester, MemoryKeychain());
      final container = ProviderScope.containerOf(
        tester.element(find.byType(Navigator).first),
      );
      await container.read(einkModeProvider.notifier).set(true);
      await tester.pump();
      await container.read(einkModeProvider.notifier).set(false);
      await tester.pump();
      expect(told.said, [false, true, false]);
    });
  });

  group('what Android paints', () {
    test('is the palette the app is drawn in, ink or paper', () {
      final ink = _element('$_res/values/colors.xml', 'color', 'patra_ink');
      final paper = _element('$_res/values/colors.xml', 'color', 'patra_paper');
      expect(_hexColour(ink!), PatraColors.night.bg);
      expect(_hexColour(paper!), PatraColors.paper.bg);
    });

    test('has a splash on paper carrying the word in ink, from Android 12', () {
      // No animation follows on an e-ink panel to assemble the word, so the
      // splash carries it, still, in the ink the app draws it in on paper.
      final splash = _element(
        '$_res/values-v31/styles.xml',
        'style',
        'LaunchThemePaper',
      );
      expect(splash, isNotNull);
      expect(
        splash,
        contains(
          '<item name="android:windowSplashScreenBackground">'
          '@color/patra_paper</item>',
        ),
      );
      expect(
        splash,
        contains(
          '<item name="android:windowSplashScreenAnimatedIcon">'
          '@drawable/patra_mark_ink</item>',
        ),
      );
      expect(
        _element('$_res/values/styles.xml', 'style', 'LaunchThemePaper'),
        contains('@color/patra_paper'),
        reason: 'the name has to resolve on every API',
      );
    });

    test('draws that word as the icon is drawn, in the paper ink', () {
      // Three copies of one geometry — the icon, the themed icon, the paper
      // splash — differing only in their fill.
      String shape(String drawable) {
        final xml = File('$_res/drawable/$drawable.xml').readAsStringSync();
        return xml
            .substring(xml.indexOf('<vector'))
            .replaceAll(RegExp(r'android:fillColor="#[0-9A-Fa-f]+"'), '');
      }

      final ink = shape('patra_mark_ink');
      expect(ink, shape('patra_mark'));
      expect(ink, shape('patra_mark_mono'));
      final fills = RegExp(r'android:fillColor="(#[0-9A-Fa-f]+)"')
          .allMatches(
            File('$_res/drawable/patra_mark_ink.xml').readAsStringSync(),
          )
          .map((m) => _hexColour(m.group(1)!))
          .toSet();
      expect(fills, {PatraColors.paper.accent});
    });

    test('decides paper by the e-ink mode, never by the night qualifier', () {
      for (final night in ['values-night', 'values-night-v31']) {
        expect(
          _element('$_res/$night/styles.xml', 'style', 'LaunchThemePaper'),
          isNull,
          reason: '$night would outrank the paper on a phone set to dark',
        );
      }
    });

    test('is chosen on the channel the app speaks on', () {
      final activity = File(
        'android/app/src/main/kotlin/io/github/rbioteau/patra/MainActivity.kt',
      ).readAsStringSync();
      expect(activity, contains('"${LaunchWindow.channelName}"'));
      expect(activity, contains('setSplashScreenTheme('));
      expect(activity, contains('R.style.LaunchThemePaper'));
      expect(activity, contains('R.color.patra_paper'));
    });
  });
}
