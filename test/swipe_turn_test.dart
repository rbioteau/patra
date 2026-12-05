import 'package:flutter_test/flutter_test.dart';
import 'package:patra/src/features/reader/swipe_turn.dart';

/// The rule a jumping swipe turns by (#171): `PageView`'s own, so a swipe
/// that would have slid a page turns it and one that would have sprung back
/// does not.
void main() {
  test('a fling turns towards where it was flung, however short', () {
    expect(
      swipeTurn(distance: -20, velocity: -400, width: 400),
      SwipeSide.left,
    );
    expect(swipeTurn(distance: 20, velocity: 400, width: 400), SwipeSide.right);
    // Flung back against the way it was dragged: the fling has the last word.
    expect(
      swipeTurn(distance: -300, velocity: 400, width: 400),
      SwipeSide.right,
    );
  });

  test('a slow drag turns once it is past half the page', () {
    expect(swipeTurn(distance: -200, velocity: 0, width: 400), SwipeSide.left);
    expect(swipeTurn(distance: 250, velocity: 0, width: 400), SwipeSide.right);
  });

  test('a slow drag short of half turns nothing', () {
    expect(swipeTurn(distance: -199, velocity: 0, width: 400), isNull);
    expect(swipeTurn(distance: 120, velocity: 30, width: 400), isNull);
  });

  test('a page with no width yet turns only on a fling', () {
    expect(swipeTurn(distance: -500, velocity: 0, width: 0), isNull);
  });
}
