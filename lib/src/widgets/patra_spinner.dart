import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

/// Every circular progress indicator in the app (#163).
///
/// A ring with a [value] says how far something has got and moves only when
/// that does, so it is drawn as it always was. A ring **without** one turns
/// for as long as the wait lasts — a loop, which neither the platform's
/// "remove animations" nor a `MediaQuery` shortens, and on an e-ink panel the
/// screen refreshing for as long as an answer takes. Where motion is reduced
/// that one is drawn as a still hourglass instead, and says "Loading" to a
/// screen reader: something is on its way, which is all a turning ring said.
///
/// `test/reduce_motion_test.dart` reads `lib/` for a `CircularProgressIndicator`
/// built anywhere but here.
class PatraSpinner extends StatelessWidget {
  const PatraSpinner({
    super.key,
    this.value,
    this.strokeWidth = 4,
    this.color,
    this.backgroundColor,
  });

  /// How far, 0..1, or null while that is not known — the turning case.
  final double? value;
  final double strokeWidth;
  final Color? color;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    if (value != null || !MediaQuery.disableAnimationsOf(context)) {
      return CircularProgressIndicator(
        value: value,
        strokeWidth: strokeWidth,
        color: color,
        backgroundColor: backgroundColor,
      );
    }
    final ink =
        color ??
        ProgressIndicatorTheme.of(context).color ??
        Theme.of(context).colorScheme.primary;
    return Semantics(
      // Looked up rather than required: a spinner is drawn in places a test
      // pumps without the app's delegates, and a missing word must not be a
      // missing screen.
      label: Localizations.of<AppLocalizations>(
        context,
        AppLocalizations,
      )?.loading,
      child: ConstrainedBox(
        // The size a ring takes when nothing sizes it, so a still one sits
        // where a turning one would have.
        constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
        child: FittedBox(
          child: Icon(Icons.hourglass_empty_rounded, color: ink),
        ),
      ),
    );
  }
}
