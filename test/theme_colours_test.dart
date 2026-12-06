import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:patra/src/theme.dart';

/// The colours are a theme, not constants (#165): one value carried by
/// `ThemeData.extensions`, read with `PatraColors.of(context)`, so a second
/// palette has somewhere to go (#166).

/// `lib/`, minus the generated translations and every comment line — a
/// comment that names a colour is not a use of it.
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

Color _white(double alpha) => Colors.white.withValues(alpha: alpha);
Color _black(double alpha) => Colors.black.withValues(alpha: alpha);

void main() {
  test('the night palette is exactly what the constants were', () {
    // Every value the app was drawn in before there was a palette to choose,
    // written the way it was written then: this is the "no visual change".
    const night = PatraColors.night;
    const text = Color(0xFFF3EEE3);
    const chrome = Color(0xFF172131);
    final expected = <String, (Color, Color)>{
      'bg': (night.bg, const Color(0xFF111722)),
      'readerCanvas': (night.readerCanvas, const Color(0xFF000000)),
      'bookCanvas': (night.bookCanvas, const Color(0xFF111722)),
      'surface': (night.surface, const Color(0xFF1C293E)),
      'surfaceHi': (night.surfaceHi, const Color(0xFF26354B)),
      'chrome': (night.chrome, chrome),
      'accent': (night.accent, const Color(0xFFD7B976)),
      'onAccent': (night.onAccent, const Color(0xFF241D10)),
      'offline': (night.offline, const Color(0xFF8EACD8)),
      'onOffline': (night.onOffline, const Color(0xFF10243E)),
      'offlineScrim': (
        night.offlineScrim,
        const Color(0xFF10243E).withValues(alpha: .85),
      ),
      'online': (night.online, const Color(0xFF3DDC84)),
      'danger': (night.danger, const Color(0xFFFFB4AB)),
      'onDanger': (night.onDanger, const Color(0xFF690005)),
      'text': (night.text, text),
      'textMuted': (night.textMuted, const Color(0xFFAFB8C7)),
      'track': (night.track, text.withValues(alpha: .14)),
      'textOnArt': (night.textOnArt, text.withValues(alpha: .78)),
      'border': (night.border, const Color(0xFF35445A)),
      'outline': (night.outline, const Color(0xFF79879B)),
      'onArtOutline': (night.onArtOutline, text.withValues(alpha: .8)),
      'onArtShade': (night.onArtShade, _black(.3)),
      'onPageFill': (night.onPageFill, _white(.12)),
      'onPageOutline': (night.onPageOutline, _white(.18)),
      'lightScrim': (night.lightScrim, _black(.35)),
      'bookBar': (night.bookBar, chrome.withValues(alpha: .97)),
      'bookBarRule': (night.bookBarRule, _white(.06)),
      'panelShadow': (night.panelShadow, _black(.45)),
      // What was written inline in a screen, now named.
      'onCanvas': (night.onCanvas, Colors.white),
      'onCanvasMuted': (night.onCanvasMuted, Colors.white70),
      'onCanvasFaint': (night.onCanvasFaint, Colors.white24),
      'canvasWell': (night.canvasWell, Colors.white10),
      'spineShade': (night.spineShade, _black(.55)),
      'railTrack': (night.railTrack, _black(.5)),
      'railLabel': (night.railLabel, _black(.85)),
      'hairline': (night.hairline, _white(.06)),
      'faintRule': (night.faintRule, _white(.07)),
      'rowShade': (night.rowShade, _black(.35)),
      'busyInk': (night.busyInk, Colors.white),
      'onAvatar': (night.onAvatar, Colors.white),
      'sliderTrack': (night.sliderTrack, _white(.22)),
    };
    for (final MapEntry(key: name, value: (actual, was)) in expected.entries) {
      expect(actual, was, reason: name);
    }
  });

  test('the theme carries the palette, and the styles are drawn in it', () {
    final theme = patraTheme();
    expect(theme.extension<PatraColors>(), same(PatraColors.night));
    expect(theme.colorScheme.primary, PatraColors.night.accent);
    expect(theme.scaffoldBackgroundColor, PatraColors.night.bg);

    // Another palette reaches everything the theme draws, which is the point.
    final other = PatraColors.night.copyWith(
      accent: const Color(0xFF000001),
      text: const Color(0xFF000002),
    );
    final themed = patraTheme(colors: other);
    expect(themed.extension<PatraColors>(), same(other));
    expect(themed.colorScheme.primary, other.accent);
    expect(PatraText(other).body().color, other.text);
    expect(PatraText(other).navLabel(selected: true).color, other.accent);
  });

  testWidgets('a widget reads the palette in force, or night with none', (
    tester,
  ) async {
    final other = PatraColors.night.copyWith(accent: const Color(0xFF000001));
    late PatraColors read;
    await tester.pumpWidget(
      Theme(
        data: patraTheme(colors: other),
        child: Builder(
          builder: (context) {
            read = context.colors;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(read, same(other));

    await tester.pumpWidget(
      Builder(
        builder: (context) {
          read = PatraColors.of(context);
          return const SizedBox();
        },
      ),
    );
    expect(read, same(PatraColors.night));
  });

  test('a palette lerps and copies field by field', () {
    const night = PatraColors.night;
    expect(night.lerp(null, .5), same(night));
    // The ends are the palettes, not arithmetic that drifts off them.
    expect(night.lerp(PatraColors.paper, 0), same(night));
    expect(night.lerp(PatraColors.paper, 1), same(PatraColors.paper));
    expect(night.lerp(PatraColors.paper, .4).brightness, Brightness.dark);
    expect(night.lerp(PatraColors.paper, .6).translucent, isFalse);
    expect(night.lerp(night, .5), night.copyWith());
    final copy = night.copyWith(danger: const Color(0xFF000003));
    expect(copy.danger, const Color(0xFF000003));
    expect(copy.accent, night.accent);
  });

  test('nothing outside theme.dart names a colour', () {
    // A colour written in a screen is a colour no second palette can change.
    // `Colors.transparent` is the absence of one, and three sites hold values
    // that are not the palette's to give — each named, with its reason.
    const exceptions = {
      // Alpha masks for `BlendMode.dstIn`: opacities wearing a Color's
      // clothes, not colours.
      'lib/src/widgets/page_backdrop.dart': {
        'Color(0x00000000)',
        'Color(0x80000000)',
      },
      // The colour Kavita gave an account, parsed out of what the server
      // sends: the person's, not the palette's.
      'lib/src/widgets/profile_avatar.dart': {
        'Color(0xFF000000 | rgb)',
        'Color(rgb)',
      },
    };
    // A share of a colour is asked of the palette (`colors.wash`), which on
    // paper answers an opaque grey (#166). These four lay one by hand, and
    // each only where nothing is drawn on paper.
    const faded = {
      // The scrim over the page behind a hero, which paper does not draw.
      'lib/src/widgets/page_backdrop.dart',
      // The picture reader's two scrims, drawn only where the palette is
      // translucent; on paper the chrome is two solid bars.
      'lib/src/features/reader/reader_screen.dart',
      // The launch's own fades, an animation that never plays where motion
      // is reduced, and the e-ink mode reduces it.
      'lib/src/branding/patra_launch.dart',
      'lib/src/branding/patra_signature.dart',
    };
    final named = RegExp(
      r'Color\(0x[0-9A-Fa-f]+[^)]*\)|Color\(rgb\)|(?<![A-Za-z])Colors\.(?!transparent\b)[a-zA-Z0-9]+|Color\.from\(|PatraColors\.(?:night|paper)\b|\.withValues\(alpha|\.withOpacity\(|\.withAlpha\(',
    );
    final offenders = <String>[];
    for (final MapEntry(key: path, value: source) in _libSources().entries) {
      if (path == 'lib/src/theme.dart') continue;
      for (final match in named.allMatches(source)) {
        if (exceptions[path]?.contains(match.group(0)) ?? false) continue;
        if (match.group(0) == '.withValues(alpha' && faded.contains(path)) {
          continue;
        }
        final line = '\n'.allMatches(source.substring(0, match.start)).length;
        offenders.add('$path (line ~${line + 1}): ${match.group(0)}');
      }
    }
    expect(
      offenders,
      isEmpty,
      reason:
          'a colour belongs to the palette: add it to PatraColors and read it '
          'with context.colors',
    );
  });
}
