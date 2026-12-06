import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:patra/l10n/generated/app_localizations.dart';
import 'package:patra/l10n/localization_delegates.dart';
import 'package:patra/src/downloads/downloads_provider.dart';
import 'package:patra/src/downloads/downloads_service.dart';
import 'package:patra/src/theme.dart';
import 'package:patra/src/widgets/cover_placeholder.dart';
import 'package:patra/src/widgets/download_badge.dart';
import 'package:patra/src/widgets/page_backdrop.dart';

/// Ink on paper for an e-ink panel (#166, ADR-0011): hue-free, opaque, on the
/// panel's 16-level ramp, and what colour told apart told by shape instead.

const paper = PatraColors.paper;

/// Every colour field of [colors], by name.
Map<String, Color> _fields(PatraColors colors) => {
  'bg': colors.bg,
  'readerCanvas': colors.readerCanvas,
  'bookCanvas': colors.bookCanvas,
  'surface': colors.surface,
  'surfaceHi': colors.surfaceHi,
  'chrome': colors.chrome,
  'accent': colors.accent,
  'onAccent': colors.onAccent,
  'offline': colors.offline,
  'onOffline': colors.onOffline,
  'offlineScrim': colors.offlineScrim,
  'online': colors.online,
  'danger': colors.danger,
  'onDanger': colors.onDanger,
  'text': colors.text,
  'textMuted': colors.textMuted,
  'track': colors.track,
  'textOnArt': colors.textOnArt,
  'border': colors.border,
  'outline': colors.outline,
  'onArtOutline': colors.onArtOutline,
  'onArtShade': colors.onArtShade,
  'onPageFill': colors.onPageFill,
  'onPageOutline': colors.onPageOutline,
  'lightScrim': colors.lightScrim,
  'bookBar': colors.bookBar,
  'bookBarRule': colors.bookBarRule,
  'panelShadow': colors.panelShadow,
  'onCanvas': colors.onCanvas,
  'onCanvasMuted': colors.onCanvasMuted,
  'onCanvasFaint': colors.onCanvasFaint,
  'canvasWell': colors.canvasWell,
  'spineShade': colors.spineShade,
  'railTrack': colors.railTrack,
  'railLabel': colors.railLabel,
  'hairline': colors.hairline,
  'faintRule': colors.faintRule,
  'rowShade': colors.rowShade,
  'busyInk': colors.busyInk,
  'onAvatar': colors.onAvatar,
  'sliderTrack': colors.sliderTrack,
  'coverTrack': colors.coverTrack,
};

int _byte(double channel) => (channel * 255).round();

/// WCAG contrast between two opaque colours.
double _contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  final (hi, lo) = la > lb ? (la, lb) : (lb, la);
  return (hi + .05) / (lo + .05);
}

void main() {
  group('the paper palette', () {
    test('names every colour the night one does', () {
      // A field added to one and forgotten in [_fields] would go unchecked.
      expect(_fields(paper).length, 42);
      expect(_fields(PatraColors.night).keys, _fields(paper).keys);
    });

    test('is opaque, or draws nothing at all', () {
      // An alpha is dithered by the panel and ghosts. A scrim or a shadow
      // that has no place on paper is absent, which is no layer.
      for (final MapEntry(key: name, value: colour) in _fields(paper).entries) {
        expect(
          colour.a == 1 || colour == Colors.transparent,
          isTrue,
          reason: '$name is $colour',
        );
      }
    });

    test('is grey, on the 16-level ramp', () {
      for (final MapEntry(key: name, value: colour) in _fields(paper).entries) {
        if (colour == Colors.transparent) continue;
        final (r, g, b) = (_byte(colour.r), _byte(colour.g), _byte(colour.b));
        expect(r == g && g == b, isTrue, reason: '$name has a hue: $colour');
        expect(r % 0x11, 0, reason: '$name falls between two steps: $colour');
      }
    });

    test('sets ink and secondary text at 7:1 or more on the page', () {
      for (final ground in [paper.bg, paper.surface, paper.surfaceHi]) {
        expect(_contrast(paper.text, ground), greaterThanOrEqualTo(7));
        expect(_contrast(paper.textMuted, ground), greaterThanOrEqualTo(7));
      }
      expect(_contrast(paper.onCanvas, paper.readerCanvas), greaterThan(7));
      expect(_contrast(paper.onAccent, paper.accent), greaterThan(7));
    });

    test('is the one an e-ink device is drawn in', () {
      expect(PatraColors.forEink(true), same(paper));
      expect(PatraColors.forEink(false), same(PatraColors.night));
      expect(paper.brightness, Brightness.light);
      expect(paper.translucent, isFalse);
      expect(PatraColors.night.translucent, isTrue);
    });
  });

  group('a faded colour', () {
    test('is a share of the colour at night', () {
      const night = PatraColors.night;
      expect(
        night.wash(night.accent, .16),
        night.accent.withValues(alpha: .16),
      );
    });

    test('is the opaque grey that share comes to, on paper', () {
      // Ink at .16 over white is 214, the ramp's nearest step 0xDD.
      expect(paper.wash(paper.accent, .16), const Color(0xFFDDDDDD));
      // Ink at .7 is 76.5, half way, and rounds to the lighter 0x55 (7.46:1).
      expect(paper.wash(paper.text, .7), const Color(0xFF555555));
      expect(paper.wash(paper.text, 0), paper.bg);
      for (var share = 0.0; share <= 1; share += .05) {
        final grey = paper.wash(paper.text, share);
        expect(grey.a, 1);
        expect(_byte(grey.r) % 0x11, 0, reason: 'at $share');
      }
    });
  });

  group('the theme on paper', () {
    final theme = patraTheme(colors: paper);

    test('is a light one, carrying the paper', () {
      expect(theme.brightness, Brightness.light);
      expect(theme.colorScheme.brightness, Brightness.light);
      expect(theme.extension<PatraColors>(), same(paper));
      expect(theme.scaffoldBackgroundColor, paper.bg);
    });

    test('lays no scrim behind a sheet or a dialog, and rules them', () {
      expect(theme.bottomSheetTheme.modalBarrierColor, Colors.transparent);
      expect(theme.dialogTheme.barrierColor, Colors.transparent);
      final sheet = theme.bottomSheetTheme.shape! as RoundedRectangleBorder;
      final dialog = theme.dialogTheme.shape! as RoundedRectangleBorder;
      expect(sheet.side.color, paper.text);
      expect(dialog.side.color, paper.text);
    });

    test('leaves night as it was', () {
      final night = patraTheme();
      expect(night.brightness, Brightness.dark);
      expect(night.bottomSheetTheme.modalBarrierColor, isNull);
      expect(night.dialogTheme.barrierColor, isNull);
      expect(
        (night.bottomSheetTheme.shape! as RoundedRectangleBorder).side,
        BorderSide.none,
      );
    });
  });

  group('a missing cover on paper', () {
    test('is drawn in two light greys a step apart, on the ramp', () {
      for (var id = 1; id <= 60; id++) {
        final tones = coverPlaceholderTones(id, brightness: Brightness.light);
        final light = _byte(tones.light.r), dark = _byte(tones.dark.r);
        expect(light % 0x11, 0);
        expect(light - dark, 0x11);
        expect(light, lessThan(0xFF), reason: 'a shape on the page');
        expect(dark, greaterThanOrEqualTo(0xAA), reason: 'never a dark blob');
        expect(
          _contrast(paper.textMuted, tones.dark),
          greaterThan(3),
          reason: 'the initial still reads over it',
        );
      }
    });

    test('keeps four of them, so a shelf stays tellable apart', () {
      final shades = {
        for (var id = 1; id <= 200; id++)
          coverPlaceholderTones(id, brightness: Brightness.light).light,
      };
      expect(shades, hasLength(4));
    });

    test('changes nothing at night', () {
      for (var id = 1; id <= 20; id++) {
        expect(
          coverPlaceholderTones(id, brightness: Brightness.dark),
          coverPlaceholderTones(id),
        );
      }
    });
  });

  testWidgets('no page is drawn behind a hero on paper, nor fetched', (
    tester,
  ) async {
    // It never reaches the client: a scrim over a half-strength picture is
    // two layers a panel dithers, and nothing about it is worth a fetch.
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: patraTheme(colors: paper),
          home: const PageBackdrop(seriesId: 1, chapterId: 2, page: 3),
        ),
      ),
    );
    expect(find.byKey(const ValueKey('heroBackdrop')), findsNothing);
    expect(find.byType(Image), findsNothing);
  });

  group('a copy that stopped without being asked', () {
    Future<void> pumpBadge(
      WidgetTester tester,
      DownloadQueueStatus status,
      PatraColors colors,
    ) => tester.pumpWidget(
      ProviderScope(
        overrides: [
          downloadRecordProvider.overrideWith(
            (ref, chapterId) => DownloadQueueRecord(
              request: SavedChapter(
                chapterId: chapterId,
                seriesId: 7,
                volumeId: 10,
                libraryId: 1,
                seriesName: 'Berserk',
                title: 'Chapter 1',
                pages: 4,
                bytes: 0,
              ),
              status: status,
              priority: 0,
              completedPages: 1,
              totalPages: 4,
            ),
          ),
        ],
        child: MaterialApp(
          theme: patraTheme(colors: colors),
          localizationsDelegates: patraLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Center(
            child: DownloadBadge(
              chapterId: 1,
              placement: DownloadBadgePlacement.rowCorner,
            ),
          ),
        ),
      ),
    );

    final mark = find.byKey(const ValueKey('downloadFailedMark'));

    for (final colors in [PatraColors.night, paper]) {
      final name = colors.translucent ? 'at night' : 'on paper';

      testWidgets('wears a mark in its ring, $name', (tester) async {
        await pumpBadge(tester, DownloadQueueStatus.failed, colors);
        expect(mark, findsOneWidget);
        expect(tester.widget<Icon>(mark).color, colors.danger);

        await pumpBadge(tester, DownloadQueueStatus.interrupted, colors);
        expect(mark, findsOneWidget);
      });

      testWidgets('where a pause, and a copy on its way, wear none, $name', (
        tester,
      ) async {
        await pumpBadge(tester, DownloadQueueStatus.paused, colors);
        expect(mark, findsNothing);
        await pumpBadge(tester, DownloadQueueStatus.downloading, colors);
        expect(mark, findsNothing);
      });
    }
  });
}
