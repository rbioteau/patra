import 'package:material_ui/material_ui.dart';

/// Design tokens for the Patra brand kit — gold on night blue.
/// The app is drawn at night, the reader canvas pure black and the whole
/// chrome built around it — except on an e-ink panel, where it is drawn in
/// ink on paper ([PatraColors.paper], #166): a reflective screen is the wrong
/// way round for night, and the gold cannot be an ink on it.

/// The three faces the app ships, and the only ones it draws with.
///
/// All three are bundled rather than fetched — a reader is opened on a train,
/// and a book saved for one (#77) opens in the face its reader chose with no
/// server to ask. Every one is **variable**, so one file answers every
/// weight, and the two a book can be set in ship their italic beside the
/// roman. A book can also be set in the face it carries itself, which is
/// fetched from the server or comes out of the copy (see [ReadingFace.resolve]).
///
/// The interface is drawn in the sans, and the serif is reserved for titles
/// of works, the wordmark and the reader's page numerals. Both are also two
/// of the three faces a book can be set in: prose is the one place that rule
/// is deliberately broken, and it is broken for prose alone, which puts
/// neither the wordmark nor a title of a work at risk (see the reader's
/// rules).
const fontSpaceGrotesk = 'Space Grotesk';
const fontLiterata = 'Literata';
const fontAtkinsonHyperlegibleNext = 'Atkinson Hyperlegible Next';

/// The two the interface is drawn in, by the only names the rest of this
/// file needs to know them by.
const _sans = fontSpaceGrotesk;
const _serif = fontLiterata;

/// Every colour the app draws with, as one value carried by the theme
/// (#165): `PatraColors.of(context)`, or `context.colors`.
///
/// It was top-level constants, and a constant has one value, so a second
/// palette — the paper one an e-ink panel asks for (#166, ADR-0011) — had
/// nowhere to go. There is one instance today, [night], holding exactly what
/// the constants held. Nothing outside this file names a colour:
/// `test/theme_colours_test.dart` reads `lib/` for one that does.
@immutable
class PatraColors extends ThemeExtension<PatraColors> {
  const PatraColors({
    required this.bg,
    required this.readerCanvas,
    required this.bookCanvas,
    required this.surface,
    required this.surfaceHi,
    required this.chrome,
    required this.accent,
    required this.onAccent,
    required this.offline,
    required this.onOffline,
    required this.offlineScrim,
    required this.online,
    required this.danger,
    required this.onDanger,
    required this.text,
    required this.textMuted,
    required this.track,
    required this.textOnArt,
    required this.border,
    required this.outline,
    required this.onArtOutline,
    required this.onArtShade,
    required this.onPageFill,
    required this.onPageOutline,
    required this.lightScrim,
    required this.bookBar,
    required this.bookBarRule,
    required this.panelShadow,
    required this.onCanvas,
    required this.onCanvasMuted,
    required this.onCanvasFaint,
    required this.canvasWell,
    required this.spineShade,
    required this.railTrack,
    required this.railLabel,
    required this.hairline,
    required this.faintRule,
    required this.rowShade,
    required this.busyInk,
    required this.onAvatar,
    required this.sliderTrack,
    required this.coverTrack,
    required this.brightness,
    required this.translucent,
  });

  /// The palette the app has always been drawn in: gold on night blue.
  static const night = PatraColors(
    bg: Color(0xFF111722),
    readerCanvas: Color(0xFF000000),
    bookCanvas: Color(0xFF111722),
    surface: Color(0xFF1C293E),
    surfaceHi: Color(0xFF26354B),
    chrome: Color(0xFF172131),
    accent: Color(0xFFD7B976),
    onAccent: Color(0xFF241D10),
    offline: Color(0xFF8EACD8),
    onOffline: Color(0xFF10243E),
    offlineScrim: Color.from(
      alpha: .85,
      red: 0x10 / 255,
      green: 0x24 / 255,
      blue: 0x3E / 255,
    ),
    online: Color(0xFF3DDC84),
    danger: Color(0xFFFFB4AB),
    onDanger: Color(0xFF690005),
    text: Color(0xFFF3EEE3),
    textMuted: Color(0xFFAFB8C7),
    track: Color.from(
      alpha: .14,
      red: 0xF3 / 255,
      green: 0xEE / 255,
      blue: 0xE3 / 255,
    ),
    textOnArt: Color.from(
      alpha: .78,
      red: 0xF3 / 255,
      green: 0xEE / 255,
      blue: 0xE3 / 255,
    ),
    border: Color(0xFF35445A),
    outline: Color(0xFF79879B),
    onArtOutline: Color.from(
      alpha: .8,
      red: 0xF3 / 255,
      green: 0xEE / 255,
      blue: 0xE3 / 255,
    ),
    onArtShade: Color.from(
      alpha: .3,
      red: 0x00 / 255,
      green: 0x00 / 255,
      blue: 0x00 / 255,
    ),
    onPageFill: Color.from(
      alpha: .12,
      red: 0xFF / 255,
      green: 0xFF / 255,
      blue: 0xFF / 255,
    ),
    onPageOutline: Color.from(
      alpha: .18,
      red: 0xFF / 255,
      green: 0xFF / 255,
      blue: 0xFF / 255,
    ),
    lightScrim: Color.from(
      alpha: .35,
      red: 0x00 / 255,
      green: 0x00 / 255,
      blue: 0x00 / 255,
    ),
    bookBar: Color.from(
      alpha: .97,
      red: 0x17 / 255,
      green: 0x21 / 255,
      blue: 0x31 / 255,
    ),
    bookBarRule: Color.from(
      alpha: .06,
      red: 0xFF / 255,
      green: 0xFF / 255,
      blue: 0xFF / 255,
    ),
    panelShadow: Color.from(
      alpha: .45,
      red: 0x00 / 255,
      green: 0x00 / 255,
      blue: 0x00 / 255,
    ),
    onCanvas: Color(0xFFFFFFFF),
    onCanvasMuted: Color(0xB3FFFFFF),
    onCanvasFaint: Color(0x3DFFFFFF),
    canvasWell: Color(0x1AFFFFFF),
    spineShade: Color.from(
      alpha: .55,
      red: 0x00 / 255,
      green: 0x00 / 255,
      blue: 0x00 / 255,
    ),
    railTrack: Color.from(
      alpha: .5,
      red: 0x00 / 255,
      green: 0x00 / 255,
      blue: 0x00 / 255,
    ),
    railLabel: Color.from(
      alpha: .85,
      red: 0x00 / 255,
      green: 0x00 / 255,
      blue: 0x00 / 255,
    ),
    hairline: Color.from(
      alpha: .06,
      red: 0xFF / 255,
      green: 0xFF / 255,
      blue: 0xFF / 255,
    ),
    faintRule: Color.from(
      alpha: .07,
      red: 0xFF / 255,
      green: 0xFF / 255,
      blue: 0xFF / 255,
    ),
    rowShade: Color.from(
      alpha: .35,
      red: 0x00 / 255,
      green: 0x00 / 255,
      blue: 0x00 / 255,
    ),
    busyInk: Color(0xFFFFFFFF),
    onAvatar: Color(0xFFFFFFFF),
    sliderTrack: Color.from(
      alpha: .22,
      red: 0xFF / 255,
      green: 0xFF / 255,
      blue: 0xFF / 255,
    ),
    coverTrack: Color.from(
      alpha: .45,
      red: 0x00 / 255,
      green: 0x00 / 255,
      blue: 0x00 / 255,
    ),
    brightness: Brightness.dark,
    translucent: true,
  );

  /// Ink on paper, for a reflective panel (#166, ADR-0011): the whole app,
  /// hue-free, and nothing laid through anything.
  ///
  /// Every colour is opaque — or, for a scrim or a shadow, absent — because an
  /// alpha on an e-ink panel is dithered and ghosts. Every grey sits on the
  /// panel's 16-level ramp, a multiple of `0x11`, because anything between two
  /// steps is drawn as a dither of them. Black ink and the one grey for
  /// secondary text (`#444444`, 9.74:1) both clear 7:1 on the page.
  ///
  /// What gold and the offline blue told apart — progress from a copy — cannot
  /// be told by colour here: both are ink. It is told by shape, which already
  /// carries it everywhere: a bar along a cover's edge and the rail of a read
  /// row on one side, a check and a ring on the other.
  static const paper = PatraColors(
    bg: Color(0xFFFFFFFF),
    readerCanvas: Color(0xFFFFFFFF),
    bookCanvas: Color(0xFFFFFFFF),
    surface: Color(0xFFFFFFFF),
    surfaceHi: Color(0xFFEEEEEE),
    chrome: Color(0xFFFFFFFF),
    accent: Color(0xFF000000),
    onAccent: Color(0xFFFFFFFF),
    offline: Color(0xFF000000),
    onOffline: Color(0xFFFFFFFF),
    offlineScrim: Color(0xFFFFFFFF),
    online: Color(0xFF000000),
    danger: Color(0xFF000000),
    onDanger: Color(0xFFFFFFFF),
    text: Color(0xFF000000),
    textMuted: Color(0xFF444444),
    track: Color(0xFFCCCCCC),
    textOnArt: Color(0xFF444444),
    border: Color(0xFF999999),
    outline: Color(0xFF444444),
    onArtOutline: Color(0xFF000000),
    onArtShade: Color(0xFFFFFFFF),
    onPageFill: Color(0xFFFFFFFF),
    onPageOutline: Color(0xFF000000),
    lightScrim: Colors.transparent,
    bookBar: Color(0xFFFFFFFF),
    bookBarRule: Color(0xFF999999),
    panelShadow: Colors.transparent,
    onCanvas: Color(0xFF000000),
    onCanvasMuted: Color(0xFF444444),
    onCanvasFaint: Color(0xFF999999),
    canvasWell: Color(0xFFEEEEEE),
    spineShade: Colors.transparent,
    railTrack: Color(0xFFDDDDDD),
    railLabel: Color(0xFFEEEEEE),
    hairline: Color(0xFFDDDDDD),
    faintRule: Color(0xFFDDDDDD),
    rowShade: Color(0xFF444444),
    busyInk: Color(0xFFFFFFFF),
    onAvatar: Color(0xFFFFFFFF),
    sliderTrack: Color(0xFFCCCCCC),
    coverTrack: Color(0xFFFFFFFF),
    brightness: Brightness.light,
    translucent: false,
  );

  /// The palette for a device that is, or is not, in e-ink mode (#164).
  static PatraColors forEink(bool eink) => eink ? paper : night;

  /// The palette in force where [context] is. A tree with no Patra theme
  /// above it — a widget pumped on its own in a test — is drawn at night,
  /// which is what it would have been drawn in before there was a choice.
  static PatraColors of(BuildContext context) =>
      Theme.of(context).extension<PatraColors>() ?? night;

  /// The page. Also the ground of every app icon and of the window the OS
  /// paints while the process starts, which is what makes the launch read as a
  /// lift out of the same colour rather than a cut to a different one.
  final Color bg;

  /// What a page of pictures is read on: pure black, the reader's own ground.
  final Color readerCanvas;

  /// What a book is read on: the app's own night blue, and not the pictures'
  /// black. A scan is a picture and reads best on black; a book is words set
  /// by the app, and on pure black they were the one screen of the app not on
  /// its own ground. It is what a page with no colours of its own is set on
  /// in the web engine, the ground behind it, and the scrim under its chrome.
  final Color bookCanvas;

  /// Cards, sheets, tiles — a surface raised off the page.
  final Color surface;

  /// A surface raised off a surface: a selection bar, a snack bar.
  final Color surfaceHi;

  /// Bars.
  final Color chrome;

  /// Reading progress + identity ONLY. Never for downloads.
  final Color accent;

  /// What goes on gold. Dark, not white: the accent is a light ink and text
  /// laid on it has to be read against it rather than through it.
  final Color onAccent;

  /// Downloads / offline ONLY. Never for progress.
  final Color offline;

  /// What goes on the offline blue.
  final Color onOffline;

  /// The disc a download's state sits on where it is laid over a cover: the
  /// offline blue's own night, so the check or the ring on it reads as a
  /// download's on any artwork.
  final Color offlineScrim;

  /// A server that answers.
  final Color online;

  /// Something stopped, or is about to be destroyed.
  final Color danger;

  /// What goes on [danger].
  final Color onDanger;

  /// The ink.
  final Color text;

  /// Secondary text, tuned against a flat dark panel.
  final Color textMuted;

  /// The unfilled part of a progress track drawn on its own, away from a cover
  /// (where `CoverProgressBar` sits on the artwork and uses black instead).
  final Color track;

  /// Secondary text laid over artwork rather than over a surface. [textMuted]
  /// is tuned against a flat dark panel and disappears on a page, which may be
  /// anything from black ink to bare white paper.
  final Color textOnArt;

  /// A rule, a card's edge.
  final Color border;

  /// An unticked selection circle: a ring strong enough to read as something
  /// to tick, where [border] would read as a hairline.
  final Color outline;

  /// The same unticked circle laid over a cover rather than beside it: the
  /// page's ink on a faint shade, since an outline tuned for a flat panel
  /// disappears on artwork.
  final Color onArtOutline;

  /// The faint shade under [onArtOutline].
  final Color onArtShade;

  /// A control laid over a page, which is what the reader's chrome sits on.
  ///
  /// Shares of white rather than colours of ours, because what is underneath
  /// is a scan or a photograph and may be anything from black ink to bare
  /// white paper: a fill that is a share of white reads as a control on all of
  /// them. The reader draws two of them — the cog in the top bar, and, for a
  /// book, the control that opens its contents.
  final Color onPageFill;

  /// The edge of [onPageFill].
  final Color onPageOutline;

  /// The scrim under a sheet that changes the page behind it: lighter than a
  /// sheet's usual one, so the page reflowing is still the preview.
  final Color lightScrim;

  /// The book reader's bars: the chrome, all but opaque, so a page's words
  /// never show through.
  final Color bookBar;

  /// The hairline on the edge where a book's bar meets the page.
  final Color bookBarRule;

  /// The shadow under a panel laid over a page with no scrim at all.
  final Color panelShadow;

  /// What the picture reader's chrome is drawn in, over a page that may be
  /// anything: its icons, its title, its page numerals.
  final Color onCanvas;

  /// Secondary words over the picture reader's canvas.
  final Color onCanvasMuted;

  /// What is barely there over the picture reader's canvas: an unselected
  /// thumbnail's edge, a page that could not be drawn, a dot not yet lit.
  final Color onCanvasFaint;

  /// The ground of a thumbnail whose picture has not arrived.
  final Color canvasWell;

  /// The shadow down the spine of a two-page spread.
  final Color spineShade;

  /// The page rail's track: a scrim the page can hold against, black so it
  /// reads on a paper page and disappears on the black canvas.
  final Color railTrack;

  /// The number the page rail floats beside the finger.
  final Color railLabel;

  /// The rule between two rows of a list: a hairline, not whitespace.
  final Color hairline;

  /// A rule that only just separates: a heading's tail, a thin track.
  final Color faintRule;

  /// The edge a row of a series wears where it is the one being read.
  final Color rowShade;

  /// A spinner inside a button that is waiting.
  final Color busyInk;

  /// The initial drawn on the colour Kavita gave an account.
  final Color onAvatar;

  /// A slider's track beyond its thumb.
  final Color sliderTrack;

  /// The unfilled part of the reading bar along a cover's bottom edge
  /// (`CoverProgressBar`): it sits on artwork, so it is not [track].
  final Color coverTrack;

  /// Whether the palette is a dark one: what Material's own widgets, the
  /// status bar's icons and the defaults the theme does not name are drawn
  /// for.
  final Brightness brightness;

  /// Whether anything may be laid through anything else: a scrim, a gradient,
  /// a shadow, a colour at a share of its strength. True at night; false on
  /// paper, where an alpha is dithered by the panel and ghosts. A screen that
  /// fades a colour asks [wash], and one that lays a gradient over a page asks
  /// this first.
  final bool translucent;

  /// [color] at [alpha] of its strength — or, on a palette that is not
  /// [translucent], the opaque grey that share would come to on the page,
  /// taken to the nearest step of a 16-level panel. One question for every
  /// faded colour in the app, so none of them can forget the panel.
  Color wash(Color color, double alpha) {
    final faded = color.withValues(alpha: alpha);
    if (translucent) return faded;
    final over = Color.alphaBlend(faded, bg);
    final step = ((over.r + over.g + over.b) / 3 * 15).round() * 0x11;
    return Color.fromARGB(0xFF, step, step, step);
  }

  @override
  PatraColors copyWith({
    Color? bg,
    Color? readerCanvas,
    Color? bookCanvas,
    Color? surface,
    Color? surfaceHi,
    Color? chrome,
    Color? accent,
    Color? onAccent,
    Color? offline,
    Color? onOffline,
    Color? offlineScrim,
    Color? online,
    Color? danger,
    Color? onDanger,
    Color? text,
    Color? textMuted,
    Color? track,
    Color? textOnArt,
    Color? border,
    Color? outline,
    Color? onArtOutline,
    Color? onArtShade,
    Color? onPageFill,
    Color? onPageOutline,
    Color? lightScrim,
    Color? bookBar,
    Color? bookBarRule,
    Color? panelShadow,
    Color? onCanvas,
    Color? onCanvasMuted,
    Color? onCanvasFaint,
    Color? canvasWell,
    Color? spineShade,
    Color? railTrack,
    Color? railLabel,
    Color? hairline,
    Color? faintRule,
    Color? rowShade,
    Color? busyInk,
    Color? onAvatar,
    Color? sliderTrack,
    Color? coverTrack,
    Brightness? brightness,
    bool? translucent,
  }) => PatraColors(
    bg: bg ?? this.bg,
    readerCanvas: readerCanvas ?? this.readerCanvas,
    bookCanvas: bookCanvas ?? this.bookCanvas,
    surface: surface ?? this.surface,
    surfaceHi: surfaceHi ?? this.surfaceHi,
    chrome: chrome ?? this.chrome,
    accent: accent ?? this.accent,
    onAccent: onAccent ?? this.onAccent,
    offline: offline ?? this.offline,
    onOffline: onOffline ?? this.onOffline,
    offlineScrim: offlineScrim ?? this.offlineScrim,
    online: online ?? this.online,
    danger: danger ?? this.danger,
    onDanger: onDanger ?? this.onDanger,
    text: text ?? this.text,
    textMuted: textMuted ?? this.textMuted,
    track: track ?? this.track,
    textOnArt: textOnArt ?? this.textOnArt,
    border: border ?? this.border,
    outline: outline ?? this.outline,
    onArtOutline: onArtOutline ?? this.onArtOutline,
    onArtShade: onArtShade ?? this.onArtShade,
    onPageFill: onPageFill ?? this.onPageFill,
    onPageOutline: onPageOutline ?? this.onPageOutline,
    lightScrim: lightScrim ?? this.lightScrim,
    bookBar: bookBar ?? this.bookBar,
    bookBarRule: bookBarRule ?? this.bookBarRule,
    panelShadow: panelShadow ?? this.panelShadow,
    onCanvas: onCanvas ?? this.onCanvas,
    onCanvasMuted: onCanvasMuted ?? this.onCanvasMuted,
    onCanvasFaint: onCanvasFaint ?? this.onCanvasFaint,
    canvasWell: canvasWell ?? this.canvasWell,
    spineShade: spineShade ?? this.spineShade,
    railTrack: railTrack ?? this.railTrack,
    railLabel: railLabel ?? this.railLabel,
    hairline: hairline ?? this.hairline,
    faintRule: faintRule ?? this.faintRule,
    rowShade: rowShade ?? this.rowShade,
    busyInk: busyInk ?? this.busyInk,
    onAvatar: onAvatar ?? this.onAvatar,
    sliderTrack: sliderTrack ?? this.sliderTrack,
    coverTrack: coverTrack ?? this.coverTrack,
    brightness: brightness ?? this.brightness,
    translucent: translucent ?? this.translucent,
  );

  @override
  PatraColors lerp(PatraColors? other, double t) {
    if (other == null) return this;
    // The ends are the palettes themselves, not their arithmetic: a theme
    // that has finished changing carries the very palette it was handed, so a
    // page comparing palettes sees no change where there was none.
    if (t <= 0) return this;
    if (t >= 1) return other;
    return PatraColors(
      bg: Color.lerp(bg, other.bg, t)!,
      readerCanvas: Color.lerp(readerCanvas, other.readerCanvas, t)!,
      bookCanvas: Color.lerp(bookCanvas, other.bookCanvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceHi: Color.lerp(surfaceHi, other.surfaceHi, t)!,
      chrome: Color.lerp(chrome, other.chrome, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      offline: Color.lerp(offline, other.offline, t)!,
      onOffline: Color.lerp(onOffline, other.onOffline, t)!,
      offlineScrim: Color.lerp(offlineScrim, other.offlineScrim, t)!,
      online: Color.lerp(online, other.online, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      onDanger: Color.lerp(onDanger, other.onDanger, t)!,
      text: Color.lerp(text, other.text, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      track: Color.lerp(track, other.track, t)!,
      textOnArt: Color.lerp(textOnArt, other.textOnArt, t)!,
      border: Color.lerp(border, other.border, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      onArtOutline: Color.lerp(onArtOutline, other.onArtOutline, t)!,
      onArtShade: Color.lerp(onArtShade, other.onArtShade, t)!,
      onPageFill: Color.lerp(onPageFill, other.onPageFill, t)!,
      onPageOutline: Color.lerp(onPageOutline, other.onPageOutline, t)!,
      lightScrim: Color.lerp(lightScrim, other.lightScrim, t)!,
      bookBar: Color.lerp(bookBar, other.bookBar, t)!,
      bookBarRule: Color.lerp(bookBarRule, other.bookBarRule, t)!,
      panelShadow: Color.lerp(panelShadow, other.panelShadow, t)!,
      onCanvas: Color.lerp(onCanvas, other.onCanvas, t)!,
      onCanvasMuted: Color.lerp(onCanvasMuted, other.onCanvasMuted, t)!,
      onCanvasFaint: Color.lerp(onCanvasFaint, other.onCanvasFaint, t)!,
      canvasWell: Color.lerp(canvasWell, other.canvasWell, t)!,
      spineShade: Color.lerp(spineShade, other.spineShade, t)!,
      railTrack: Color.lerp(railTrack, other.railTrack, t)!,
      railLabel: Color.lerp(railLabel, other.railLabel, t)!,
      hairline: Color.lerp(hairline, other.hairline, t)!,
      faintRule: Color.lerp(faintRule, other.faintRule, t)!,
      rowShade: Color.lerp(rowShade, other.rowShade, t)!,
      busyInk: Color.lerp(busyInk, other.busyInk, t)!,
      onAvatar: Color.lerp(onAvatar, other.onAvatar, t)!,
      sliderTrack: Color.lerp(sliderTrack, other.sliderTrack, t)!,
      coverTrack: Color.lerp(coverTrack, other.coverTrack, t)!,
      // Not a colour, so not halfway: whichever side the change is nearer.
      brightness: t < .5 ? brightness : other.brightness,
      translucent: t < .5 ? translucent : other.translucent,
    );
  }

  /// Field by field: two palettes holding the same colours are one palette,
  /// which is what a painter or a page comparing the one it was given asks.
  @override
  bool operator ==(Object other) =>
      other is PatraColors &&
      other.bg == bg &&
      other.readerCanvas == readerCanvas &&
      other.bookCanvas == bookCanvas &&
      other.surface == surface &&
      other.surfaceHi == surfaceHi &&
      other.chrome == chrome &&
      other.accent == accent &&
      other.onAccent == onAccent &&
      other.offline == offline &&
      other.onOffline == onOffline &&
      other.offlineScrim == offlineScrim &&
      other.online == online &&
      other.danger == danger &&
      other.onDanger == onDanger &&
      other.text == text &&
      other.textMuted == textMuted &&
      other.track == track &&
      other.textOnArt == textOnArt &&
      other.border == border &&
      other.outline == outline &&
      other.onArtOutline == onArtOutline &&
      other.onArtShade == onArtShade &&
      other.onPageFill == onPageFill &&
      other.onPageOutline == onPageOutline &&
      other.lightScrim == lightScrim &&
      other.bookBar == bookBar &&
      other.bookBarRule == bookBarRule &&
      other.panelShadow == panelShadow &&
      other.onCanvas == onCanvas &&
      other.onCanvasMuted == onCanvasMuted &&
      other.onCanvasFaint == onCanvasFaint &&
      other.canvasWell == canvasWell &&
      other.spineShade == spineShade &&
      other.railTrack == railTrack &&
      other.railLabel == railLabel &&
      other.hairline == hairline &&
      other.faintRule == faintRule &&
      other.rowShade == rowShade &&
      other.busyInk == busyInk &&
      other.onAvatar == onAvatar &&
      other.sliderTrack == sliderTrack &&
      other.coverTrack == coverTrack &&
      other.brightness == brightness &&
      other.translucent == translucent;

  @override
  int get hashCode => Object.hashAll([
    bg,
    readerCanvas,
    bookCanvas,
    surface,
    surfaceHi,
    chrome,
    accent,
    onAccent,
    offline,
    onOffline,
    offlineScrim,
    online,
    danger,
    onDanger,
    text,
    textMuted,
    track,
    textOnArt,
    border,
    outline,
    onArtOutline,
    onArtShade,
    onPageFill,
    onPageOutline,
    lightScrim,
    bookBar,
    bookBarRule,
    panelShadow,
    onCanvas,
    onCanvasMuted,
    onCanvasFaint,
    canvasWell,
    spineShade,
    railTrack,
    railLabel,
    hairline,
    faintRule,
    rowShade,
    busyInk,
    onAvatar,
    sliderTrack,
    coverTrack,
    brightness,
    translucent,
  ]);
}

/// The two things a widget reads off the theme to draw itself.
extension PatraThemeOf on BuildContext {
  /// The palette in force here — see [PatraColors.of].
  PatraColors get colors => PatraColors.of(this);

  /// The app's text styles, in that palette — see [PatraText.of].
  PatraText get styles => PatraText.of(this);
}

/// Radii

const radiusThumb = 6.0;
const radiusCover = 10.0; // covers, buttons, inputs
const radiusCard = 12.0;
const radiusPill = 999.0;

/// Spacing
const gutter = 20.0;

/// The room at either side of a book's page. Narrower than [gutter]: a
/// phone's column of prose is short of words as it is, and the edge of the
/// screen is margin enough.
const bookSideMargin = 12.0;

/// The wider gutter of the two screens that stand in front of the app — the
/// picker and the sign-in form. Both hold a single column on an otherwise
/// empty screen, and both are the handoff's login screen at heart, so the
/// number lives here rather than once in each of them.
const gateGutter = 32.0;
const sectionGap = 24.0;
const minHitTarget = 44.0;

/// Past this, a control stops reading as one and becomes a banner or a rule
/// across the screen. Shared, because the numbers drifted when the series
/// hero and the home hero each held their own — the same reason
/// [rowCoverWidth] is not written twice.
const controlMaxWidth = 280.0;

/// A progress track drawn on its own, away from a cover.
const radiusTrack = 2.0;

/// The storage meter in Settings: a thicker bar than a progress track, so a
/// rounder end.
const radiusMeter = 4.0;

/// The rail a read row wears on its leading edge. The widget that draws it —
/// and the line that carries the word beside it — is `ReadRail` /
/// `PageCountLine` in `widgets/read_mark.dart`, one mark for the two screens
/// that draw this row.
const readRailWidth = 2.0;

/// Covers are always 2:3.
const coverAspectRatio = 2 / 3;

/// The cover on a row of a column of rows — a chapter, a saved chapter.
///
/// The tablet pair was sized as a share of a *capped* column — ~13% of it,
/// the proportion a phone gives the cover. That cap is gone: a row now takes
/// the full width at the app's margin, so the cover is a smaller share of it
/// again. These sizes stay because they read well at arm's length; the right
/// answer for a tablet's width is a grid, not a wider row.
///
/// Both the series screen and the Downloads tab draw the same conceptual row,
/// so the numbers live here: kept separately they drifted, and the same row
/// was drawn at two sizes on two tabs.
const rowCoverWidth = 46.0;
const rowCoverHeight = 66.0;
const rowCoverWidthTablet = 80.0;
const rowCoverHeightTablet = 115.0;

/// The Material tablet breakpoint, asked of the *shortest* side so a phone
/// held in landscape is still a phone — the same question `ClientMetrics`
/// answers when it tells Kavita what kind of device this is.
const tabletBreakpoint = 600.0;

/// True where the screen is a tablet's, and the phone-sized furniture of the
/// handoff has room to grow.
bool isTabletLayout(BuildContext context) =>
    MediaQuery.sizeOf(context).shortestSide >= tabletBreakpoint;

/// Text styles that the Material text theme cannot express on its own, in
/// the palette in force: `PatraText.of(context)`, or `context.styles`.
///
/// A style that is not handed a colour takes the palette's, which is why
/// this is an instance and not a set of static methods: a default colour is
/// a colour, and a static one would be a palette nobody could change (#165).
@immutable
class PatraText {
  const PatraText(this.colors);

  /// The styles in the palette in force where [context] is.
  static PatraText of(BuildContext context) =>
      PatraText(PatraColors.of(context));

  final PatraColors colors;

  /// Titles of works, wordmark, reader page numbers — the only serif uses.
  TextStyle serifTitle({double size = 21, Color? color}) => TextStyle(
    fontFamily: _serif,
    fontSize: size,
    fontWeight: FontWeight.w600,
    color: color ?? colors.text,
    height: 1.25,
  );

  TextStyle sectionLabel({Color? color}) => TextStyle(
    fontFamily: _sans,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.5,
    color: color ?? colors.textMuted,
  );

  TextStyle rowTitle({Color? color, double size = 13.5}) => TextStyle(
    fontFamily: _sans,
    fontSize: size,
    fontWeight: FontWeight.w600,
    color: color ?? colors.text,
  );

  TextStyle body({Color? color}) =>
      TextStyle(fontFamily: _sans, fontSize: 14, color: color ?? colors.text);

  TextStyle metadata({Color? color, double size = 11}) => TextStyle(
    fontFamily: _sans,
    fontSize: size,
    color: color ?? colors.textMuted,
  );

  /// Bottom navigation label. Exposed so the shell can measure it and decide
  /// whether the labels fit before showing them.
  TextStyle navLabel({required bool selected}) => TextStyle(
    fontFamily: _sans,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: selected ? colors.accent : colors.textMuted,
  );

  /// Page numerals in the reader: serif, and always laid out left-to-right
  /// even when reading right-to-left.
  TextStyle pageNumeral({Color? color}) => TextStyle(
    fontFamily: _serif,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: color ?? colors.onCanvas,
    fontFeatures: const [FontFeature.tabularFigures()],
  );
}

/// How long something takes to move, or nothing at all where motion is reduced.
///
/// The one question every duration in the app asks (#163): where the platform
/// has been asked to remove animations, or the app has a reason of its own
/// (`reduceMotionProvider`), `PatraApp` sets `MediaQuery.disableAnimations` and
/// this answers [Duration.zero]. On an e-ink panel each frame of a fade is a
/// partial refresh, so a cut is not a lesser animation there but the right one.
Duration motion(BuildContext context, Duration duration) =>
    MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;

/// How long a network image's placeholder takes to fade out once the
/// picture lands: `cached_network_image`'s own default, named so that every
/// image can hand it to [motion] — left implicit, it is a one-second
/// animation that reduced motion cannot reach.
const placeholderFadeOut = Duration(milliseconds: 1000);

/// What a sheet, a dialog or a snack bar is opened with: no animation where
/// motion is reduced, the widget's own otherwise. Every `showModalBottomSheet`,
/// `showDialog` and `showSnackBar` in the app passes it — the routes they push
/// run controllers of their own that a `MediaQuery` does not reach, and
/// `test/reduce_motion_test.dart` reads `lib/` for one that forgot.
AnimationStyle? overlayAnimation(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context) ? AnimationStyle.noAnimation : null;

/// A route arriving where motion is reduced: in place at once, and over at
/// once, rather than drawn still for the length of a transition nobody sees.
class _StillPageTransitions extends PageTransitionsBuilder {
  const _StillPageTransitions();

  @override
  Duration get transitionDuration => Duration.zero;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => child;
}

/// The theme. [reduceMotion] takes the motion out of what Material draws on
/// its own — route transitions and the ink ripple — which a `MediaQuery`
/// does not reach (see [motion]).
///
/// [colors] is the palette everything is drawn in; it is carried by the theme
/// as an extension, so a widget reads it with `PatraColors.of(context)`.
ThemeData patraTheme({
  PatraColors colors = PatraColors.night,
  bool reduceMotion = false,
}) {
  final dark = colors.brightness == Brightness.dark;
  final base = dark
      ? ThemeData.dark(useMaterial3: true)
      : ThemeData.light(useMaterial3: true);
  final styles = PatraText(colors);
  // Where nothing may be laid through anything, a sheet or a dialog is set on
  // the page with no scrim behind it, so it needs an edge of its own.
  final edge = colors.translucent
      ? BorderSide.none
      : BorderSide(color: colors.text);
  final scheme = (dark ? ColorScheme.dark : ColorScheme.light)(
    primary: colors.accent,
    onPrimary: colors.onAccent,
    secondary: colors.offline,
    onSecondary: colors.onOffline,
    surface: colors.surface,
    onSurface: colors.text,
    onSurfaceVariant: colors.textMuted,
    surfaceContainer: colors.surface,
    surfaceContainerHigh: colors.surfaceHi,
    surfaceContainerHighest: colors.surfaceHi,
    error: colors.danger,
    onError: colors.onDanger,
    outline: colors.outline,
    outlineVariant: colors.border,
  );

  return base.copyWith(
    colorScheme: scheme,
    extensions: [colors],
    scaffoldBackgroundColor: colors.bg,

    // The surfaces Material's *own* widgets draw on, which `ThemeData.dark()`
    // seeds from the baseline scheme and `copyWith` does not recompute: the
    // card one is M3's #141218, a neutral near-black that is not one of our
    // tokens. The licences page (Settings › About) fills its whole body with
    // `cardColor` and shades a selected row with `highlightColor`, so it came
    // out a different colour from every other screen — the reason these are
    // named here rather than left to a widget to set one at a time.
    cardColor: colors.surface,
    canvasColor: colors.bg,
    highlightColor: colors.surfaceHi,
    // The rule between two things, which is [PatraColors.border] everywhere the app
    // draws one by hand.
    dividerColor: colors.border,
    textTheme: base.textTheme.apply(
      fontFamily: _sans,
      bodyColor: colors.text,
      displayColor: colors.text,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: colors.chrome,
      surfaceTintColor: Colors.transparent,
      foregroundColor: colors.text,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: _sans,
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: colors.text,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: colors.chrome,
      surfaceTintColor: Colors.transparent,
      indicatorColor: colors.wash(colors.accent, .16),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          size: 22,
          color: states.contains(WidgetState.selected)
              ? colors.accent
              : colors.textMuted,
        ),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) =>
            styles.navLabel(selected: states.contains(WidgetState.selected)),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: colors.accent,
      linearMinHeight: 3,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.surface,
      hintStyle: styles.body(color: colors.textMuted),
      labelStyle: styles.body(color: colors.textMuted),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusCover),
        borderSide: BorderSide(color: colors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusCover),
        borderSide: BorderSide(color: colors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusCover),
        borderSide: BorderSide(color: colors.accent, width: 1.5),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: colors.accent,
        foregroundColor: colors.onAccent,
        minimumSize: const Size.fromHeight(minHitTarget + 4),
        textStyle: const TextStyle(
          fontFamily: _sans,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCover),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colors.text,
        side: BorderSide(color: colors.border),
        minimumSize: const Size.fromHeight(minHitTarget),
        textStyle: const TextStyle(
          fontFamily: _sans,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCover),
        ),
      ),
    ),
    cardTheme: CardThemeData(
      color: colors.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusCard),
        side: BorderSide(color: colors.border),
      ),
    ),
    listTileTheme: ListTileThemeData(
      minVerticalPadding: 10,
      iconColor: colors.textMuted,
      titleTextStyle: styles.rowTitle(),
      subtitleTextStyle: styles.metadata(),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: colors.surface,
      surfaceTintColor: Colors.transparent,
      modalBarrierColor: colors.translucent ? null : Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(radiusCard),
        ),
        side: edge,
      ),
    ),
    // Material's own dialog at night; on paper the same shape, ruled, with
    // nothing behind it.
    dialogTheme: colors.translucent
        ? null
        : DialogThemeData(
            barrierColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: const BorderRadius.all(Radius.circular(28)),
              side: edge,
            ),
          ),
    sliderTheme: SliderThemeData(
      activeTrackColor: colors.accent,
      inactiveTrackColor: colors.sliderTrack,
      thumbColor: colors.accent,
      trackHeight: 3,
      overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
    ),
    // On is the accent with a dark thumb, off an empty track ringed in the
    // outline — the brand kit's switch, drawn by Material's own.
    switchTheme: SwitchThemeData(
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? colors.accent
            : Colors.transparent,
      ),
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? colors.onAccent
            : colors.outline,
      ),
      trackOutlineColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? Colors.transparent
            : colors.outline,
      ),
      trackOutlineWidth: const WidgetStatePropertyAll(2),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: colors.surfaceHi,
      contentTextStyle: styles.body(),
      // The action is the one thing in the bar to tap, and the accent is what
      // marks a text control here (the fold's Show/Hide, a setting's value).
      // Left unset, Material 3 takes `inversePrimary`, a darkened gold that
      // cannot be read on the raised surface.
      actionTextColor: colors.accent,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusCover),
      ),
    ),
    pageTransitionsTheme: reduceMotion
        ? PageTransitionsTheme(
            builders: {
              for (final platform in TargetPlatform.values)
                platform: const _StillPageTransitions(),
            },
          )
        : null,
    splashFactory: reduceMotion ? NoSplash.splashFactory : null,
  );
}

/// A section header: uppercase, tracked, muted.
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key, this.trailing, this.color});

  final String text;
  final Widget? trailing;

  /// Muted unless a screen says otherwise: the Downloads tab heads the
  /// sections that are about the offline store in `PatraColors.offline`, and the ones
  /// that stopped in `PatraColors.danger`. Never the accent — gold means reading
  /// progress, and a heading is not progress.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            text.toUpperCase(),
            style: context.styles.sectionLabel(color: color),
          ),
        ),
        ?trailing,
      ],
    );
  }
}

/// A 3px reading-progress bar pinned to the bottom edge of a cover.
class CoverProgressBar extends StatelessWidget {
  const CoverProgressBar({super.key, required this.progress});

  /// 0..1; nothing is drawn where nothing has been read, and a **full** bar
  /// once everything has. It used to erase itself at 1 as well, so the one
  /// signal that carried meaning disappeared at the moment it was complete —
  /// and on a library tile, which has no metadata line and no rail, that bar
  /// is the whole of how a read series is marked.
  final double progress;

  @override
  Widget build(BuildContext context) {
    if (progress <= 0) return const SizedBox.shrink();
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        height: 3,
        color: context.colors.coverTrack,
        child: FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: progress.clamp(0.0, 1.0),
          child: Container(color: context.colors.accent),
        ),
      ),
    );
  }
}

/// Shimmering placeholder used by the home skeletons — still, a plain
/// surface, where motion is reduced: a shimmer is a loop, which never asks
/// for less, and on an e-ink panel it is the screen flickering for as long as
/// an answer takes.
class Skeleton extends StatefulWidget {
  const Skeleton({
    super.key,
    this.width,
    this.height,
    this.radius = radiusThumb,
  });

  final double? width;
  final double? height;
  final double radius;

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  /// Started or stopped here rather than in the initialiser, because whether
  /// it runs at all is a question for the tree.
  var _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.disableAnimationsOf(context);
    if (_still) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.radius),
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: _still
            // Filled, like the shimmer: a box with no child is drawn at the
            // smallest size it is allowed, which for a skeleton given only a
            // height is no width at all.
            ? ColoredBox(
                color: context.colors.surface,
                child: SizedBox.expand(),
              )
            : AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final t = _controller.value * 2 - 0.5;
                  return DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment(t - 1, 0),
                        end: Alignment(t, 0),
                        colors: [
                          context.colors.surface,
                          context.colors.surfaceHi,
                          context.colors.surface,
                        ],
                      ),
                    ),
                    child: const SizedBox.expand(),
                  );
                },
              ),
      ),
    );
  }
}
