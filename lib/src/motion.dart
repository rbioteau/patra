import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'settings/eink_mode.dart';

/// Whether the app has a reason of its own to keep still (#163).
///
/// The platform's reason — somebody who asked the system to remove animations
/// — already reaches the tree as `MediaQuery.disableAnimations`, which every
/// view puts there. This is the other half: what the app knows that the
/// platform does not, which is the e-ink mode (#164): a panel that refreshes
/// slowly is a reason to keep still whatever the platform says.
///
/// The two halves are joined in exactly one place, `PatraApp`, which hands the
/// answer down as `MediaQuery.disableAnimations` (so the launch animation, a
/// skeleton or a duration asks the one question it already could) and into
/// the theme (so routes and ripples follow). Nothing else reads this provider:
/// a widget asks `MediaQuery.disableAnimationsOf`, or [motion] in `theme.dart`.
final reduceMotionProvider = Provider<bool>(
  (ref) => ref.watch(einkModeProvider),
);
