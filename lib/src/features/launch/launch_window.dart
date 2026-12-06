import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The window the OS paints while the process starts, told which ground to
/// paint (#170): the night ink, or the paper an e-ink panel is drawn on.
///
/// That window is the system's, drawn before a line of Dart has run, so the
/// app cannot paint it — it can only say, while it runs, what the *next*
/// start should look like. Android keeps the answer (`MainActivity`, which
/// hands it to `SplashScreen.setSplashScreenTheme` from Android 13, and paints
/// the window behind the Flutter UI from it). Without it a cold start in e-ink
/// mode cuts from night to paper at Flutter's first frame: one more full
/// refresh, the cut the launch exists to avoid.
///
/// iOS's launch screen is a storyboard and cannot be chosen at runtime, and
/// an e-ink device is an Android one, so this says nothing anywhere else.
class LaunchWindow {
  const LaunchWindow([this._channel = const MethodChannel(channelName)]);

  static const channelName = 'patra/launch_window';

  final MethodChannel _channel;

  /// Paper where [paper], the ink otherwise, from the next start.
  ///
  /// Never fails: the window is how a start looks, and a mode switched in
  /// Settings must not fail over it. A host with nothing on the channel — a
  /// test binding, a desktop build — has no window to change.
  Future<void> follow({required bool paper}) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await _channel.invokeMethod<void>('follow', paper);
    } on MissingPluginException {
      // Nothing to tell.
    } on PlatformException catch (error) {
      debugPrint('The launch window was not changed: $error');
    }
  }
}

/// The one [LaunchWindow]; a test overrides it to see what was said.
final launchWindowProvider = Provider<LaunchWindow>(
  (ref) => const LaunchWindow(),
);
