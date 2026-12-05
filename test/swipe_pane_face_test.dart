import 'package:flutter/rendering.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:patra/src/theme.dart';

/// `flutter_slidable` 5 reads its actions' theme from `material_ui`, and says
/// nothing when the app's own theme is not one it can see: the label falls back
/// to Roboto at weight 500 and nothing fails. Everything but a title is Space
/// Grotesk, so this reads the face the label is actually drawn in.
void main() {
  testWidgets('a swipe pane names its action in the app face', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: patraTheme(),
        home: Scaffold(
          body: Slidable(
            endActionPane: ActionPane(
              motion: const DrawerMotion(),
              extentRatio: .3,
              children: [
                SlidableAction(
                  onPressed: (_) {},
                  backgroundColor: PatraColors.night.offline,
                  foregroundColor: PatraColors.night.bg,
                  icon: Icons.download,
                  label: 'Save',
                ),
              ],
            ),
            child: const SizedBox(height: 80, child: Text('row')),
          ),
        ),
      ),
    );
    await tester.drag(find.text('row'), const Offset(-200, 0));
    await tester.pumpAndSettle();

    final style = tester
        .renderObject<RenderParagraph>(find.text('Save'))
        .text
        .style;
    expect(style?.fontFamily, 'Space Grotesk');
    expect(style?.fontWeight, FontWeight.w600);
  });
}
