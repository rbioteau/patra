import 'package:material_ui/material_ui.dart';
import 'package:flutter/gestures.dart' show kMinFlingVelocity;

/// Which way a finger went across the page.
enum SwipeSide { left, right }

/// Whether a horizontal swipe turns the page, and which way the finger went
/// if it does — `PageView`'s own rule, so a swipe that would have turned a
/// sliding page turns a jumping one, and one that would have sprung back
/// does nothing.
///
/// A fling turns towards where it was flung: [velocity] is what a drag
/// recogniser reports at the end, which is already zero for anything slower
/// than `kMinFlingVelocity`. Anything slower turns only once it has been
/// dragged past half of [width].
SwipeSide? swipeTurn({
  required double distance,
  required double velocity,
  required double width,
}) {
  if (velocity.abs() >= kMinFlingVelocity) {
    return velocity < 0 ? SwipeSide.left : SwipeSide.right;
  }
  if (width > 0 && distance.abs() >= width / 2) {
    return distance < 0 ? SwipeSide.left : SwipeSide.right;
  }
  return null;
}

/// A page turned by a swipe without being slid (#171).
///
/// Where motion is reduced, a pager does not scroll under the finger: a
/// slide is thirty-odd frames for one page, and on an e-ink panel as many
/// partial refreshes, the page arrived at full of ghosts of the one left. The
/// pager is held still and this reads the swipe instead, handing it to the
/// same jump a tap on that side of the screen makes.
///
/// It names the side the **finger** went, not which way the page goes: that
/// is the direction's business, and the caller maps it exactly as it maps the
/// tap zones — a finger going left is the right-hand zone tapped.
///
/// With [onSwipe] null it claims nothing, so the pager slides as it always
/// has, and a recogniser beneath it — a zoomed page panning — has the drag to
/// itself. It still builds the same detector then, with no callbacks:
/// putting one in and taking it out would change what the pager is built
/// under, and a pager built again forgets where it is and opens at the page
/// its controller started on.
class SwipeTurn extends StatefulWidget {
  const SwipeTurn({super.key, required this.onSwipe, required this.child});

  final ValueChanged<SwipeSide>? onSwipe;
  final Widget child;

  @override
  State<SwipeTurn> createState() => _SwipeTurnState();
}

class _SwipeTurnState extends State<SwipeTurn> {
  double _distance = 0;

  @override
  Widget build(BuildContext context) {
    final onSwipe = widget.onSwipe;
    return GestureDetector(
      onHorizontalDragStart: onSwipe == null ? null : (_) => _distance = 0,
      onHorizontalDragUpdate: onSwipe == null
          ? null
          : (details) => _distance += details.primaryDelta ?? 0,
      onHorizontalDragEnd: onSwipe == null
          ? null
          : (details) {
              final side = swipeTurn(
                distance: _distance,
                velocity: details.primaryVelocity ?? 0,
                width: context.size?.width ?? 0,
              );
              if (side != null) onSwipe(side);
            },
      child: widget.child,
    );
  }
}
