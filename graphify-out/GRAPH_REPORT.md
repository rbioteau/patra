# Graph Report - patra-eink  (2026-12-05)

## Corpus Check
- 264 files · ~553,075 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 5855 nodes · 8254 edges · 219 communities (190 shown, 23 thin omitted)
- Extraction: 99% EXTRACTED · 1% INFERRED · 0% AMBIGUOUS · INFERRED: 85 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `e3a81ddd`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- app_localizations.dart
- app_localizations_fr.dart
- app_localizations_en.dart
- thumb_strip.dart
- reader_screen.dart
- models.dart
- session.dart
- theme.dart
- KavitaClient (lib/src/api/kavita_client.dart)
- book_face.dart
- patra package manifest
- kavita_client.dart
- page_loading.dart
- app.dart
- measure_page_shapes.dart
- home_hero_test.dart
- series_detail_screen.dart
- _
- home_screen.dart
- client_identity_test.dart
- profile_preferences.dart
- test_support.dart
- client_identity.dart
- dart:convert
- series_list_views_test.dart
- profile_lock_sheet.dart
- downloads_service.dart
- patra_launch.dart
- profile_lock.dart
- kavitaClientProvider
- reader_test.dart
- Continuous vertical reader: zoom and navigation research
- magnify_gesture.dart
- book_markup.dart
- List
- analyze job (pub get, analyze, test)
- series_sections_test.dart
- my_application.cc
- book_chrome.dart
- _ReaderScreenState
- downloads_provider.dart
- Profile lock (lib/src/lock/profile_lock.dart)
- page_rail.dart
- external_links.dart
- reader_settings_sheet.dart
- eink_mode_test.dart
- image_cache_store.dart
- saved_chapters_per_profile_test.dart
- catalogue_store.dart
- AppDelegate
- session_scope.dart
- strip_geometry.dart
- main.dart
- settings_screen.dart
- package:material_ui/material_ui.dart
- patra_logo_paths.dart
- dart:io
- book_reader_harness.dart
- direction_icon.dart
- cover.dart
- reading_settings.dart
- strip_width.dart
- ConsumerWidget
- _
- strip_width_test.dart
- ADR-0003 — A profile is a Kavita account, and there are no local ones
- The per-profile catalogue
- book_page.dart
- patraAccent = progress/identity, patraOffline = downloads/offline
- DownloadsService (<documents>/downloads/<profile>/<chapterId>/)
- page_shape.dart
- resume_point.dart
- downloads_provider_test.dart
- store_screenshots_test.dart
- int get
- ADR-0006 — The strip is zoomed by laying it out wider, not by transforming it
- Hyphenating a book's prose: where the breaks come from, and who draws the mark
- golden_server.dart
- demo_server.dart
- saved_copies_test.dart
- ADR-0002 — One rule decides where reading resumes, and it is ours
- cover_placeholder.dart
- gen_web_mark.dart
- Compact three-blade frond variant (icons at or under 72px)
- mobile_data_gate.dart
- 72px threshold: small icons render from the compact master
- package:flutter_riverpod/flutter_riverpod.dart
- A profile is exactly one Kavita account
- book_reader_test.dart
- patra_mark.dart
- page_rail_test.dart
- int?
- Patra palm frond mark (app icon rendering)
- Patra palm frond mark (rasterised launcher artwork)
- library_scan_test.dart
- ADR-0008 — Kavita paginates a book; the app parses no EPUB
- Patra Frond Mark (five-blade master, 1024px)
- profile_switch_test.dart
- ADR-0001 — A one-finger drag magnifies the page, and the border wins
- offlineProvider
- ProfilePreferencesStore (profile_preferences.dart)
- A profile persists the auth key and nothing else
- Issue tracker: GitHub
- strip_geometry_test.dart
- patra_signature.dart
- Patra
- profile_picker_screen.dart
- ADR-0004 — The auth key is the only secret a profile keeps
- Domain Docs
- patra_spinner.dart
- book_web_page.dart
- MainActivity.kt
- page_shape_test.dart
- page_loading_test.dart
- book_rewrite.dart
- The graphify union merge driver (two halves)
- Issue tracker agent skill (GitHub issues via gh)
- Spread
- triage-labels.md
- package:flutter/foundation.dart
- gen-l10n configuration (non-nullable getter)
- bool?
- package:patra/src/api/kavita_client.dart
- profile_files.dart
- Where a page stops being a page: the vertical threshold
- package:flutter_test/flutter_test.dart
- ADR-0007 — A reading direction is resolved through a chain, and only the direction is remembered per series
- development_book_page.dart
- catalogue_overlay.dart
- reading_direction.dart
- HttpClientAdapter
- Patra brand
- book_golden_test.dart
- eink_mode.dart
- The Kavita API client
- ../api/models.dart
- The catalogue
- book-hyphenation.md
- Preferences
- catalogue_reads.dart
- SKILL.md
- .github/CLAUDE.md
- login_screen.dart
- State
- auth/CLAUDE.md
- downloads/CLAUDE.md
- launch/CLAUDE.md
- The profile picker (/profiles)
- book_document.dart
- UserDto.isAdmin (role read from the login response)
- ADR-0011 — A second theme is deferred, not rejected
- CLAUDE.md
- ADR-0009 — A saved copy keeps the pagination it was made with
- catalogue_provider.dart
- Patra components
- reading_session_test.dart
- ADR-0010 — A book's page is drawn by the app, not handed to a web view
- Map
- catalogue_overlay_test.dart
- package.json
- _StillPageTransitions
- gen_app_icons.sh
- dart:math
- cache_settings.dart
- downloads_service_test.dart
- How to design with Patra
- reading_session.dart
- design-sync notes
- Directory
- series_hero.dart
- reading_direction_test.dart
- settings_storage_test.dart
- The three routes, judged
- graphify_merge_driver_test.dart
- StatelessWidget
- AsyncValue.isResolvedFailure
- Keychain
- downloads_resume_strip_test.dart
- BookWords
- downloads_screen.dart
- CustomPainter
- book_rewrite_test.dart
- What the two store listings take
- ADR-0012 — A book is set in the face the book asks for
- store_screenshots.sh
- package:dio/dio.dart
- openapi_contract_test.dart
- ADR-0013 — A book's page is rendered by a web view, sanitised first
- gen_demo_library.sh
- screens.md
- build
- static const
- reader_settings_sheet_test.dart
- Widget
- book_contents.dart
- entity_naming_test.dart
- device_hints.dart
- ../theme.dart
- The device golden
- profile_avatar.dart
- swipe_turn.dart
- device_golden.sh
- book_reader_chrome_test.dart
- gen_golden_book.sh
- locale_settings.dart
- Credential
- String?
- @immutable
- _ThumbStripState
- AuthNotifier
- biometrics.dart
- StripWidthController
- package:flutter/widgets.dart

## God Nodes (most connected - your core abstractions)
1. `_` - 69 edges
2. `_` - 32 edges
3. `kavitaClientProvider` - 28 edges
4. `offlineProvider` - 24 edges
5. `downloadsProvider` - 23 edges
6. `sessionProvider` - 19 edges
7. `_ReaderScreenState` - 19 edges
8. `savedChapterProvider` - 17 edges
9. `build` - 16 edges
10. `authProvider` - 15 edges

## Surprising Connections (you probably didn't know these)
- `Server version` --semantically_similar_to--> `pubspec version is only a local fallback`  [INFERRED] [semantically similar]
  CONTEXT.md → pubspec.yaml
- `pumpWidget` --references--> `offlineProvider`  [EXTRACTED]
  test/offline_indicator_test.dart → lib/src/auth/session.dart
- `Dependabot pub ecosystem (weekly)` --references--> `patra package manifest`  [INFERRED]
  .github/dependabot.yml → pubspec.yaml
- `Registered device` --conceptually_related_to--> `patra package manifest`  [INFERRED]
  CONTEXT.md → pubspec.yaml
- `analyze job (pub get, analyze, test)` --conceptually_related_to--> `flutter_lints config with platform dirs excluded`  [INFERRED]
  .github/workflows/build.yml → analysis_options.yaml

## Import Cycles
- None detected.

## Communities (219 total, 23 thin omitted)

### Community 0 - "app_localizations.dart"
Cohesion: 0.01
Nodes (238): app_localizations_en.dart, app_localizations_fr.dart, aboutSectionLabel, aboutVersion, addProfile, appLanguage, appLanguageSystem, appTagline (+230 more)

### Community 1 - "app_localizations_fr.dart"
Cohesion: 0.01
Nodes (226): app_localizations.dart, aboutSectionLabel, aboutVersion, addProfile, appLanguage, appLanguageSystem, appTagline, askServerToScan (+218 more)

### Community 2 - "app_localizations_en.dart"
Cohesion: 0.01
Nodes (226): aboutSectionLabel, aboutVersion, addProfile, appLanguage, appLanguageSystem, appTagline, askServerToScan, backToProfiles (+218 more)

### Community 3 - "thumb_strip.dart"
Cohesion: 0.02
Nodes (85): Animation, _accordion, _backfillConcurrent, _baseShare, _baseWidth, build, _centre, _chromeAroundStrip (+77 more)

### Community 4 - "reader_screen.dart"
Cohesion: 0.02
Nodes (124): book_chrome.dart, book_contents.dart, book_layout.dart, book_web_page.dart, development/development_book_page.dart, anchor, aspectRatios, barHeight (+116 more)

### Community 5 - "models.dart"
Cohesion: 0.02
Nodes (93): ChapterContent get, adminRole, ageRestricted, and, apiKey, aspectRatio, aspectRatioFor, BookInfo (+85 more)

### Community 6 - "session.dart"
Cohesion: 0.04
Nodes (56): ../api/account_id.dart, ../api/client_device.dart, AuthState get, Exception, accountId, activeId, _activeKey, ageRestricted (+48 more)

### Community 7 - "theme.dart"
Cohesion: 0.03
Nodes (79): Duration get, base, body, bookSideMargin, build, color, colors, _controller (+71 more)

### Community 8 - "KavitaClient (lib/src/api/kavita_client.dart)"
Cohesion: 0.16
Nodes (16): ConnectionFailureKind.blockedByBrowser, ChapterDto.sortOrder is the reading order, Cleartext HTTP permitted on both platforms, ConnectionFailure (connection_failure.dart), The Kavita client is deliberately hand-written, android.permission.INTERNET in the main manifest, KavitaClient (lib/src/api/kavita_client.dart), Kavita (self-hosted server) (+8 more)

### Community 9 - "book_face.dart"
Cohesion: 0.03
Nodes (65): _atRule, BookFont, BookFontFile, BookFontsKey, bookStyleSheets, build, cache, classes (+57 more)

### Community 10 - "patra package manifest"
Cohesion: 0.05
Nodes (50): Dependabot pub ecosystem (weekly), Administrator, Auth key, Avatar, Catalogue, Chapter, Continue (the promotion), Credential (+42 more)

### Community 11 - "kavita_client.dart"
Cohesion: 0.03
Nodes (58): Dio, Dio get, allSeriesForLibrary, apiKey, authKey, _bareDio, bareHttpClient, baseUrl (+50 more)

### Community 12 - "page_loading.dart"
Cohesion: 0.10
Nodes (21): AlignmentGeometry, BoxFit, alignment, build, createState, dispose, explain, explainAfter (+13 more)

### Community 13 - "app.dart"
Cohesion: 0.08
Nodes (29): features/downloads/downloads_screen.dart, features/home/home_screen.dart, features/library/library_screen.dart, features/login/login_screen.dart, features/profiles/profile_picker_screen.dart, features/reader/reader_screen.dart, features/series/series_detail_screen.dart, features/settings/settings_screen.dart (+21 more)

### Community 14 - "measure_page_shapes.dart"
Cohesion: 0.04
Nodes (45): HttpClient, _Api, apiKey, base, buffer, chapterInfo, chapters, _client (+37 more)

### Community 15 - "home_hero_test.dart"
Cohesion: 0.06
Nodes (34): LibraryType, LibraryTypeNaming, NavigatorState, _backdrop, _chapter, client, close, fetch (+26 more)

### Community 16 - "series_detail_screen.dart"
Cohesion: 0.03
Nodes (75): Chapter get, ../../entity_naming.dart, boxInset, _Buckets, chapter, ChapterSort, child, children (+67 more)

### Community 17 - "_"
Cohesion: 0.06
Nodes (42): _, alreadyRunning, animation, any, asked, _askForScan, available, build (+34 more)

### Community 18 - "home_screen.dart"
Cohesion: 0.05
Nodes (48): catalogue, ../catalogue/catalogue_reads.dart, continue_hero.dart, ../downloads/resume_strip.dart, Library, best, build, ContinueHero (+40 more)

### Community 19 - "client_identity_test.dart"
Cohesion: 0.09
Nodes (21): package:patra/src/api/client_device.dart, _android, client, _clientWith, close, delete, _device, _DeviceAdapter (+13 more)

### Community 20 - "profile_preferences.dart"
Cohesion: 0.03
Nodes (63): abstract class, bookLineHeight, bookLineHeightFor, bookReadingFace, bookReadingFaceFor, bookTextSize, bookTextSizeFor, build (+55 more)

### Community 21 - "test_support.dart"
Cohesion: 0.03
Nodes (60): package:patra/src/downloads/network_kind.dart, required int chapterId,
  String, available, bytes, card, catalogueVolumesFixture, channel, chapter (+52 more)

### Community 22 - "client_identity.dart"
Cohesion: 0.05
Nodes (36): appName, appVersion, ClientIdentity, ClientPlatform, _describeDevice, deviceId, _deviceIdKey, deviceModel (+28 more)

### Community 23 - "dart:convert"
Cohesion: 0.04
Nodes (55): dart:convert, accountIdFrom, _padded, segments, package:patra/src/auth/session.dart, package:patra/src/branding/patra_font_licenses.dart, package:patra/src/external_links.dart, package:patra/src/features/settings/settings_screen.dart (+47 more)

### Community 24 - "series_list_views_test.dart"
Cohesion: 0.05
Nodes (36): MemoryKeychain? keychain,
  bool, package:patra/src/downloads/downloads_provider.dart, package:patra/src/features/series/series_selection.dart, package:patra/src/widgets/download_badge.dart, above, cacheDir, _chapter, client (+28 more)

### Community 25 - "profile_lock_sheet.dart"
Cohesion: 0.07
Nodes (31): biometricsProvider, askProfilePin, _backspace, _biometrics, build, child, chooseProfilePin, choosing (+23 more)

### Community 26 - "downloads_service.dart"
Cohesion: 0.02
Nodes (99): ../features/reader/book_face.dart, ../features/reader/book_markup.dart, ../features/reader/book_page.dart, _adoptUncommittedPages, _ambiguousQueue, batchId, bookScrollId, bytes (+91 more)

### Community 27 - "patra_launch.dart"
Cohesion: 0.07
Nodes (28): AnimationController, build, child, _controller, createState, didChangeDependencies, didUpdateWidget, dispose (+20 more)

### Community 28 - "profile_lock.dart"
Cohesion: 0.08
Nodes (24): accepts, build, clear, _digest, _flush, forPin, fromJson, hash (+16 more)

### Community 29 - "kavitaClientProvider"
Cohesion: 0.08
Nodes (28): authProvider, kavitaClientProvider, profileCatalogueProvider, profileDownloadsProvider, _run, syncPendingProgress, _CopyCover, _ProfileFace (+20 more)

### Community 30 - "reader_test.dart"
Cohesion: 0.04
Nodes (48): CustomScrollView, InteractiveViewer, Key? readerKey,
  int, LibraryType? libraryType,
  Size, required int initialPage,
  
  
  
  ReadingDirection?, required int pagesRead,
  int, Scrollable, Slider (+40 more)

### Community 31 - "Continuous vertical reader: zoom and navigation research"
Cohesion: 0.04
Nodes (46): 1. State model, 2. Layout, 3. Gestures and alternate controls, 4. Current-page and progress stability, 5. Navigation target, 6. Delivery sequence, Acceptance and test matrix, `/api/Reader/file-dimensions` and chapter info (+38 more)

### Community 32 - "magnify_gesture.dart"
Cohesion: 0.07
Nodes (28): anchor, _band, contain, content, _degenerate, drawnContent, fromLTWH, half (+20 more)

### Community 33 - "book_markup.dart"
Cohesion: 0.06
Nodes (34): dart:typed_data, at, _attribute, _attributeMatch, attributes, _attributeValue, BookAttribute, bookAttributes (+26 more)

### Community 34 - "List"
Cohesion: 0.05
Nodes (34): DioException get, generated/app_localizations.dart, patraLocalizationsDelegates, List, MemoryKeychain? keychain,
  Locale, package:patra/src/keychain.dart, package:patra/src/settings/mobile_data.dart, package:patra/src/widgets/mobile_data_gate.dart (+26 more)

### Community 35 - "analyze job (pub get, analyze, test)"
Cohesion: 0.09
Nodes (29): Dependabot github-actions ecosystem (weekly), analyze job (pub get, analyze, test), Build the App Bundle, build-android job, build-ios job, Debug APK sideload fallback, Resolve the profile and write ExportOptions.plist, Forget the signing material (always) (+21 more)

### Community 36 - "series_sections_test.dart"
Cohesion: 0.06
Nodes (31): int? stoppedChapter,
  bool, LinearProgressIndicator, build, cacheDir, _chapter, client, close, delegates (+23 more)

### Community 37 - "my_application.cc"
Cohesion: 0.09
Nodes (22): FlPluginRegistry, FlView, GApplication, gboolean, gchar, GObject, GtkApplication, fl_register_plugins() (+14 more)

### Community 38 - "book_chrome.dart"
Cohesion: 0.08
Nodes (25): AaButton, BookPageNumeral, BookTapZones, BookTopBar, build, chapterName, counter, createState (+17 more)

### Community 39 - "_ReaderScreenState"
Cohesion: 0.11
Nodes (32): libraryNameProvider, appFaceFilesProvider, bookDocumentRootProvider, bookFontProvider, bookFontsCacheProvider, bookWebEngineProvider, bookContentsProvider, _BookPage (+24 more)

### Community 40 - "downloads_provider.dart"
Cohesion: 0.03
Nodes (73): downloads_service.dart, _answerLaunchPrompt, _asked, _asking, awaitingResume, batchSummary, build, bySeries (+65 more)

### Community 41 - "Profile lock (lib/src/lock/profile_lock.dart)"
Cohesion: 0.22
Nodes (13): ADR-0003 (a server is an address, a profile is a person), ADR-0004 (the refresh-token pair is gone), One credential, two mechanisms (the account auth key), Credential (sealed password-or-authKey type), DeviceBiometrics (lib/src/lock/biometrics.dart), Domain docs (single-context CONTEXT.md and docs/adr/), imageCacheKey (one cover fetched once per household), The lock's copy refuses the sentence it would be easiest to write (+5 more)

### Community 42 - "page_rail.dart"
Cohesion: 0.06
Nodes (31): bottomGap, build, controller, createState, dispose, _documentAt, _dragging, _dragPage (+23 more)

### Community 43 - "external_links.dart"
Cohesion: 0.18
Nodes (11): copyright, ExternalLinks, externalLinksProvider, legalese, open, privacy, source, SystemLinks (+3 more)

### Community 44 - "reader_settings_sheet.dart"
Cohesion: 0.04
Nodes (49): direction_icon.dart, ../features/reader/book_layout.dart, ../features/reader/reading_direction.dart, ../features/reader/strip_geometry.dart, bookFamily, caption, _captionStyle, child (+41 more)

### Community 45 - "eink_mode_test.dart"
Cohesion: 0.05
Nodes (42): CircularProgressIndicator, MaterialPageRoute, package:patra/src/app.dart, package:patra/src/branding/patra_launch.dart, package:patra/src/features/launch/launch_animation.dart, package:patra/src/motion.dart, package:patra/src/settings/eink_mode.dart, package:patra/src/widgets/patra_spinner.dart (+34 more)

### Community 46 - "image_cache_store.dart"
Cohesion: 0.11
Nodes (18): dart:isolate, DateTime?, _cacheKey, clear, dir, entries, _lastTrim, _measure (+10 more)

### Community 47 - "saved_chapters_per_profile_test.dart"
Cohesion: 0.10
Nodes (19): Locale, _Adapter, _catalogueRoot, client, close, fetch, _lea, locale (+11 more)

### Community 48 - "catalogue_store.dart"
Cohesion: 0.05
Nodes (43): _catalogueRoot, _deleteSeries, dirNameFor, _file, fromJson, isEmpty, libraries, _librariesRevision (+35 more)

### Community 49 - "AppDelegate"
Cohesion: 0.11
Nodes (14): Any, Flutter, FlutterAppDelegate, FlutterImplicitEngineBridge, FlutterImplicitEngineDelegate, FlutterSceneDelegate, AppDelegate, Bool (+6 more)

### Community 50 - "session_scope.dart"
Cohesion: 0.10
Nodes (20): catalogue/catalogue_provider.dart, features/launch/launch_animation.dart, auth, build, child, _container, createState, dispose (+12 more)

### Community 51 - "strip_geometry.dart"
Cohesion: 0.06
Nodes (30): double get, IndexedWidgetBuilder, anchorAt, build, childCount, decodeWidthFor, estimateMaxScrollOffset, fraction (+22 more)

### Community 52 - "main.dart"
Cohesion: 0.07
Nodes (28): auth, cacheLimit, catalogue, einkMode, identity, imageCache, keychain, launchingInto (+20 more)

### Community 53 - "settings_screen.dart"
Cohesion: 0.05
Nodes (41): ../../api/client_identity.dart, ../../downloads/image_cache_store.dart, ../../external_links.dart, _avatarSize, cacheBytes, caption, _captionStyle, child (+33 more)

### Community 54 - "package:material_ui/material_ui.dart"
Cohesion: 0.04
Nodes (53): CachedNetworkImage, Container, CustomPaint, LoginResult, LibraryType? libraryType,
  Locale, package:cached_network_image/cached_network_image.dart, package:material_ui/material_ui.dart, package:patra/src/branding/patra_mark.dart (+45 more)

### Community 55 - "patra_logo_paths.dart"
Cohesion: 0.17
Nodes (11): dart:ui, leaf1, leaf2, markHeight, markWidth, PatraLogoPaths, splitX, wordmark (+3 more)

### Community 56 - "dart:io"
Cohesion: 0.03
Nodes (79): dart:io, FilledButton, InkWell, package:integration_test/integration_test_driver_extended.dart, package:patra/src/catalogue/catalogue_provider.dart, package:patra/src/catalogue/catalogue_reads.dart, package:patra/src/catalogue/catalogue_store.dart, package:patra/src/features/home/continue_hero.dart (+71 more)

### Community 57 - "book_reader_harness.dart"
Cohesion: 0.04
Nodes (46): Locale? locale,
  
  
  Size, String? html,
  int, adapter, addressedPicture, _answer, askedPages, bookPages, BookPost (+38 more)

### Community 58 - "direction_icon.dart"
Cohesion: 0.20
Nodes (9): ReadingDirection, build, color, direction, DirectionIcon, paint, shouldRepaint, size (+1 more)

### Community 59 - "cover.dart"
Cohesion: 0.08
Nodes (23): cover_placeholder.dart, EdgeInsetsGeometry, build, child, ChromePill, onTap, padding, tooltip (+15 more)

### Community 60 - "reading_settings.dart"
Cohesion: 0.07
Nodes (28): book,

  
  
  serif,, leftToRight,
  rightToLeft,, BookType, defaultBookLineHeight, defaultBookReadingFace, defaultBookTextSize, directionNamed, forBook (+20 more)

### Community 61 - "strip_width.dart"
Cohesion: 0.04
Nodes (50): Drag?, _anchor, build, _capture, child, _clampedBy, clampWidthFactor, controller (+42 more)

### Community 62 - "ConsumerWidget"
Cohesion: 0.07
Nodes (58): ConsumerWidget, didUpdateWidget, offlineProvider, batchSummaryProvider, chapterDirProvider, downloadMembershipProvider, downloadRecordProvider, downloadsProvider (+50 more)

### Community 63 - "_"
Cohesion: 0.10
Nodes (23): AsyncValue, FutureProvider, ResolvedFailure, _, CatalogueDeps, CatalogueRead, _deps, _fetch (+15 more)

### Community 64 - "strip_width_test.dart"
Cohesion: 0.04
Nodes (45): package:patra/src/features/reader/strip_width.dart, RenderBox, RenderSliverMultiBoxAdaptor?, required double to,
  int, _aspectRatioFor, bottom, _brokenImage, build (+37 more)

### Community 65 - "ADR-0003 — A profile is a Kavita account, and there are no local ones"
Cohesion: 0.13
Nodes (13): ADR-0003 — A profile is a Kavita account, and there are no local ones, Consequences, Context, Cost, accepted, Decision, No invite flow is shipped, Why, ADR-0005 — The catalogue is what the device remembers, and it is files (+5 more)

### Community 66 - "The per-profile catalogue"
Cohesion: 0.15
Nodes (16): The entry round trip is hidden by the launch animation, Cache-first overlay precedence rule, The per-profile catalogue, A cover is never pinned; the answer is a real placeholder, drift (rejected, but not for the usual reason), Files, not a database, hive_ce (the near-free alternative, rejected), isResolvedFailure means something new (+8 more)

### Community 67 - "book_page.dart"
Cohesion: 0.04
Nodes (51): book_face.dart, Iterable, at, block, blocks, _blockTags, body, bold (+43 more)

### Community 68 - "patraAccent = progress/identity, patraOffline = downloads/offline"
Cohesion: 0.16
Nodes (14): patraAccent = progress/identity, patraOffline = downloads/offline, /api/Series/currently-reading does not mean what it says, Claude Design handoff (.claude/design/HANDOFF.md), featuredSeries (continue_hero.dart), hasReadingProgress (the hero asks about the series), markChapterRead (mark-multiple-read / -unread), POST /api/Series/on-deck, ProfileAvatar and _FaceBadge (+6 more)

### Community 69 - "DownloadsService (<documents>/downloads/<profile>/<chapterId>/)"
Cohesion: 0.10
Nodes (24): ADR-0001 reader magnify gesture, GET /api/Reader/chapter-info pageDimensions, A column of rows runs the full width at the app's gutter, DownloadsNotifier must re-read state.value after an await, DownloadsService (<documents>/downloads/<profile>/<chapterId>/), A shelf and the reader canvas run edge to edge, A grid of cards takes another column, not a bigger card, ImageCacheStore.trim (a capped image cache) (+16 more)

### Community 70 - "page_shape.dart"
Cohesion: 0.18
Nodes (10): build, isVertical, measuredPagesNeeded, _median, middle, of, PageShape, pageShapesProvider (+2 more)

### Community 71 - "resume_point.dart"
Cohesion: 0.12
Nodes (16): bySortOrder, entries, entryCoverUrl, entryPictured, entryUnderWay, inVolumes, isWholeVolume, loose (+8 more)

### Community 72 - "downloads_provider_test.dart"
Cohesion: 0.04
Nodes (53): package:patra/src/lifecycle.dart, Profile? session,
  bool, active, activeChapterRequests, adapter, _arrived, _at, _chapter (+45 more)

### Community 73 - "store_screenshots_test.dart"
Cohesion: 0.06
Nodes (35): back, bar, _beat, binding, centre, cover, _deadline, drag (+27 more)

### Community 74 - "int get"
Cohesion: 0.20
Nodes (9): int get, firstOf, indexOf, length, of, _slotOfPage, slots, spanOf (+1 more)

### Community 75 - "ADR-0006 — The strip is zoomed by laying it out wider, not by transforming it"
Cohesion: 0.20
Nodes (9): ADR-0006 — The strip is zoomed by laying it out wider, not by transforming it, Consequences, Considered options, and why not, Context, Cost, accepted, Decision, Prototype, Sources (+1 more)

### Community 76 - "Hyphenating a book's prose: where the breaks come from, and who draws the mark"
Cohesion: 0.15
Nodes (13): 1. Where the break points come from, 2. Which languages, and what they cost, 3. Which language a book is in — and how that answers #118 consistently, 4. Who draws the hyphen — the question with no cheap answer, 5. What our own line breaker would cost what is already built, 6. Does justification come back, Addendum, 2026-09-20 — the browser distinguishes the language, and a fourth route was never instructed, Executive recommendation (+5 more)

### Community 77 - "golden_server.dart"
Cohesion: 0.04
Nodes (50): HttpServer?, adb, _answers, _arg, body, bytes, client, contentType (+42 more)

### Community 78 - "demo_server.dart"
Cohesion: 0.04
Nodes (51): _arg, _body, _Chapter, chapterById, chapterInfoJson, chapterJson, chapters, coverDrawing (+43 more)

### Community 79 - "saved_copies_test.dart"
Cohesion: 0.05
Nodes (45): DownloadsNotifier, DownloadsState, package:patra/src/features/downloads/downloads_screen.dart, package:patra/src/widgets/download_pill.dart, _answer, build, chapter, _chapterId (+37 more)

### Community 80 - "ADR-0002 — One rule decides where reading resumes, and it is ours"
Cohesion: 0.18
Nodes (11): ADR-0002 — One rule decides where reading resumes, and it is ours, Consequence, Context, Home screen Continue hero, GET /api/Reader/continue-point (deliberately uncalled), Cost, accepted, Decision, readOverridesProvider (optimistic write) (+3 more)

### Community 81 - "cover_placeholder.dart"
Cohesion: 0.09
Nodes (21): _apart, _bandFor, _brighter, build, choice, CoverPlaceholder, coverPlaceholderTones, _dimmest (+13 more)

### Community 82 - "gen_web_mark.dart"
Cohesion: 0.03
Nodes (62): accent, add, addQuadratic, argb, baseline, _bottom, _Bounds, box (+54 more)

### Community 83 - "Compact three-blade frond variant (icons at or under 72px)"
Cohesion: 0.19
Nodes (13): Accent-coloured centre blade and stem, 72px master-selection rule for icon rasterisation, Compact three-blade frond variant (icons at or under 72px), Five-blade fan frond variant (icons above 72px), iOS App Icon 40x40@1x (40px, iPad notification/spotlight), iOS App Icon 40x40@2x (80px, iPhone/iPad spotlight), iOS App Icon 40x40@3x (120px, iPhone spotlight), iOS App Icon 50x50@1x (50px, legacy iPad spotlight) (+5 more)

### Community 84 - "mobile_data_gate.dart"
Cohesion: 0.18
Nodes (11): ../downloads/network_kind.dart, allowed, answer, build, createState, _dontAskAgain, _MobileDataDialog, _MobileDataDialogState (+3 more)

### Community 85 - "72px threshold: small icons render from the compact master"
Cohesion: 0.20
Nodes (12): Accent-purple centre blade and stem carry identity, iOS Marketing Icon 1024px (five-blade frond), App icons are opaque RGB with no alpha channel, Patra palm frond mark (five capsule blades on ink), 72px threshold: small icons render from the compact master, iOS Notification Icon 20px (compact frond), iOS Notification Icon 40px (compact frond), iOS Notification Icon 60px (compact frond) (+4 more)

### Community 86 - "package:flutter_riverpod/flutter_riverpod.dart"
Cohesion: 0.04
Nodes (57): Finder get, IconButton, package:flutter_riverpod/flutter_riverpod.dart, package:patra/l10n/generated/app_localizations.dart, package:patra/l10n/localization_delegates.dart, package:patra/src/features/home/home_screen.dart, package:patra/src/features/library/library_screen.dart, settings/eink_mode.dart (+49 more)

### Community 87 - "A profile is exactly one Kavita account"
Cohesion: 0.22
Nodes (11): accountIdFrom(token) — the key is derivable offline, Local profiles / personas (rejected), The lock belongs on unrestricted profiles, There is no kids mode to build, A profile is exactly one Kavita account, ProgressDto has no user field, Server-side access gating (MemberDto.libraries, AgeRestrictionDto), An auth key is a whole account (+3 more)

### Community 88 - "book_reader_test.dart"
Cohesion: 0.04
Nodes (47): BoxDecoration, DecoratedBox, JavaScriptMode?, NavigationRequestCallback?, NeverScrollableScrollPhysics, package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart, PageEventCallback?, PageView (+39 more)

### Community 89 - "patra_mark.dart"
Cohesion: 0.20
Nodes (9): build, color, height, paint, PatraMark, shouldRepaint, _wordBounds, patra_logo_paths.dart (+1 more)

### Community 90 - "page_rail_test.dart"
Cohesion: 0.08
Nodes (23): package:patra/src/features/reader/page_rail.dart, package:patra/src/features/reader/strip_geometry.dart, ScrollController, 8, _bottomGap, geometry, _Harness, _heightAt (+15 more)

### Community 92 - "Patra palm frond mark (app icon rendering)"
Cohesion: 0.36
Nodes (10): iOS App Icon 60x60@2x (120px) — five-blade frond, iOS App Icon 60x60@3x (180px) — five-blade frond, Patra palm frond mark (app icon rendering), iOS App Icon 72x72@1x (72px) — compact three-blade frond, Compact master below 72px (icon size rule), iOS App Icon 72x72@2x (144px) — five-blade frond, iOS App Icon 76x76@1x (76px) — five-blade frond, just above the compact threshold, iOS icons carry no alpha channel (opaque RGB, 8-bit truecolor) (+2 more)

### Community 93 - "Patra palm frond mark (rasterised launcher artwork)"
Cohesion: 0.31
Nodes (9): Compact-master size rule at 72px, Legacy Android launcher icon, hdpi (72px), Platform 22.7% corner baked into the bitmap, Legacy Android launcher icon, mdpi (48px), Patra palm frond mark (rasterised launcher artwork), Legacy Android launcher icon, xhdpi (96px), Legacy Android launcher icon, xxhdpi (144px), Accent centre blade on the ink ground (+1 more)

### Community 94 - "library_scan_test.dart"
Cohesion: 0.05
Nodes (36): Completer, dart:async, NavigationBar, package:patra/src/features/reader/thumb_strip.dart, PopupMenuItem, required bool admin,
  bool, _Adapter, client (+28 more)

### Community 95 - "ADR-0008 — Kavita paginates a book; the app parses no EPUB"
Cohesion: 0.25
Nodes (7): ADR-0008 — Kavita paginates a book; the app parses no EPUB, Consequence, Considered options, Context, Cost, accepted, Decision, Why

### Community 96 - "Patra Frond Mark (five-blade master, 1024px)"
Cohesion: 0.40
Nodes (5): Accent centre blade and stem, Five-blade fan geometry, Parchment alpha ladder on the outer blades, Patra Frond Mark (five-blade master, 1024px), Patra ink ground (#16141C full-bleed)

### Community 97 - "profile_switch_test.dart"
Cohesion: 0.11
Nodes (18): package:patra/src/session_scope.dart, _Adapter, _app, close, fetch, identity, _lea, main (+10 more)

### Community 98 - "ADR-0001 — A one-finger drag magnifies the page, and the border wins"
Cohesion: 0.25
Nodes (7): ADR-0001 — A one-finger drag magnifies the page, and the border wins, Consequences, Context, Corrections after review, Decision, The prototype, What was tried

### Community 99 - "offlineProvider"
Cohesion: 0.15
Nodes (14): Android job: android/key.properties switch, KavitaClient._bearerIsIrrelevant, Build number is github.run_number, ClientDevice headers (client_device.dart), ClientIdentity (app version read off the binary), iOS job: signed TestFlight path or unsigned IPA fallback, MangaFormat.isImageReadable (PDF reads, EPUB cannot), offlineProvider (+6 more)

### Community 100 - "ProfilePreferencesStore (profile_preferences.dart)"
Cohesion: 0.16
Nodes (15): reading_settings.dart / locale_settings.dart as device defaults, LibraryTypeNaming (lib/src/entity_naming.dart), The fixed French glossary, _PatraShell._labelsFit (the bottom bar measures its labels), The language is the only preference written twice, LibraryType (Manga/Comic/Book/Image/LightNovel/ComicVine), localeProvider and languageEndonym, Localization (app_en.arb template, app_fr.arb) (+7 more)

### Community 101 - "A profile persists the auth key and nothing else"
Cohesion: 0.33
Nodes (7): apiKey is the opds auth key, one row not a concept, A profile persists the auth key and nothing else, Using the auth key as the request scheme (rejected alternative), LoginDto ignores username/password when ApiKey is passed, POST /api/Plugin/authenticate (rejected alternative), refresh-token on 0.9.0.x must not be leaned on, Token lifetimes are absent from the spec

### Community 102 - "Issue tracker: GitHub"
Cohesion: 0.29
Nodes (6): Conventions, Issue tracker: GitHub, Pull requests as a triage surface, Wayfinding operations, When a skill says "fetch the relevant ticket", When a skill says "publish to the issue tracker"

### Community 103 - "strip_geometry_test.dart"
Cohesion: 0.08
Nodes (24): , 8, controller, fraction, geometry, _heightAt, images, main (+16 more)

### Community 104 - "patra_signature.dart"
Cohesion: 0.11
Nodes (18): _baseline, build, _dotCentre, _dotGap, _dotRadius, dotScale, _em, heightFor (+10 more)

### Community 105 - "Patra"
Cohesion: 0.29
Nodes (6): Architecture, Development, Install, Patra, Roadmap, Status

### Community 106 - "profile_picker_screen.dart"
Cohesion: 0.08
Nodes (27): _AddFace, _avatarSize, build, busy, createState, _enter, _entering, _error (+19 more)

### Community 107 - "ADR-0004 — The auth key is the only secret a profile keeps"
Cohesion: 0.33
Nodes (6): ADR-0004 — The auth key is the only secret a profile keeps, Consequences, Context, Cost, accepted, Decision, Why

### Community 108 - "Domain Docs"
Cohesion: 0.33
Nodes (5): Before exploring, read these, Domain Docs, File structure, Flag ADR conflicts, Use the glossary's vocabulary

### Community 109 - "patra_spinner.dart"
Cohesion: 0.18
Nodes (13): double?, AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, AppLocalizationsFr, of, backgroundColor, build (+5 more)

### Community 110 - "book_web_page.dart"
Cohesion: 0.05
Nodes (42): @visibleForTesting, book_document.dart, removalsSettled, FaceFiles, anchor, bookAnchorHeard, bookBridge, bookBridgeScript (+34 more)

### Community 112 - "page_shape_test.dart"
Cohesion: 0.07
Nodes (27): MangaFormat, SeriesSelectionNotifier, package:patra/src/features/reader/book_face.dart, package:patra/src/features/reader/page_shape.dart, package:patra/src/settings/reading_settings.dart, Set, main, catalogue (+19 more)

### Community 113 - "page_loading_test.dart"
Cohesion: 0.19
Nodes (12): Image, ImageInfo, ImageProvider, package:patra/src/features/reader/page_loading.dart, _Arrives, _drawn, loadImage, main (+4 more)

### Community 114 - "book_rewrite.dart"
Cohesion: 0.02
Nodes (89): addressDepth, _addressFunction, _asBrowserReadsIt, _asciiEntities, _atRuleEnd, _attributeValue, _block, _blocks (+81 more)

### Community 119 - "package:flutter/foundation.dart"
Cohesion: 0.33
Nodes (5): _families, _registered, registerPatraFontLicenses, package:flutter/foundation.dart, package:flutter/services.dart

### Community 126 - "package:patra/src/api/kavita_client.dart"
Cohesion: 0.03
Nodes (66): package:patra/src/api/client_identity.dart, package:patra/src/api/kavita_client.dart, package:patra/src/api/models.dart, package:patra/src/features/login/login_screen.dart, package:patra/src/features/reader/reader_screen.dart, package:patra/src/features/series/series_detail_screen.dart, package:patra/src/resume_point.dart, package:patra/src/routes.dart (+58 more)

### Community 128 - "Where a page stops being a page: the vertical threshold"
Cohesion: 0.17
Nodes (12): A second library, one anybody can re-run: Kavita's public demo, How to re-run it, Sources, The answer, The measurement — one real library, The question, What #57 implements, What is still thin (+4 more)

### Community 129 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.06
Nodes (33): CachedNetworkImageProvider, ColoredBox, FileImage, FractionallySizedBox, MemoryImage, package:flutter/rendering.dart, package:flutter_slidable/flutter_slidable.dart, package:flutter_test/flutter_test.dart (+25 more)

### Community 130 - "ADR-0007 — A reading direction is resolved through a chain, and only the direction is remembered per series"
Cohesion: 0.13
Nodes (14): A direction per library, shipped (#65), ADR-0007 — A reading direction is resolved through a chain, and only the direction is remembered per series, Amendment — 2026-09-13 (#56), Amendment — 2026-09-13 (#57), Amendment — 2026-09-13 (#58), Amendment — 2026-09-13 (#58, shipped), Amendment — 2026-09-13 (#65), Amendment — 2026-09-20 (#118) (+6 more)

### Community 131 - "development_book_page.dart"
Cohesion: 0.06
Nodes (34): BookPage, class, EdgeInsets, anchor, _carried, chapterId, _copy, createState (+26 more)

### Community 132 - "catalogue_overlay.dart"
Cohesion: 0.11
Nodes (19): catalogue_provider.dart, fetch, held, heldSpine, librariesRevisionProvider, live, onDeckOverlay, _onDeckReadProvider (+11 more)

### Community 133 - "reading_direction.dart"
Cohesion: 0.05
Nodes (35): _fromPlatform, OnMobileData, build, canPromoteToLibrary, ChapterDirection, ChapterDirectionKey, declaredDirectionsProvider, detected (+27 more)

### Community 134 - "HttpClientAdapter"
Cohesion: 0.03
Nodes (64): DioException, DioExceptionType?, HttpClientAdapter, Object?, package:patra/src/api/connection_failure.dart, BookAdapter, _Adapter, body (+56 more)

### Community 135 - "Patra brand"
Cohesion: 0.20
Nodes (9): Iconography, Identity, Layout, Patra brand, Progress, downloads and state, The reader, The two colour rules, Type (+1 more)

### Community 136 - "book_golden_test.dart"
Cohesion: 0.05
Nodes (37): Duration, _ask, back, bar, _beat, client, _composed, _control (+29 more)

### Community 137 - "eink_mode.dart"
Cohesion: 0.18
Nodes (11): bool get, build, choose, _chosen, EinkMode, EinkModeStore, einkModeStoreProvider, isOn (+3 more)

### Community 138 - "The Kavita API client"
Cohesion: 0.50
Nodes (3): Kavita API client — deliberately hand-written, Reaching the server: cleartext, and saying what went wrong, The Kavita API client

### Community 139 - "../api/models.dart"
Cohesion: 0.08
Nodes (23): ../api/models.dart, chaptersTitle, chapterTitle, numberedChapterLabel, specialsTitle, storylineTitle, terseTitle, volumeLabel (+15 more)

### Community 141 - "book-hyphenation.md"
Cohesion: 0.29
Nodes (3): A book, Reader, The reader

### Community 143 - "catalogue_reads.dart"
Cohesion: 0.12
Nodes (16): catalogue_overlay.dart, catalogue_read.dart, SeriesMetadata, heldLibraryTypeProvider, libraries, libraryTypeProvider, list, null (+8 more)

### Community 146 - "login_screen.dart"
Cohesion: 0.07
Nodes (27): ../../api/connection_failure.dart, FormState, _askForServer, _buildForm, _busy, child, createState, didChangeDependencies (+19 more)

### Community 147 - "State"
Cohesion: 0.12
Nodes (24): PatraLaunch, _PatraLaunchState, BookBottomBar, _BookBottomBarState, BookWebPage, _BookWebPageState, _BookView, _BookViewState (+16 more)

### Community 151 - "The profile picker (/profiles)"
Cohesion: 0.17
Nodes (13): Android adaptive icon (drawable/patra_mark.xml), FrondGeometry.boundsOf, LaunchStage / launch_composition.dart, The OS launch screen is the ink and nothing else, LaunchAnimation, LaunchSlot registry (LaunchLogoSlot, LaunchWordmarkSlot), The outro adapts to the screen it lands on, not to a flag, Blades are turned like pages, not grown in place (+5 more)

### Community 152 - "book_document.dart"
Cohesion: 0.10
Nodes (19): book_markup.dart, book_rewrite.dart, _appFaceAssets, appFaceFiles, assets, BookPageFiles, create, document (+11 more)

### Community 153 - "UserDto.isAdmin (role read from the login response)"
Cohesion: 0.47
Nodes (6): Admin scan request from the Library tab's app-bar menu, AuthNotifier.clearAdmin (a 403 clears the flag), currentLibraryProvider, POST /api/Library/scan (admin only), LibraryScanNotifier, UserDto.isAdmin (role read from the login response)

### Community 154 - "ADR-0011 — A second theme is deferred, not rejected"
Cohesion: 0.13
Nodes (13): ADR-0011 — A second theme is deferred, not rejected, Consequence, Considered options, Context, Cost, accepted, Decision, Why, ADR-0014 — The e-ink mode is the device's, and an e-ink maker is its default (+5 more)

### Community 155 - "CLAUDE.md"
Cohesion: 0.11
Nodes (18): Agent skills, Architecture, CLAUDE.md, Commands, Design system — the brand kit is the source of truth, Domain docs, graphify, Issue tracker (+10 more)

### Community 156 - "ADR-0009 — A saved copy keeps the pagination it was made with"
Cohesion: 0.29
Nodes (6): ADR-0009 — A saved copy keeps the pagination it was made with, Consequence, Context, Cost, accepted, Decision, Why

### Community 157 - "catalogue_provider.dart"
Cohesion: 0.10
Nodes (19): catalogue_store.dart, Future, _storeOrNull, CataloguePrefetch, cataloguePrefetchProvider, catalogueRootProvider, catalogueStoreProvider, _done (+11 more)

### Community 158 - "Patra components"
Cohesion: 0.22
Nodes (8): BatchCard, Button, ChapterRow, DownloadPill, Patra components, SectionLabel, SeriesHero, SettingSwitch

### Community 159 - "reading_session_test.dart"
Cohesion: 0.07
Nodes (27): package:patra/src/features/reader/reading_session.dart, package:patra/src/features/reader/spread_layout.dart, SavedChapter? copy,
  bool, _answered, _chapterContainer, _chapterId, client, close (+19 more)

### Community 160 - "ADR-0010 — A book's page is drawn by the app, not handed to a web view"
Cohesion: 0.33
Nodes (6): ADR-0010 — A book's page is drawn by the app, not handed to a web view, Consequence, Context, Cost, accepted, Decision, Why

### Community 161 - "Map"
Cohesion: 0.16
Nodes (25): OfflineNotifier, sessionProvider, _resumePaused, BookFontsCache, PageShapesNotifier, DeclaredDirectionsNotifier, ReadOverridesNotifier, ProfileLocksNotifier (+17 more)

### Community 162 - "catalogue_overlay_test.dart"
Cohesion: 0.09
Nodes (21): AsyncData, package:patra/src/catalogue/catalogue_overlay.dart, adapter, _AnswersThenFails, _AnswersThenHangs, calls, client, close (+13 more)

### Community 163 - "package.json"
Cohesion: 0.29
Nodes (6): description, main, name, private, types, version

### Community 165 - "gen_app_icons.sh"
Cohesion: 0.47
Nodes (5): The header draws the five-blade fan at 24pt, The palm frond mark (five-blade and compact three-blade), android_icon(), ios_icon(), gen_app_icons.sh script

### Community 166 - "dart:math"
Cohesion: 0.22
Nodes (8): dart:math, package:flutter/painting.dart, package:patra/src/features/reader/magnify_gesture.dart, _content, _from, main, _under, _viewport

### Community 167 - "cache_settings.dart"
Cohesion: 0.18
Nodes (13): build, bytes, defaultLimit, ImageCacheLimit, ImageCacheLimitNotifier, imageCacheSettingsProvider, ImageCacheSettingsStore, initialImageCacheLimitProvider (+5 more)

### Community 168 - "downloads_service_test.dart"
Cohesion: 0.07
Nodes (29): DownloadsService, _HeldWriteService, _book, _bookId, _bookPageHtml, _bookWithFontPageHtml, _chapter, client (+21 more)

### Community 169 - "How to design with Patra"
Cohesion: 0.33
Nodes (5): Example: a chapter row, How to design with Patra, Setup, Styling idiom: CSS custom properties and a few classes, Where the truth lives

### Community 170 - "reading_session.dart"
Cohesion: 0.08
Nodes (27): book_page.dart, ChapterInfo, anchorFor, _anchors, arrived, build, _chapter, _chapterId (+19 more)

### Community 172 - "Directory"
Cohesion: 0.40
Nodes (4): Directory, package:patra/src/features/reader/book_document.dart, main, root

### Community 173 - "series_hero.dart"
Cohesion: 0.11
Nodes (16): ../auth/session.dart, cover.dart, build, OfflineIndicator, _coverHeight, _coverWidth, _label, onOpenSeries (+8 more)

### Community 174 - "reading_direction_test.dart"
Cohesion: 0.20
Nodes (9): package:patra/src/features/reader/reading_direction.dart, package:patra/src/settings/profile_preferences.dart, Profile? active,
  Map, container, detected, _lea, main, _romain (+1 more)

### Community 175 - "settings_storage_test.dart"
Cohesion: 0.07
Nodes (29): AnimatedContainer, ImageCacheStore, package:patra/src/downloads/image_cache_store.dart, _Cache, dir, main, store, write (+21 more)

### Community 176 - "The three routes, judged"
Cohesion: 0.50
Nodes (4): `custom_text_engine` 0.1.5 — not a candidate, `hyphen` 0.4.0 — good code, no patterns, Liang here — the recommendation, The three routes, judged

### Community 177 - "graphify_merge_driver_test.dart"
Cohesion: 0.11
Nodes (17): _command, _config, driver, false, _git, graph, inRepo, installed (+9 more)

### Community 178 - "StatelessWidget"
Cohesion: 0.07
Nodes (30): _BottomChrome, _ReaderError, _SettingsCog, _SpineShadow, _TapZones, _TopChrome, _Thumb, _GridRow (+22 more)

### Community 179 - "AsyncValue.isResolvedFailure"
Cohesion: 0.21
Nodes (12): AuthState.atLaunch, DashedBorderPainter (the mark for a place to fill), An empty library is a state, not a blank screen, isLaunchProvider, AsyncValue.isResolvedFailure, kavitaClientProvider, _OfflineHome (an empty state, not the banner returning), OfflineIndicator (a status in the app bar, not a banner) (+4 more)

### Community 180 - "Keychain"
Cohesion: 0.18
Nodes (11): delete, Keychain, read, readAll, SecureKeychain, _storage, write, package:flutter_secure_storage/flutter_secure_storage.dart (+3 more)

### Community 181 - "downloads_resume_strip_test.dart"
Cohesion: 0.12
Nodes (16): package:patra/src/downloads/downloads_service.dart, package:patra/src/features/downloads/resume_strip.dart, _chapter, client, close, container, fetch, _interruptedRoom (+8 more)

### Community 182 - "BookWords"
Cohesion: 0.50
Nodes (5): BookBlock, BookPicture, BookWords, endBlock, parseBookPage

### Community 183 - "downloads_screen.dart"
Cohesion: 0.07
Nodes (27): ../downloads/downloads_provider.dart, ../../format.dart, bytes, chapter, chapterId, chapters, color, _confirmRemove (+19 more)

### Community 184 - "CustomPainter"
Cohesion: 0.29
Nodes (7): CustomPainter, _LaunchPainter, _MarkPainter, _SignaturePainter, _Hatch, DashedBorderPainter, _DirectionPainter

### Community 185 - "book_rewrite_test.dart"
Cohesion: 0.15
Nodes (12): BookSetting, package:patra/src/features/reader/book_markup.dart, package:patra/src/features/reader/book_rewrite.dart, R, _body, language, _lowered, main (+4 more)

### Community 186 - "What the two store listings take"
Cohesion: 0.40
Nodes (4): The check a run has to pass, What the two store listings take, Where the run stands, Where the screenshots' content comes from

### Community 187 - "ADR-0012 — A book is set in the face the book asks for"
Cohesion: 0.29
Nodes (6): ADR-0012 — A book is set in the face the book asks for, Consequence, Context, Cost, accepted, Decision, Why

### Community 189 - "package:dio/dio.dart"
Cohesion: 0.06
Nodes (31): client_identity.dart, kavita_client.dart, announceDevice, identity, null, renameTarget, ConnectionFailure, ConnectionFailureKind (+23 more)

### Community 190 - "openapi_contract_test.dart"
Cohesion: 0.25
Nodes (7): File, main, resolve, schema, schemas, spec, specName

### Community 191 - "ADR-0013 — A book's page is rendered by a web view, sanitised first"
Cohesion: 0.33
Nodes (6): ADR-0013 — A book's page is rendered by a web view, sanitised first, Consequence, Context, Cost, accepted, Decision, Why

### Community 194 - "build"
Cohesion: 0.14
Nodes (19): didChangeAppLifecycleState, serverReachableProvider, serverVersionProvider, imageCacheSizeProvider, imageCacheStoreProvider, onMobileDataProvider, _ActiveProfileCardState, build (+11 more)

### Community 195 - "static const"
Cohesion: 0.13
Nodes (13): ../branding/patra_signature.dart, build, gapEm, PatraLockup, size, build, dotScale, markEm (+5 more)

### Community 196 - "reader_settings_sheet_test.dart"
Cohesion: 0.14
Nodes (13): ChapterDirection? direction,
  String, Opacity, Semantics, _builtIn, libraryName, main, _openBookSheet, _openSheet (+5 more)

### Community 198 - "Widget"
Cohesion: 0.13
Nodes (18): ../../branding/patra_launch.dart, ConsumerState, ConsumerStatefulWidget, _PatraShell, _PatraShellState, build, child, createState (+10 more)

### Community 200 - "book_contents.dart"
Cohesion: 0.18
Nodes (10): BookContentsEntry, build, _contentsIndent, _ContentsList, depth, entries, entry, _EntryRow (+2 more)

### Community 201 - "entity_naming_test.dart"
Cohesion: 0.25
Nodes (7): package:patra/l10n/generated/app_localizations_en.dart, package:patra/l10n/generated/app_localizations_fr.dart, package:patra/src/entity_naming.dart, chapter, en, fr, main

### Community 202 - "device_hints.dart"
Cohesion: 0.15
Nodes (15): AsyncNotifier, ../keychain.dart, keychainProvider, build, DeviceHint, dismiss, _key, _keychain (+7 more)

### Community 203 - "../theme.dart"
Cohesion: 0.04
Nodes (53): ../branding/patra_lockup.dart, Color?, download_stop.dart, ../downloads/downloads_service.dart, IconData, ../../../l10n/generated/app_localizations.dart, SavedChapter, formatBytes (+45 more)

### Community 204 - "The device golden"
Cohesion: 0.33
Nodes (5): Changing the book, or recording again, How a run works, The device golden, What is here, Why it exists

### Community 205 - "profile_avatar.dart"
Cohesion: 0.14
Nodes (13): ../api/kavita_client.dart, Profile, Session, build, dimmed, hex, _Initial, on (+5 more)

### Community 206 - "swipe_turn.dart"
Cohesion: 0.18
Nodes (11): build, child, createState, _distance, null, onSwipe, SwipeSide, SwipeTurn (+3 more)

### Community 207 - "device_golden.sh"
Cohesion: 0.53
Nodes (4): compare_pair(), describe_device(), device_golden.sh script, usage()

### Community 208 - "book_reader_chrome_test.dart"
Cohesion: 0.29
Nodes (6): book_reader_harness.dart, package:patra/src/features/reader/book_chrome.dart, package:patra/src/widgets/reader_settings_sheet.dart, main, _tabletLandscape, _tabletPortrait

### Community 210 - "locale_settings.dart"
Cohesion: 0.20
Nodes (9): _key, _keychain, languageEndonym, load, localeSettingsProvider, LocaleSettingsStore, null, save (+1 more)

### Community 211 - "Credential"
Cohesion: 0.67
Nodes (3): AuthKeyCredential, Credential, PasswordCredential

### Community 212 - "String?"
Cohesion: 0.11
Nodes (16): BookSpacing, chapterAt, found, height, of, steppedTextSize, walk, build (+8 more)

### Community 213 - "@immutable"
Cohesion: 0.40
Nodes (5): @immutable, BookFace, BookAnchor, MagnifyGesture, MagnifyTransform

### Community 214 - "_ThumbStripState"
Cohesion: 0.67
Nodes (3): ThumbStrip, _ThumbStripState, TickerProviderStateMixin

### Community 215 - "AuthNotifier"
Cohesion: 0.25
Nodes (9): AuthNotifier, AuthState, clientIdentityProvider, _commit, initialAuthStateProvider, resume, sessionStorageProvider, signInProvider (+1 more)

### Community 216 - "biometrics.dart"
Cohesion: 0.32
Nodes (7): available, Biometrics, DeviceBiometrics, NoBiometrics, prompt, package:local_auth/local_auth.dart, FakeBiometrics

### Community 221 - "package:flutter/widgets.dart"
Cohesion: 0.33
Nodes (5): AppLifecycleState, AppLifecycleNotifier, build, report, package:flutter/widgets.dart

## Ambiguous Edges - Review These
- `Dependabot github-actions ecosystem (weekly)` → `Upload to the internal test track`  [AMBIGUOUS]
  .github/dependabot.yml · relation: conceptually_related_to

## Knowledge Gaps
- **4285 isolated node(s):** `name`, `version`, `private`, `description`, `main` (+4280 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 4611 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **23 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **What is the exact relationship between `Dependabot github-actions ecosystem (weekly)` and `Upload to the internal test track`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._
- **Why does `Profile lock (lib/src/lock/profile_lock.dart)` connect `Profile lock (lib/src/lock/profile_lock.dart)` to `ProfilePreferencesStore (profile_preferences.dart)`, `patraAccent = progress/identity, patraOffline = downloads/offline`, `AsyncValue.isResolvedFailure`, `The profile picker (/profiles)`, `profile_lock_sheet.dart`?**
  _High betweenness centrality (0.064) - this node is a cross-community bridge._
- **Why does `_` connect `_` to `../api/models.dart`, `page_loading.dart`, `home_screen.dart`, `login_screen.dart`, `kavitaClientProvider`, `List`, `series_hero.dart`, `package:material_ui/material_ui.dart`, `downloads_screen.dart`, `cover.dart`, `package:dio/dio.dart`, `ConsumerWidget`, `static const`, `../theme.dart`, `swipe_turn.dart`, `package:flutter_riverpod/flutter_riverpod.dart`, `int?`, `library_scan_test.dart`, `profile_picker_screen.dart`?**
  _High betweenness centrality (0.045) - this node is a cross-community bridge._
- **Why does `ProfilePreferencesStore (profile_preferences.dart)` connect `ProfilePreferencesStore (profile_preferences.dart)` to `Profile lock (lib/src/lock/profile_lock.dart)`, `AsyncValue.isResolvedFailure`, `DownloadsService (<documents>/downloads/<profile>/<chapterId>/)`?**
  _High betweenness centrality (0.023) - this node is a cross-community bridge._
- **What connects `name`, `version`, `private` to the rest of the system?**
  _4285 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.008368200836820083 - nodes in this community are weakly interconnected._
- **Should `app_localizations_fr.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.00881057268722467 - nodes in this community are weakly interconnected._