import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patra/l10n/generated/app_localizations.dart';
import 'package:patra/l10n/localization_delegates.dart';
import 'package:patra/src/app.dart';
import 'package:patra/src/auth/session.dart';
import 'package:patra/src/branding/patra_launch.dart';
import 'package:patra/src/features/launch/launch_animation.dart';
import 'package:patra/src/motion.dart';
import 'package:patra/src/theme.dart';
import 'package:patra/src/widgets/patra_spinner.dart';

import 'test_support.dart';

/// The whole app, on a device with no profile, so it opens on the sign-in
/// form and asks no server anything.
Widget _patraApp({bool reduceMotion = false}) => ProviderScope(
  overrides: [
    testKeychain(),
    initialAuthStateProvider.overrideWithValue(const AuthState().atLaunch()),
    isLaunchProvider.overrideWithValue(true),
    reduceMotionProvider.overrideWithValue(reduceMotion),
  ],
  child: const PatraApp(),
);

/// A bare app in the app's theme, with motion reduced or not the way
/// `PatraApp` reduces it: the flag in the tree and the theme built for it.
Widget _host(Widget home, {required bool reduceMotion}) => MediaQuery(
  data: MediaQueryData(
    size: const Size(390, 844),
    disableAnimations: reduceMotion,
  ),
  child: MaterialApp(
    theme: patraTheme(reduceMotion: reduceMotion),
    localizationsDelegates: patraLocalizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  ),
);

/// What is under the app's own `MaterialApp`, as a screen sees it.
BuildContext _screen(WidgetTester tester) =>
    tester.element(find.byType(Navigator).first);

/// Every call of [name] in [source], as the text between its parentheses.
Iterable<String> _calls(String source, String name) sync* {
  final pattern = RegExp('(?<![A-Za-z_])${RegExp.escape(name)}(<[^(]*>)?\\(');
  for (final match in pattern.allMatches(source)) {
    var depth = 0;
    for (var i = match.end - 1; i < source.length; i++) {
      final c = source[i];
      if (c == '(') depth++;
      if (c == ')' && --depth == 0) {
        yield source.substring(match.end, i);
        break;
      }
    }
  }
}

/// `lib/`, minus the generated translations and every comment line — a
/// comment that names a widget is not a call of it.
Map<String, String> _libSources() => {
  for (final file in Directory('lib').listSync(recursive: true))
    if (file is File &&
        file.path.endsWith('.dart') &&
        !file.path.contains('l10n/generated'))
      file.path: file
          .readAsLinesSync()
          .where((line) => !line.trimLeft().startsWith('//'))
          .join('\n'),
};

void main() {
  group('one question, asked in one place', () {
    testWidgets('the app\'s own reason reaches the tree and the theme', (
      tester,
    ) async {
      await tester.pumpWidget(_patraApp(reduceMotion: true));
      await tester.pump();

      final context = _screen(tester);
      expect(MediaQuery.disableAnimationsOf(context), isTrue);
      final theme = Theme.of(context);
      expect(theme.splashFactory, NoSplash.splashFactory);
      for (final platform in TargetPlatform.values) {
        expect(
          theme.pageTransitionsTheme.builders[platform]?.transitionDuration,
          Duration.zero,
          reason: 'a route on $platform arrives at once',
        );
      }
      // And the launch animation, which asks the flag before its first
      // build, never draws a frame of ink.
      expect(find.byKey(patraLaunchSplashKey), findsNothing);
    });

    testWidgets('so does the platform\'s, with nothing of the app\'s', (
      tester,
    ) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );

      await tester.pumpWidget(_patraApp());
      await tester.pump();

      final context = _screen(tester);
      expect(MediaQuery.disableAnimationsOf(context), isTrue);
      expect(Theme.of(context).splashFactory, NoSplash.splashFactory);
      expect(find.byKey(patraLaunchSplashKey), findsNothing);
    });

    testWidgets('and with neither, nothing changes', (tester) async {
      await tester.pumpWidget(_patraApp());
      await tester.pump();

      final context = _screen(tester);
      expect(MediaQuery.disableAnimationsOf(context), isFalse);
      expect(Theme.of(context).splashFactory, isNot(NoSplash.splashFactory));
      expect(find.byKey(patraLaunchSplashKey), findsOneWidget);

      // Let the splash finish, so the test ends with nothing running.
      await tester.pump(const Duration(seconds: 5));
    });
  });

  group('what moves, kept still', () {
    testWidgets('a skeleton draws a surface and asks for no frame', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(const Skeleton(width: 80, height: 12), reduceMotion: true),
      );
      await tester.pump();

      // Nothing ticks: on an e-ink panel this is the difference between a
      // screen at rest and one refreshing for as long as a load takes.
      expect(tester.binding.hasScheduledFrame, isFalse);
    });

    testWidgets('a still skeleton takes the room the shimmer takes', (
      tester,
    ) async {
      // Most skeletons are given a height and take their width from where
      // they sit — often a column that lets them be as narrow as they like.
      Future<Size> drawn({required bool reduceMotion}) async {
        await tester.pumpWidget(
          _host(
            Align(
              alignment: Alignment.topLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 200),
                child: Skeleton(height: 12),
              ),
            ),
            reduceMotion: reduceMotion,
          ),
        );
        return tester.getSize(find.byType(Skeleton));
      }

      final shimmering = await drawn(reduceMotion: false);
      expect(shimmering, const Size(200, 12));
      expect(await drawn(reduceMotion: true), shimmering);
    });

    testWidgets('and shimmers otherwise', (tester) async {
      await tester.pumpWidget(
        _host(const Skeleton(width: 80, height: 12), reduceMotion: false),
      );
      await tester.pump();

      expect(tester.binding.hasScheduledFrame, isTrue);
    });

    testWidgets('a spinner with nothing to measure is a still hourglass', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await tester.pumpWidget(
        _host(const Center(child: PatraSpinner()), reduceMotion: true),
      );
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.byIcon(Icons.hourglass_empty_rounded), findsOneWidget);
      expect(find.bySemanticsLabel('Loading'), findsOneWidget);
      expect(tester.binding.hasScheduledFrame, isFalse);
      semantics.dispose();
    });

    testWidgets('one that says how far still says it', (tester) async {
      await tester.pumpWidget(
        _host(const Center(child: PatraSpinner(value: .4)), reduceMotion: true),
      );

      final ring = tester.widget<CircularProgressIndicator>(
        find.byType(CircularProgressIndicator),
      );
      expect(ring.value, .4);
    });

    testWidgets('and one turns as it always did otherwise', (tester) async {
      await tester.pumpWidget(
        _host(const Center(child: PatraSpinner()), reduceMotion: false),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    for (final reduced in [true, false]) {
      testWidgets('a duration is ${reduced ? 'nothing' : 'itself'} where '
          'motion is ${reduced ? '' : 'not '}reduced', (tester) async {
        late Duration answer;
        await tester.pumpWidget(
          MediaQuery(
            data: MediaQueryData(disableAnimations: reduced),
            child: Builder(
              builder: (context) {
                answer = motion(context, const Duration(milliseconds: 150));
                return const SizedBox();
              },
            ),
          ),
        );
        expect(
          answer,
          reduced ? Duration.zero : const Duration(milliseconds: 150),
        );
      });
    }
  });

  group('what arrives, arrives at once', () {
    Widget opener({required bool reduceMotion}) => _host(
      Builder(
        builder: (context) => Scaffold(
          body: Column(
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const Scaffold(body: Text('pushed')),
                  ),
                ),
                child: const Text('route'),
              ),
              TextButton(
                onPressed: () => showModalBottomSheet<void>(
                  context: context,
                  sheetAnimationStyle: overlayAnimation(context),
                  builder: (_) =>
                      const SizedBox(height: 200, child: Text('in the sheet')),
                ),
                child: const Text('sheet'),
              ),
              TextButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  animationStyle: overlayAnimation(context),
                  builder: (_) =>
                      const AlertDialog(content: Text('in the dialog')),
                ),
                child: const Text('dialog'),
              ),
            ],
          ),
        ),
      ),
      reduceMotion: reduceMotion,
    );

    for (final (label, shown) in [
      ('route', 'pushed'),
      ('sheet', 'in the sheet'),
      ('dialog', 'in the dialog'),
    ]) {
      testWidgets('a $label is in place on the frame after the tap', (
        tester,
      ) async {
        await tester.pumpWidget(opener(reduceMotion: true));
        await tester.tap(find.text(label).first);
        await tester.pump();

        expect(find.text(shown), findsOneWidget);
        // Nothing left to animate: at most the frame that settles the
        // route's status, never the length of a transition.
        expect(await tester.pumpAndSettle(), lessThanOrEqualTo(2));
      });

      testWidgets('a $label still travels where motion is not reduced', (
        tester,
      ) async {
        await tester.pumpWidget(opener(reduceMotion: false));
        await tester.tap(find.text(label).first);
        await tester.pump();

        expect(await tester.pumpAndSettle(), greaterThan(2));
      });
    }
  });

  group('lib/ asks the question everywhere it moves', () {
    final sources = _libSources();

    test('every spinner is a PatraSpinner', () {
      // A ring with no value turns for as long as the wait lasts, and only
      // PatraSpinner knows to hold it still.
      final offenders = [
        for (final MapEntry(key: path, value: source) in sources.entries)
          if (!path.endsWith('patra_spinner.dart') &&
              _calls(source, 'CircularProgressIndicator').isNotEmpty)
            path,
      ];
      expect(offenders, isEmpty);
    });

    test('every sheet, dialog and snack bar is opened with the app\'s '
        'animation', () {
      final offenders = <String>[];
      for (final MapEntry(key: path, value: source) in sources.entries) {
        for (final (name, argument) in [
          ('showModalBottomSheet', 'sheetAnimationStyle:'),
          ('showDialog', 'animationStyle:'),
          ('showSnackBar', 'snackBarAnimationStyle:'),
        ]) {
          for (final call in _calls(source, name)) {
            if (!call.contains(argument)) offenders.add('$path: $name');
          }
        }
      }
      expect(offenders, isEmpty);
    });

    test('every implicit animation and image fade asks motion()', () {
      final offenders = <String>[];
      final implicit = RegExp(r'(?<![A-Za-z_])Animated(?!Builder)[A-Z]\w*\(');
      for (final MapEntry(key: path, value: source) in sources.entries) {
        for (final name in {
          for (final m in implicit.allMatches(source))
            m.group(0)!.substring(0, m.group(0)!.length - 1),
        }) {
          for (final call in _calls(source, name)) {
            if (!call.contains('duration: motion(')) {
              offenders.add('$path: $name');
            }
          }
        }
        for (final call in _calls(source, 'CachedNetworkImage')) {
          final fadeIn =
              call.contains('fadeInDuration: motion(') ||
              call.contains('fadeInDuration: Duration.zero');
          if (!fadeIn || !call.contains('fadeOutDuration:')) {
            offenders.add('$path: CachedNetworkImage');
          }
        }
      }
      expect(offenders, isEmpty);
    });

    test('every animation controller is one somebody looked at', () {
      // Each of these was read for #163 and asks the question, or follows a
      // finger and must not: a new one is a question nobody has asked yet.
      const reviewed = {
        // The shimmer: stopped in didChangeDependencies.
        'lib/src/theme.dart',
        // The launch animation: decides before its first build.
        'lib/src/branding/patra_launch.dart',
        // The accordion asks motion(); the fling follows a finger.
        'lib/src/features/reader/thumb_strip.dart',
        // The magnifier's release asks motion().
        'lib/src/features/reader/reader_screen.dart',
      };
      final found = {
        for (final MapEntry(key: path, value: source) in sources.entries)
          if (RegExp(r'AnimationController(\.unbounded)?\(').hasMatch(source))
            path,
      };
      expect(found, reviewed);
    });
  });
}
