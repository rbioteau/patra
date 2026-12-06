import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../l10n/generated/app_localizations.dart';
import '../l10n/localization_delegates.dart';
import 'auth/session.dart';
import 'downloads/downloads_provider.dart';
import 'features/downloads/downloads_screen.dart';
import 'features/home/home_screen.dart';
import 'features/launch/launch_animation.dart';
import 'features/launch/launch_window.dart';
import 'features/library/library_screen.dart';
import 'features/login/login_screen.dart';
import 'features/profiles/profile_picker_screen.dart';
import 'features/reader/reader_screen.dart';
import 'features/series/series_detail_screen.dart';
import 'features/settings/settings_screen.dart';
import 'lifecycle.dart';
import 'motion.dart';
import 'routes.dart';
import 'settings/eink_mode.dart';
import 'settings/profile_preferences.dart';
import 'theme.dart';

final _routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier(0);
  // The link the app was opened with, if it was opened with one: the OS puts
  // one in `defaultRouteName`, and go_router would otherwise take it as its
  // initial location and follow it before anybody had said who they were.
  // Only on a launch — that value stays there for the life of the process,
  // so a handover building this again must not read it a second time.
  final pending = ref.watch(isLaunchProvider)
      ? PendingLink(WidgetsBinding.instance.platformDispatcher.defaultRouteName)
      : PendingLink.none();
  ref.listen(sessionProvider, (_, _) => refresh.value++);
  // The profiles themselves, and not only the session: forgetting the last
  // one but one turns the picker into the form, and nothing about the active
  // session moved.
  ref.listen(
    authProvider.select((auth) => auth.profiles.length),
    (_, _) => refresh.value++,
  );
  ref.onDispose(refresh.dispose);

  late final GoRouter router;

  /// Opens [link] on top of the app, once the app is there to open it on.
  ///
  /// Pushed rather than returned from the redirect, because what a redirect
  /// returns *replaces* the stack: a series with nothing under it draws no
  /// back arrow and the reader's own close button calls `maybePop`, which on
  /// a lone page does nothing at all — a link would open the app into a room
  /// with no door. So the app is built at its own first screen and the link
  /// arrives on top of it, exactly where a tap would have put it. A frame
  /// later, because this runs from inside the parse that is still deciding
  /// where the app is.
  void open(String? link) {
    if (link == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // The container may have been handed to somebody else in the meantime,
      // and this router disposed with it.
      if (ref.mounted) router.push(link);
    });
  }

  router = GoRouter(
    // The platform's own initial location is deliberately not followed: it
    // is where a link arrives, and a link waits for a profile. `pending`
    // holds it instead, and `open` spends it once somebody is reading.
    initialLocation: '/',
    overridePlatformDefaultLocation: true,
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authProvider);
      final location = state.matchedLocation;
      final onGate = location == '/login' || location == profilesLocation;
      if (auth.active != null) {
        // Somebody is reading, so anything that was waiting on that can be
        // opened — whether the wait was a picker, a password, or no wait at
        // all on a device with one profile.
        open(pending.take());
        return onGate ? '/' : null;
      }

      // Signed out: the gate this device belongs at, unless it is already
      // there. `/login` counts as being there whatever the gate says — it is
      // where adding a profile and signing a refused one back in both
      // happen, and both are reached *from* the picker, so a device with
      // several profiles must not be bounced back to it.
      final gate = signedOutLocation(auth);
      if (location == '/login' || location == gate) return null;
      return gate;
    },
    routes: [
      GoRoute(
        path: profilesLocation,
        builder: (_, _) => const ProfilePickerScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (_, state) => LoginScreen(
          profileId: state.uri.queryParameters['profile'],
          expired: state.uri.queryParameters['expired'] == '1',
        ),
      ),

      // Drill-down screens live outside the shell: full-screen, with the
      // system back button popping them (see CLAUDE.md on push vs go).
      GoRoute(
        path: '/series/:id',
        builder: (_, state) => SeriesDetailScreen(
          seriesId: int.parse(state.pathParameters['id']!),
          seriesName: state.uri.queryParameters['name'] ?? '',
          libraryId:
              int.tryParse(state.uri.queryParameters['library'] ?? '') ?? 0,
        ),
      ),
      GoRoute(
        path: '/reader/:chapterId',
        builder: (_, state) => ReaderScreen(
          chapterId: int.parse(state.pathParameters['chapterId']!),
          initialPage:
              int.tryParse(state.uri.queryParameters['page'] ?? '') ?? 0,
        ),
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => _PatraShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: '/', builder: (_, _) => const HomeScreen())],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/library',
                builder: (_, _) => const LibraryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/downloads',
                builder: (_, _) => const DownloadsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (_, _) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  // A container is thrown away when the app is handed to somebody else
  // (`SessionScope`), and the router goes with it: its navigator, its stack
  // and the route the previous person was on are all in here.
  ref.onDispose(router.dispose);
  return router;
});

class _PatraShell extends ConsumerStatefulWidget {
  const _PatraShell({required this.shell});

  final StatefulNavigationShell shell;

  @override
  ConsumerState<_PatraShell> createState() => _PatraShellState();
}

class _PatraShellState extends ConsumerState<_PatraShell> {
  /// The tab that lists the copies, which is the answer to the strip that
  /// points at them — see [_arrived].
  static const _downloads = 2;

  /// Arriving at the Downloads tab closes the question a cold start asked.
  ///
  /// That tab is where every stopped copy is listed with the control that
  /// sends it on, so a strip pointing at them there would be the same sentence
  /// twice on one screen — and once the reader has been shown them, the app
  /// has nothing left to ask. What it does *not* do is answer for them: the
  /// copies stay paused, and stay held, exactly as they were (`seenStopped`).
  ///
  /// Here rather than in a tap handler because a branch can be reached without
  /// tapping the bar (Home's offline state has a way onto that tab), and this
  /// is the one place that sees every one of them.
  @override
  void didUpdateWidget(_PatraShell previous) {
    super.didUpdateWidget(previous);
    if (widget.shell.currentIndex != _downloads) return;
    // Nothing asked, nothing to close. Read rather than watched: this is the
    // moment of arrival, not a fact the shell draws with.
    if (ref.read(downloadsProvider).value?.awaitingResume.isEmpty ?? true) {
      return;
    }
    // After the frame, because a provider may not be written while the tree is
    // being built — and this runs inside it.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(downloadsProvider.notifier).seenStopped();
    });
  }

  /// Whether every label fits on one line in its share of the bar.
  ///
  /// French labels are half again as long as the English ones, and a large
  /// system font size makes any of them overflow: measure rather than guess,
  /// and drop to icons when there is no room.
  bool _labelsFit(BuildContext context, List<String> labels) {
    final cell = MediaQuery.sizeOf(context).width / labels.length;
    final scaler = MediaQuery.textScalerOf(context);
    final style = context.styles.navLabel(selected: true);
    for (final label in labels) {
      final painter = TextPainter(
        text: TextSpan(text: label, style: style),
        textScaler: scaler,
        textDirection: Directionality.of(context),
        maxLines: 1,
      )..layout();
      // 8dp of breathing room on each side of the label.
      if (painter.width + 16 > cell) return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final labels = [
      l10n.navHome,
      l10n.navLibrary,
      l10n.navDownloads,
      l10n.navSettings,
    ];
    final showLabels = _labelsFit(context, labels);

    return Scaffold(
      body: widget.shell,
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: context.colors.border)),
        ),
        child: NavigationBar(
          selectedIndex: widget.shell.currentIndex,
          height: showLabels ? 68 : 56,
          labelBehavior: showLabels
              ? NavigationDestinationLabelBehavior.alwaysShow
              : NavigationDestinationLabelBehavior.alwaysHide,
          // goBranch keeps each tab's own navigation stack.
          onDestinationSelected: (index) => widget.shell.goBranch(
            index,
            initialLocation: index == widget.shell.currentIndex,
          ),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home),
              label: l10n.navHome,
              tooltip: l10n.navHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.grid_view_outlined),
              selectedIcon: const Icon(Icons.grid_view),
              label: l10n.navLibrary,
              tooltip: l10n.navLibrary,
            ),
            NavigationDestination(
              icon: const Icon(Icons.download_outlined),
              selectedIcon: const Icon(Icons.download),
              label: l10n.navDownloads,
              tooltip: l10n.navDownloads,
            ),
            NavigationDestination(
              icon: const Icon(Icons.tune_outlined),
              selectedIcon: const Icon(Icons.tune),
              label: l10n.navSettings,
              tooltip: l10n.navSettings,
            ),
          ],
        ),
      ),
    );
  }
}

class PatraApp extends ConsumerStatefulWidget {
  const PatraApp({super.key});

  @override
  ConsumerState<PatraApp> createState() => _PatraAppState();
}

class _PatraAppState extends ConsumerState<PatraApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // The window the OS paints at the next start follows the e-ink mode
    // (#170) — at once, so a device the mode is on for without anybody
    // having switched it (#167's default) is told too, and on every switch.
    ref.listenManual(
      einkModeProvider,
      (_, eink) =>
          unawaited(ref.read(launchWindowProvider).follow(paper: eink)),
      fireImmediately: true,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// The only place the real lifecycle enters the app: everything downstream
  /// reads [appLifecycleProvider], which a test reports into directly.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    ref.read(appLifecycleProvider.notifier).report(state);
  }

  @override
  Widget build(BuildContext context) {
    // The one place motion is decided (#163): the platform's reason, which
    // the view has already put in the tree, or the app's own. Everything
    // under here asks `MediaQuery.disableAnimationsOf` and nothing else, and
    // what Material animates on its own is taken out through the theme.
    final reduceMotion =
        ref.watch(reduceMotionProvider) ||
        MediaQuery.disableAnimationsOf(context);
    // The palette is the device's too (#166): ink on paper on an e-ink
    // panel, night everywhere else.
    final theme = patraTheme(
      colors: PatraColors.forEink(ref.watch(einkModeProvider)),
      reduceMotion: reduceMotion,
    );
    return MaterialApp.router(
      title: 'Patra',
      // Off because the top-right corner is not free: that is where an app
      // bar's trailing action sits — the profile face on Home, the scan menu
      // on the Library tab — and the ribbon is painted over it, which reads
      // as a control coloured red rather than as a debug build. It says
      // nothing a person running `flutter run` does not already know, and it
      // is absent from a release build anyway, so what it costs is only a
      // wrong first impression of the corner it covers.
      debugShowCheckedModeBanner: false,
      localizationsDelegates: patraLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // Null is not "unset": it is what MaterialApp takes to mean "resolve
      // against the device", which is the setting's own default option.
      locale: ref.watch(localeProvider),
      theme: theme,
      darkTheme: theme,
      themeMode: ThemeMode.dark,
      // The theme changes for one reason: the e-ink mode, which swaps the
      // palette (#166) and the motion together. That is a cut either way,
      // not a fade from night to paper drawn as a run of colours that are
      // neither — and on the panel being switched, every one of them a
      // refresh. Switched *off*, motion is back in the same frame, so a
      // cross-fade decided by `reduceMotion` would still have played.
      //
      // A zero duration and never `AnimationStyle.noAnimation`, though both
      // cut: `noAnimation` swaps the `AnimatedTheme` over the whole app for a
      // plain `Theme`, and a wrapper changing type builds everything under it
      // again — the launch animation included, which played itself a second
      // time when the e-ink mode was switched off.
      themeAnimationStyle: const AnimationStyle(duration: Duration.zero),
      routerConfig: ref.watch(_routerProvider),
      // The launch animation wraps the whole app rather than being a route of
      // its own: its last beat fades the assembled word into the screen
      // underneath, which has to be laid out while the splash is still playing.
      //
      // The answer to "is motion reduced" is set *above* it: the animation
      // decides whether to play before its first build, so a flag set below
      // it would let one frame of ink through first.
      builder: (context, child) => _greyscale(
        MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(disableAnimations: reduceMotion),
          child: LaunchAnimation(
            // A handover builds the whole app again, and that is not a launch.
            play: ref.watch(isLaunchProvider),
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}

/// A development build run with `--dart-define=PATRA_GREYSCALE=true` is drawn
/// through a greyscale filter, so a palette — and the covers and pages under
/// it — can be judged as a 16-level panel would show it before one is at
/// hand (#166). Never in a release build, and decided at compile time, so the
/// tree never changes shape under a running app.
const _greyscalePreview =
    !kReleaseMode && bool.fromEnvironment('PATRA_GREYSCALE');

/// Luminance, Rec. 709, into all three channels.
const _luminance = <double>[
  0.2126, 0.7152, 0.0722, 0, 0, //
  0.2126, 0.7152, 0.0722, 0, 0, //
  0.2126, 0.7152, 0.0722, 0, 0, //
  0, 0, 0, 1, 0, //
];

Widget _greyscale(Widget app) => _greyscalePreview
    ? ColorFiltered(
        colorFilter: const ColorFilter.matrix(_luminance),
        child: app,
      )
    : app;
