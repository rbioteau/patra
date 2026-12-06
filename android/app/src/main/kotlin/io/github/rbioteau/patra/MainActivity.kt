package io.github.rbioteau.patra

import android.content.Context
import android.os.Build
import android.os.Bundle
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// A FragmentActivity rather than Flutter's template FlutterActivity: the
// biometric prompt in front of a locked profile is androidx's BiometricPrompt,
// which is a fragment and can only be shown by one. Nothing else in the app
// depends on the difference, and local_auth fails at runtime without it — the
// prompt simply never appears, which reads as a device with no sensor.
class MainActivity : FlutterFragmentActivity() {

    // The window the OS paints follows the e-ink mode (#170): ink at night,
    // paper on an e-ink panel, so a cold start does not cut from one to the
    // other at Flutter's first frame. The app says which on the channel
    // below; what it said is kept here, where it can be read before Flutter
    // has drawn anything.
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // After super, which has already put NormalTheme on the window: the
        // ground behind the Flutter UI until its first frame.
        if (paper()) window.setBackgroundDrawableResource(R.color.patra_paper)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "follow" -> {
                        follow(call.arguments == true)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun prefs() = getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    private fun paper() = prefs().getBoolean(KEY_PAPER, false)

    private fun follow(paper: Boolean) {
        prefs().edit().putBoolean(KEY_PAPER, paper).apply()
        // The splash is the system's, drawn before this process has run a
        // line, so it can only be chosen for the *next* start, and only from
        // Android 13. Below that the manifest's ink is all there is.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            splashScreen.setSplashScreenTheme(
                if (paper) R.style.LaunchThemePaper else R.style.LaunchTheme,
            )
        }
    }

    private companion object {
        const val CHANNEL = "patra/launch_window"
        const val PREFS = "patra_launch_window"
        const val KEY_PAPER = "paper"
    }
}
