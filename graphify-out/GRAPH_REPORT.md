# Graph Report - patra-eink  (2026-12-06)

## Corpus Check
- 268 files · ~562,707 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 5963 nodes · 8427 edges · 233 communities (195 shown, 32 thin omitted)
- Extraction: 99% EXTRACTED · 1% INFERRED · 0% AMBIGUOUS · INFERRED: 85 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `19c2789f`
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
- State
- app.dart
- measure_page_shapes.dart
- page_loading.dart
- series_detail_screen.dart
- _
- home_screen.dart
- client_identity_test.dart
- profile_preferences.dart
- test_support.dart
- client_identity.dart
- profile_lock_ui_test.dart
- series_list_views_test.dart
- profile_lock_sheet.dart
- downloads_service.dart
- patra_launch.dart
- profile_lock.dart
- connection_failure_test.dart
- reader_test.dart
- Continuous vertical reader: zoom and navigation research
- magnify_gesture.dart
- book_markup.dart
- auth_test.dart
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
- StatelessWidget
- image_cache_store.dart
- ConsumerWidget
- catalogue_store.dart
- AppDelegate
- session_scope.dart
- strip_geometry.dart
- main.dart
- settings_screen.dart
- package:patra/src/api/kavita_client.dart
- patra_logo_paths.dart
- dart:io
- book_reader_harness.dart
- catalogue_overlay_test.dart
- cover.dart
- reading_settings.dart
- strip_width.dart
- kavitaClientProvider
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
- typedef
- 72px threshold: small icons render from the compact master
- test_support.dart
- A profile is exactly one Kavita account
- book_reader_test.dart
- patra_mark.dart
- page_rail_test.dart
- home_hero_test.dart
- Patra palm frond mark (app icon rendering)
- Patra palm frond mark (rasterised launcher artwork)
- library_scan_test.dart
- ADR-0008 — Kavita paginates a book; the app parses no EPUB
- Patra Frond Mark (five-blade master, 1024px)
- String?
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
- MainActivity
- page_shape_test.dart
- eink_mode_test.dart
- book_rewrite.dart
- The graphify union merge driver (two halves)
- Issue tracker agent skill (GitHub issues via gh)
- Spread
- triage-labels.md
- deep_link_test.dart
- gen-l10n configuration (non-nullable getter)
- bool?
- package:flutter_test/flutter_test.dart
- profile_files.dart
- Where a page stops being a page: the vertical threshold
- package:material_ui/material_ui.dart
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
- downloads_resume_strip_test.dart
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
- sessionProvider
- series_offline_test.dart
- package.json
- _StillPageTransitions
- gen_app_icons.sh
- dart:math
- cache_settings.dart
- downloads_service_test.dart
- How to design with Patra
- reading_session.dart
- design-sync notes
- authProvider
- series_hero.dart
- reader_settings_sheet_test.dart
- settings_storage_test.dart
- The three routes, judged
- graphify_merge_driver_test.dart
- page_loading_test.dart
- AsyncValue.isResolvedFailure
- Keychain
- _PatraAppState
- BookWords
- package:flutter_riverpod/flutter_riverpod.dart
- CustomPainter
- book_rewrite_test.dart
- What the two store listings take
- ADR-0012 — A book is set in the face the book asks for
- store_screenshots.sh
- dart:convert
- openapi_contract_test.dart
- ADR-0013 — A book's page is rendered by a web view, sanitised first
- gen_demo_library.sh
- screens.md
- build
- launch_animation.dart
- ConsumerState
- static const
- book_contents.dart
- entity_naming_test.dart
- device_hints.dart
- download_pill.dart
- The device golden
- profile_avatar.dart
- ../theme.dart
- device_golden.sh
- book_reader_chrome_test.dart
- gen_golden_book.sh
- patra_wordmark.dart
- Credential
- VoidCallback?
- @immutable
- _ThumbStripState
- swipe_turn.dart
- biometrics.dart
- reading_direction_test.dart
- patra_lockup.dart
- PatraThemeOf
- StripWidthController
- Map
- @visibleForTesting
- SignInExpired
- DownloadsService
- BookWebPage
- ProfilePreferencesStore
- _FakeNavigation
- _FakeWebPage
- _FakeWebView
- _ProbeThumb
- PatraColors
- _FakeWebEngine

## God Nodes (most connected - your core abstractions)
1. `_` - 69 edges
2. `_` - 32 edges
3. `kavitaClientProvider` - 28 edges
4. `offlineProvider` - 24 edges
5. `downloadsProvider` - 23 edges
6. `_ReaderScreenState` - 20 edges
7. `sessionProvider` - 19 edges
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

## Communities (233 total, 32 thin omitted)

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
Nodes (129): book_chrome.dart, book_contents.dart, book_layout.dart, book_web_page.dart, development/development_book_page.dart, advance, anchor, aspectRatios (+121 more)

### Community 5 - "models.dart"
Cohesion: 0.02
Nodes (93): ChapterContent get, adminRole, ageRestricted, and, apiKey, aspectRatio, aspectRatioFor, BookInfo (+85 more)

### Community 6 - "session.dart"
Cohesion: 0.04
Nodes (63): ../api/account_id.dart, ../api/client_device.dart, AuthState get, accountId, activeId, _activeKey, ageRestricted, apiKey (+55 more)

### Community 7 - "theme.dart"
Cohesion: 0.02
Nodes (111): Duration get, accent, base, bg, body, bookBar, bookBarRule, bookCanvas (+103 more)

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

### Community 12 - "State"
Cohesion: 0.12
Nodes (24): PatraLaunch, _PatraLaunchState, BookBottomBar, _BookBottomBarState, _BookView, _BookViewState, _MagnifyPage, _MagnifyPageState (+16 more)

### Community 13 - "app.dart"
Cohesion: 0.07
Nodes (26): features/downloads/downloads_screen.dart, features/home/home_screen.dart, features/launch/launch_window.dart, features/library/library_screen.dart, features/login/login_screen.dart, features/profiles/profile_picker_screen.dart, features/reader/reader_screen.dart, features/series/series_detail_screen.dart (+18 more)

### Community 14 - "measure_page_shapes.dart"
Cohesion: 0.04
Nodes (45): HttpClient, _Api, apiKey, base, buffer, chapterInfo, chapters, _client (+37 more)

### Community 15 - "page_loading.dart"
Cohesion: 0.10
Nodes (21): AlignmentGeometry, BoxFit, alignment, build, createState, dispose, explain, explainAfter (+13 more)

### Community 16 - "series_detail_screen.dart"
Cohesion: 0.03
Nodes (92): Chapter get, ../../entity_naming.dart, _act, boxInset, _Buckets, _buildList, chapter, _ChapterRow (+84 more)

### Community 17 - "_"
Cohesion: 0.06
Nodes (42): _, alreadyRunning, animation, any, asked, _askForScan, available, build (+34 more)

### Community 18 - "home_screen.dart"
Cohesion: 0.06
Nodes (36): ../catalogue/catalogue_reads.dart, continue_hero.dart, ../downloads/resume_strip.dart, Library, best, date, featuredSeries, incumbent (+28 more)

### Community 19 - "client_identity_test.dart"
Cohesion: 0.09
Nodes (21): package:patra/src/api/client_device.dart, _android, client, _clientWith, close, delete, _device, _DeviceAdapter (+13 more)

### Community 20 - "profile_preferences.dart"
Cohesion: 0.03
Nodes (61): abstract class, bookLineHeight, bookLineHeightFor, bookReadingFace, bookReadingFaceFor, bookTextSize, bookTextSizeFor, build (+53 more)

### Community 21 - "test_support.dart"
Cohesion: 0.03
Nodes (66): package:patra/src/downloads/network_kind.dart, required int chapterId,
  String, available, bytes, card, catalogueVolumesFixture, channel, chapter (+58 more)

### Community 22 - "client_identity.dart"
Cohesion: 0.05
Nodes (36): appName, appVersion, ClientIdentity, ClientPlatform, _describeDevice, deviceId, _deviceIdKey, deviceModel (+28 more)

### Community 23 - "profile_lock_ui_test.dart"
Cohesion: 0.11
Nodes (17): _Adapter, call, client, close, entered, fetch, main, _picker (+9 more)

### Community 24 - "series_list_views_test.dart"
Cohesion: 0.04
Nodes (47): Icon, MemoryKeychain? keychain,
  bool, package:patra/src/downloads/downloads_provider.dart, package:patra/src/downloads/downloads_service.dart, package:patra/src/features/series/series_selection.dart, package:patra/src/widgets/download_badge.dart, package:patra/src/widgets/page_backdrop.dart, _byte (+39 more)

### Community 25 - "profile_lock_sheet.dart"
Cohesion: 0.07
Nodes (27): askProfilePin, _backspace, _biometrics, build, child, chooseProfilePin, choosing, createState (+19 more)

### Community 26 - "downloads_service.dart"
Cohesion: 0.02
Nodes (99): ../features/reader/book_face.dart, ../features/reader/book_markup.dart, ../features/reader/book_page.dart, _adoptUncommittedPages, _ambiguousQueue, batchId, bookScrollId, bytes (+91 more)

### Community 27 - "patra_launch.dart"
Cohesion: 0.07
Nodes (29): AnimationController, build, child, colors, _controller, createState, didChangeDependencies, didUpdateWidget (+21 more)

### Community 28 - "profile_lock.dart"
Cohesion: 0.07
Nodes (26): SeriesSelectionNotifier, accepts, build, clear, _digest, _flush, forPin, fromJson (+18 more)

### Community 29 - "connection_failure_test.dart"
Cohesion: 0.11
Nodes (17): DioExceptionType?, build, report, Object?, package:flutter/widgets.dart, package:patra/src/api/connection_failure.dart, _Adapter, body (+9 more)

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

### Community 34 - "auth_test.dart"
Cohesion: 0.06
Nodes (34): DioException, DioException get, package:patra/src/keychain.dart, accountId, apiKey, call, calls, color (+26 more)

### Community 35 - "analyze job (pub get, analyze, test)"
Cohesion: 0.09
Nodes (29): Dependabot github-actions ecosystem (weekly), analyze job (pub get, analyze, test), Build the App Bundle, build-android job, build-ios job, Debug APK sideload fallback, Resolve the profile and write ExportOptions.plist, Forget the signing material (always) (+21 more)

### Community 36 - "series_sections_test.dart"
Cohesion: 0.05
Nodes (35): ColoredBox, FractionallySizedBox, int? stoppedChapter,
  bool, LinearProgressIndicator, package:patra/src/widgets/read_mark.dart, main, build, cacheDir (+27 more)

### Community 37 - "my_application.cc"
Cohesion: 0.09
Nodes (22): FlPluginRegistry, FlView, GApplication, gboolean, gchar, GObject, GtkApplication, fl_register_plugins() (+14 more)

### Community 38 - "book_chrome.dart"
Cohesion: 0.08
Nodes (25): AaButton, BookPageNumeral, BookTapZones, BookTopBar, build, chapterName, counter, createState (+17 more)

### Community 39 - "_ReaderScreenState"
Cohesion: 0.10
Nodes (34): libraryNameProvider, appFaceFilesProvider, bookDocumentRootProvider, bookFontProvider, bookFontsCacheProvider, bookWebEngineProvider, bookContentsProvider, _BookPage (+26 more)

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
Cohesion: 0.22
Nodes (9): copyright, ExternalLinks, legalese, open, privacy, source, SystemLinks, package:url_launcher/url_launcher.dart (+1 more)

### Community 44 - "reader_settings_sheet.dart"
Cohesion: 0.04
Nodes (49): direction_icon.dart, ../features/reader/book_layout.dart, ../features/reader/reading_direction.dart, ../features/reader/strip_geometry.dart, bookFamily, caption, _captionStyle, child (+41 more)

### Community 45 - "StatelessWidget"
Cohesion: 0.07
Nodes (30): _BottomChrome, _ReaderError, _SettingsCog, _SpineShadow, _TapZones, _TopChrome, _Thumb, _GridRow (+22 more)

### Community 46 - "image_cache_store.dart"
Cohesion: 0.11
Nodes (18): dart:isolate, DateTime?, _cacheKey, clear, dir, entries, _lastTrim, _measure (+10 more)

### Community 47 - "ConsumerWidget"
Cohesion: 0.06
Nodes (54): ConsumerWidget, ../../format.dart, didUpdateWidget, batchSummaryProvider, chapterDirProvider, downloadMembershipProvider, downloadRecordProvider, downloadsProvider (+46 more)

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

### Community 54 - "package:patra/src/api/kavita_client.dart"
Cohesion: 0.04
Nodes (59): CachedNetworkImage, Container, CustomPaint, LibraryType, LoginResult, LibraryTypeNaming, LibraryType? libraryType,
  Locale, package:cached_network_image/cached_network_image.dart (+51 more)

### Community 55 - "patra_logo_paths.dart"
Cohesion: 0.17
Nodes (11): dart:ui, leaf1, leaf2, markHeight, markWidth, PatraLogoPaths, splitX, wordmark (+3 more)

### Community 56 - "dart:io"
Cohesion: 0.03
Nodes (79): dart:io, package:integration_test/integration_test_driver_extended.dart, package:patra/src/catalogue/catalogue_provider.dart, package:patra/src/catalogue/catalogue_reads.dart, package:patra/src/catalogue/catalogue_store.dart, package:patra/src/features/home/continue_hero.dart, package:patra/src/widgets/offline_indicator.dart, return (+71 more)

### Community 57 - "book_reader_harness.dart"
Cohesion: 0.04
Nodes (46): Locale? locale,
  
  
  Size, String? html,
  int, adapter, addressedPicture, _answer, askedPages, bookPages, BookPost (+38 more)

### Community 58 - "catalogue_overlay_test.dart"
Cohesion: 0.09
Nodes (21): AsyncData, package:patra/src/catalogue/catalogue_overlay.dart, adapter, _AnswersThenFails, _AnswersThenHangs, calls, client, close (+13 more)

### Community 59 - "cover.dart"
Cohesion: 0.13
Nodes (14): cover_placeholder.dart, build, CoverImage, CoverTile, headers, memCacheWidth, onTap, progress (+6 more)

### Community 60 - "reading_settings.dart"
Cohesion: 0.07
Nodes (27): book,

  
  
  serif,, leftToRight,
  rightToLeft,, BookType, defaultBookLineHeight, defaultBookReadingFace, defaultBookTextSize, directionNamed, forBook (+19 more)

### Community 61 - "strip_width.dart"
Cohesion: 0.04
Nodes (50): Drag?, _anchor, build, _capture, child, _clampedBy, clampWidthFactor, controller (+42 more)

### Community 62 - "kavitaClientProvider"
Cohesion: 0.07
Nodes (40): ../auth/session.dart, catalogue, kavitaClientProvider, offlineProvider, _run, syncPendingProgress, _CopyCover, build (+32 more)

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
Cohesion: 0.05
Nodes (36): Duration, back, bar, _beat, binding, centre, cover, _deadline (+28 more)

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
Nodes (46): DownloadsNotifier, DownloadsState, package:patra/src/features/downloads/downloads_screen.dart, package:patra/src/widgets/download_pill.dart, RichText, _answer, build, chapter (+38 more)

### Community 80 - "ADR-0002 — One rule decides where reading resumes, and it is ours"
Cohesion: 0.18
Nodes (11): ADR-0002 — One rule decides where reading resumes, and it is ours, Consequence, Context, Home screen Continue hero, GET /api/Reader/continue-point (deliberately uncalled), Cost, accepted, Decision, readOverridesProvider (optimistic write) (+3 more)

### Community 81 - "cover_placeholder.dart"
Cohesion: 0.08
Nodes (25): Brightness, _apart, _bandFor, _brighter, brightness, build, choice, CoverPlaceholder (+17 more)

### Community 82 - "gen_web_mark.dart"
Cohesion: 0.03
Nodes (63): accent, add, addQuadratic, argb, baseline, _bottom, _Bounds, box (+55 more)

### Community 83 - "Compact three-blade frond variant (icons at or under 72px)"
Cohesion: 0.19
Nodes (13): Accent-coloured centre blade and stem, 72px master-selection rule for icon rasterisation, Compact three-blade frond variant (icons at or under 72px), Five-blade fan frond variant (icons above 72px), iOS App Icon 40x40@1x (40px, iPad notification/spotlight), iOS App Icon 40x40@2x (80px, iPhone/iPad spotlight), iOS App Icon 40x40@3x (120px, iPhone spotlight), iOS App Icon 50x50@1x (50px, legacy iPad spotlight) (+5 more)

### Community 84 - "typedef"
Cohesion: 0.17
Nodes (12): ../downloads/network_kind.dart, allowed, answer, build, createState, _dontAskAgain, _MobileDataDialog, _MobileDataDialogState (+4 more)

### Community 85 - "72px threshold: small icons render from the compact master"
Cohesion: 0.20
Nodes (12): Accent-purple centre blade and stem carry identity, iOS Marketing Icon 1024px (five-blade frond), App icons are opaque RGB with no alpha channel, Patra palm frond mark (five capsule blades on ink), 72px threshold: small icons render from the compact master, iOS Notification Icon 20px (compact frond), iOS Notification Icon 40px (compact frond), iOS Notification Icon 60px (compact frond) (+4 more)

### Community 86 - "test_support.dart"
Cohesion: 0.03
Nodes (66): client_identity.dart, Finder get, IconButton, kavita_client.dart, announceDevice, identity, null, renameTarget (+58 more)

### Community 87 - "A profile is exactly one Kavita account"
Cohesion: 0.22
Nodes (11): accountIdFrom(token) — the key is derivable offline, Local profiles / personas (rejected), The lock belongs on unrestricted profiles, There is no kids mode to build, A profile is exactly one Kavita account, ProgressDto has no user field, Server-side access gating (MemberDto.libraries, AgeRestrictionDto), An auth key is a whole account (+3 more)

### Community 88 - "book_reader_test.dart"
Cohesion: 0.05
Nodes (40): BoxDecoration, DecoratedBox, JavaScriptMode?, NavigationRequestCallback?, NeverScrollableScrollPhysics, package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart, PageEventCallback?, PageView (+32 more)

### Community 89 - "patra_mark.dart"
Cohesion: 0.20
Nodes (9): build, color, height, paint, PatraMark, shouldRepaint, _wordBounds, patra_logo_paths.dart (+1 more)

### Community 90 - "page_rail_test.dart"
Cohesion: 0.08
Nodes (23): , package:patra/src/features/reader/page_rail.dart, ScrollController, 8, _bottomGap, geometry, _Harness, _heightAt (+15 more)

### Community 91 - "home_hero_test.dart"
Cohesion: 0.06
Nodes (32): NavigatorState, _backdrop, _chapter, client, close, fetch, _finishedBookVolume, _heroCoverUrl (+24 more)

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

### Community 97 - "String?"
Cohesion: 0.17
Nodes (11): int?, ConnectionFailure, ConnectionFailureKind, detail, from, _fromStatus, kind, message (+3 more)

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
Nodes (24): package:patra/src/features/reader/strip_geometry.dart, 8, controller, fraction, geometry, _heightAt, images, main (+16 more)

### Community 104 - "patra_signature.dart"
Cohesion: 0.10
Nodes (19): _baseline, build, colors, _dotCentre, _dotGap, _dotRadius, dotScale, _em (+11 more)

### Community 105 - "Patra"
Cohesion: 0.29
Nodes (6): Architecture, Development, Install, Patra, Roadmap, Status

### Community 106 - "profile_picker_screen.dart"
Cohesion: 0.09
Nodes (22): ../../api/connection_failure.dart, _AddFace, _avatarSize, busy, createState, _entering, _error, _Face (+14 more)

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
Nodes (39): book_document.dart, FaceFiles, anchor, bookBridge, _bridge, build, colors, _controller (+31 more)

### Community 111 - "MainActivity"
Cohesion: 0.33
Nodes (5): MainActivity, Bundle, FlutterEngine, FlutterFragmentActivity, MethodChannel

### Community 112 - "page_shape_test.dart"
Cohesion: 0.08
Nodes (25): MangaFormat, package:patra/src/features/reader/book_face.dart, package:patra/src/features/reader/page_shape.dart, package:patra/src/settings/reading_settings.dart, main, catalogue, _chapter, container (+17 more)

### Community 113 - "eink_mode_test.dart"
Cohesion: 0.03
Nodes (75): CircularProgressIndicator, MaterialPageRoute, package:patra/l10n/localization_delegates.dart, package:patra/src/app.dart, package:patra/src/auth/session.dart, package:patra/src/branding/patra_launch.dart, package:patra/src/external_links.dart, package:patra/src/features/launch/launch_animation.dart (+67 more)

### Community 114 - "book_rewrite.dart"
Cohesion: 0.02
Nodes (89): addressDepth, _addressFunction, _asBrowserReadsIt, _asciiEntities, _atRuleEnd, _attributeValue, _block, _blocks (+81 more)

### Community 119 - "deep_link_test.dart"
Cohesion: 0.11
Nodes (18): package:patra/src/features/reader/reader_screen.dart, package:patra/src/features/series/series_detail_screen.dart, package:patra/src/routes.dart, required Directory downloadsRoot,
  bool, _app, client, close, fetch (+10 more)

### Community 126 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.04
Nodes (51): package:flutter_test/flutter_test.dart, package:patra/src/api/client_identity.dart, package:patra/src/api/models.dart, package:patra/src/features/login/login_screen.dart, package:patra/src/features/reader/book_layout.dart, package:patra/src/features/reader/spread_layout.dart, package:patra/src/features/reader/swipe_turn.dart, package:patra/src/session_scope.dart (+43 more)

### Community 128 - "Where a page stops being a page: the vertical threshold"
Cohesion: 0.17
Nodes (12): A second library, one anybody can re-run: Kavita's public demo, How to re-run it, Sources, The answer, The measurement — one real library, The question, What #57 implements, What is still thin (+4 more)

### Community 129 - "package:material_ui/material_ui.dart"
Cohesion: 0.04
Nodes (51): CachedNetworkImageProvider, FileImage, generated/app_localizations.dart, patraLocalizationsDelegates, List, MemoryImage, MemoryKeychain? keychain,
  Locale, package:flutter/rendering.dart (+43 more)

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
Cohesion: 0.06
Nodes (30): build, canPromoteToLibrary, ChapterDirection, ChapterDirectionKey, declaredDirectionsProvider, detected, detectedDirectionProvider, direction (+22 more)

### Community 134 - "HttpClientAdapter"
Cohesion: 0.06
Nodes (34): HttpClientAdapter, BookAdapter, _KavitaLikeAdapter, _BookAdapter, _BookWithFontAdapter, _PageAdapter, _Adapter, _HomeAdapter (+26 more)

### Community 135 - "Patra brand"
Cohesion: 0.20
Nodes (9): Iconography, Identity, Layout, Patra brand, Progress, downloads and state, The reader, The two colour rules, Type (+1 more)

### Community 136 - "book_golden_test.dart"
Cohesion: 0.05
Nodes (37): _ask, back, bar, _beat, client, _composed, _control, cover (+29 more)

### Community 137 - "eink_mode.dart"
Cohesion: 0.18
Nodes (11): bool get, build, choose, _chosen, EinkMode, EinkModeStore, einkModeStoreProvider, isOn (+3 more)

### Community 138 - "The Kavita API client"
Cohesion: 0.50
Nodes (3): Kavita API client — deliberately hand-written, Reaching the server: cleartext, and saying what went wrong, The Kavita API client

### Community 139 - "../api/models.dart"
Cohesion: 0.06
Nodes (30): ../api/models.dart, chaptersTitle, chapterTitle, numberedChapterLabel, specialsTitle, storylineTitle, terseTitle, volumeLabel (+22 more)

### Community 141 - "book-hyphenation.md"
Cohesion: 0.29
Nodes (3): A book, Reader, The reader

### Community 143 - "catalogue_reads.dart"
Cohesion: 0.10
Nodes (19): catalogue_overlay.dart, catalogue_read.dart, SeriesMetadata, _storeOrNull, catalogueStoreProvider, HeldChapter, heldLibraryTypeProvider, libraries (+11 more)

### Community 146 - "login_screen.dart"
Cohesion: 0.08
Nodes (25): FormState, _askForServer, _buildForm, _busy, child, createState, didChangeDependencies, dispose (+17 more)

### Community 147 - "downloads_resume_strip_test.dart"
Cohesion: 0.12
Nodes (15): package:patra/src/features/downloads/resume_strip.dart, _chapter, client, close, container, fetch, _interruptedRoom, main (+7 more)

### Community 151 - "The profile picker (/profiles)"
Cohesion: 0.17
Nodes (13): Android adaptive icon (drawable/patra_mark.xml), FrondGeometry.boundsOf, LaunchStage / launch_composition.dart, The OS launch screen is the ink and nothing else, LaunchAnimation, LaunchSlot registry (LaunchLogoSlot, LaunchWordmarkSlot), The outro adapts to the screen it lands on, not to a flag, Blades are turned like pages, not grown in place (+5 more)

### Community 152 - "book_document.dart"
Cohesion: 0.08
Nodes (23): book_markup.dart, book_rewrite.dart, Directory, _appFaceAssets, appFaceFiles, assets, BookPageFiles, create (+15 more)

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
Cohesion: 0.12
Nodes (16): catalogue_store.dart, Future, CataloguePrefetch, cataloguePrefetchProvider, catalogueRootProvider, _done, _fill, _fillSavedSeries (+8 more)

### Community 158 - "Patra components"
Cohesion: 0.22
Nodes (8): BatchCard, Button, ChapterRow, DownloadPill, Patra components, SectionLabel, SeriesHero, SettingSwitch

### Community 159 - "reading_session_test.dart"
Cohesion: 0.07
Nodes (26): ChapterInfo, package:patra/src/features/reader/book_page.dart, package:patra/src/features/reader/reading_session.dart, SavedChapter? copy,
  bool, main, _answered, _chapterContainer, _chapterId (+18 more)

### Community 160 - "ADR-0010 — A book's page is drawn by the app, not handed to a web view"
Cohesion: 0.33
Nodes (6): ADR-0010 — A book's page is drawn by the app, not handed to a web view, Consequence, Context, Cost, accepted, Decision, Why

### Community 161 - "sessionProvider"
Cohesion: 0.19
Nodes (16): sessionProvider, _resumePaused, _ProfileFace, localeSettingsProvider, BookLineHeightNotifier, BookReadingFaceNotifier, BookTextSizeNotifier, clear (+8 more)

### Community 162 - "series_offline_test.dart"
Cohesion: 0.11
Nodes (18): FilledButton, InkWell, _chapter, _fillAll, main, _metadata, _profileId, pumpAndSettle (+10 more)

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
Nodes (27): _book, _bookId, _bookPageHtml, _bookWithFontPageHtml, _chapter, client, close, _cover (+19 more)

### Community 169 - "How to design with Patra"
Cohesion: 0.33
Nodes (5): Example: a chapter row, How to design with Patra, Setup, Styling idiom: CSS custom properties and a few classes, Where the truth lives

### Community 170 - "reading_session.dart"
Cohesion: 0.08
Nodes (26): book_page.dart, anchorFor, _anchors, arrived, build, _chapter, _chapterId, ChapterSource (+18 more)

### Community 172 - "authProvider"
Cohesion: 0.16
Nodes (14): authProvider, profileCatalogueProvider, profileDownloadsProvider, LibraryScanNotifier, scan, build, initState, build (+6 more)

### Community 173 - "series_hero.dart"
Cohesion: 0.08
Nodes (25): cover.dart, ../downloads/downloads_provider.dart, build, clear, defaultSeriesView, replace, SelectionSummary, start (+17 more)

### Community 174 - "reader_settings_sheet_test.dart"
Cohesion: 0.14
Nodes (13): ChapterDirection? direction,
  String, Opacity, Semantics, _builtIn, libraryName, main, _openBookSheet, _openSheet (+5 more)

### Community 175 - "settings_storage_test.dart"
Cohesion: 0.07
Nodes (29): AnimatedContainer, ImageCacheStore, package:patra/src/downloads/image_cache_store.dart, _Cache, dir, main, store, write (+21 more)

### Community 176 - "The three routes, judged"
Cohesion: 0.50
Nodes (4): `custom_text_engine` 0.1.5 — not a candidate, `hyphen` 0.4.0 — good code, no patterns, Liang here — the recommendation, The three routes, judged

### Community 177 - "graphify_merge_driver_test.dart"
Cohesion: 0.11
Nodes (17): _command, _config, driver, false, _git, graph, inRepo, installed (+9 more)

### Community 178 - "page_loading_test.dart"
Cohesion: 0.19
Nodes (12): Image, ImageInfo, ImageProvider, package:patra/src/features/reader/page_loading.dart, _Arrives, _drawn, loadImage, main (+4 more)

### Community 179 - "AsyncValue.isResolvedFailure"
Cohesion: 0.21
Nodes (12): AuthState.atLaunch, DashedBorderPainter (the mark for a place to fill), An empty library is a state, not a blank screen, isLaunchProvider, AsyncValue.isResolvedFailure, kavitaClientProvider, _OfflineHome (an empty state, not the banner returning), OfflineIndicator (a status in the app bar, not a banner) (+4 more)

### Community 180 - "Keychain"
Cohesion: 0.18
Nodes (11): delete, Keychain, read, readAll, SecureKeychain, _storage, write, package:flutter_secure_storage/flutter_secure_storage.dart (+3 more)

### Community 181 - "_PatraAppState"
Cohesion: 0.17
Nodes (14): build, initState, _PatraAppState, _routerProvider, externalLinksProvider, launchWindowProvider, _leave, _pickLanguage (+6 more)

### Community 182 - "BookWords"
Cohesion: 0.50
Nodes (5): BookBlock, BookPicture, BookWords, endBlock, parseBookPage

### Community 183 - "package:flutter_riverpod/flutter_riverpod.dart"
Cohesion: 0.14
Nodes (12): _fromPlatform, OnMobileData, _key, _keychain, languageEndonym, load, LocaleSettingsStore, null (+4 more)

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

### Community 189 - "dart:convert"
Cohesion: 0.05
Nodes (35): dart:convert, accountIdFrom, _padded, segments, package:patra/src/api/account_id.dart, package:patra/src/branding/patra_font_licenses.dart, package:patra/src/features/settings/settings_screen.dart, _Adapter (+27 more)

### Community 190 - "openapi_contract_test.dart"
Cohesion: 0.25
Nodes (7): File, main, resolve, schema, schemas, spec, specName

### Community 191 - "ADR-0013 — A book's page is rendered by a web view, sanitised first"
Cohesion: 0.33
Nodes (6): ADR-0013 — A book's page is rendered by a web view, sanitised first, Consequence, Context, Cost, accepted, Decision, Why

### Community 194 - "build"
Cohesion: 0.17
Nodes (16): didChangeAppLifecycleState, serverReachableProvider, serverVersionProvider, imageCacheSizeProvider, imageCacheStoreProvider, onMobileDataProvider, _ActiveProfileCard, _ActiveProfileCardState (+8 more)

### Community 195 - "launch_animation.dart"
Cohesion: 0.31
Nodes (8): ../../branding/patra_launch.dart, build, child, createState, isLaunchProvider, LaunchAnimation, _LaunchAnimationState, play

### Community 196 - "ConsumerState"
Cohesion: 0.19
Nodes (13): ConsumerState, ConsumerStatefulWidget, PatraApp, _PatraShell, _PatraShellState, LoginScreen, _LoginScreenState, ProfilePickerScreen (+5 more)

### Community 198 - "static const"
Cohesion: 0.17
Nodes (11): _families, _registered, registerPatraFontLicenses, _channel, channelName, follow, LaunchWindow, package:flutter/foundation.dart (+3 more)

### Community 200 - "book_contents.dart"
Cohesion: 0.18
Nodes (10): BookContentsEntry, build, _contentsIndent, _ContentsList, depth, entries, entry, _EntryRow (+2 more)

### Community 201 - "entity_naming_test.dart"
Cohesion: 0.25
Nodes (7): package:patra/l10n/generated/app_localizations_en.dart, package:patra/l10n/generated/app_localizations_fr.dart, package:patra/src/entity_naming.dart, chapter, en, fr, main

### Community 202 - "device_hints.dart"
Cohesion: 0.15
Nodes (15): AsyncNotifier, ../keychain.dart, keychainProvider, build, DeviceHint, dismiss, _key, _keychain (+7 more)

### Community 203 - "download_pill.dart"
Cohesion: 0.05
Nodes (45): Color?, download_stop.dart, ../downloads/downloads_service.dart, IconData, SavedChapter, color, paint, radius (+37 more)

### Community 204 - "The device golden"
Cohesion: 0.33
Nodes (5): Changing the book, or recording again, How a run works, The device golden, What is here, Why it exists

### Community 205 - "profile_avatar.dart"
Cohesion: 0.14
Nodes (13): ../api/kavita_client.dart, Profile, Session, build, dimmed, hex, _Initial, on (+5 more)

### Community 206 - "../theme.dart"
Cohesion: 0.08
Nodes (24): ../branding/patra_lockup.dart, ../../../l10n/generated/app_localizations.dart, child, DownloadsResumeStrip, formatBytes, gb, mb, sizeBytes (+16 more)

### Community 207 - "device_golden.sh"
Cohesion: 0.53
Nodes (4): compare_pair(), describe_device(), device_golden.sh script, usage()

### Community 208 - "book_reader_chrome_test.dart"
Cohesion: 0.29
Nodes (6): book_reader_harness.dart, package:patra/src/features/reader/book_chrome.dart, package:patra/src/widgets/reader_settings_sheet.dart, main, _tabletLandscape, _tabletPortrait

### Community 210 - "patra_wordmark.dart"
Cohesion: 0.29
Nodes (6): ../branding/patra_signature.dart, build, dotScale, markEm, PatraWordmark, size

### Community 211 - "Credential"
Cohesion: 0.67
Nodes (3): AuthKeyCredential, Credential, PasswordCredential

### Community 212 - "VoidCallback?"
Cohesion: 0.20
Nodes (9): EdgeInsetsGeometry, build, child, ChromePill, onTap, padding, tooltip, width (+1 more)

### Community 213 - "@immutable"
Cohesion: 0.33
Nodes (6): @immutable, BookFace, BookAnchor, MagnifyGesture, MagnifyTransform, PatraText

### Community 214 - "_ThumbStripState"
Cohesion: 0.67
Nodes (3): ThumbStrip, _ThumbStripState, TickerProviderStateMixin

### Community 215 - "swipe_turn.dart"
Cohesion: 0.20
Nodes (9): build, child, createState, _distance, null, onSwipe, SwipeSide, package:flutter/gestures.dart (+1 more)

### Community 216 - "biometrics.dart"
Cohesion: 0.24
Nodes (9): available, Biometrics, biometricsProvider, DeviceBiometrics, NoBiometrics, prompt, _offerBiometrics, package:local_auth/local_auth.dart (+1 more)

### Community 217 - "reading_direction_test.dart"
Cohesion: 0.20
Nodes (9): package:patra/src/features/reader/reading_direction.dart, package:patra/src/settings/profile_preferences.dart, Profile? active,
  Map, container, detected, _lea, main, _romain (+1 more)

### Community 218 - "patra_lockup.dart"
Cohesion: 0.29
Nodes (6): build, gapEm, PatraLockup, size, patra_mark.dart, ../widgets/patra_wordmark.dart

### Community 221 - "Map"
Cohesion: 0.19
Nodes (15): AppLifecycleState, OfflineNotifier, BookFontsCache, PageShapesNotifier, DeclaredDirectionsNotifier, ReadOverridesNotifier, AppLifecycleNotifier, ProfileLocksNotifier (+7 more)

### Community 222 - "@visibleForTesting"
Cohesion: 0.50
Nodes (4): @visibleForTesting, removalsSettled, bookAnchorHeard, bookBridgeScript

## Ambiguous Edges - Review These
- `Dependabot github-actions ecosystem (weekly)` → `Upload to the internal test track`  [AMBIGUOUS]
  .github/dependabot.yml · relation: conceptually_related_to

## Knowledge Gaps
- **4365 isolated node(s):** `name`, `version`, `private`, `description`, `main` (+4360 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 4694 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **32 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **What is the exact relationship between `Dependabot github-actions ecosystem (weekly)` and `Upload to the internal test track`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._
- **Why does `Profile lock (lib/src/lock/profile_lock.dart)` connect `Profile lock (lib/src/lock/profile_lock.dart)` to `ProfilePreferencesStore (profile_preferences.dart)`, `patraAccent = progress/identity, patraOffline = downloads/offline`, `AsyncValue.isResolvedFailure`, `The profile picker (/profiles)`, `profile_lock_sheet.dart`?**
  _High betweenness centrality (0.055) - this node is a cross-community bridge._
- **Why does `_` connect `_` to `String?`, `package:material_ui/material_ui.dart`, `static const`, `profile_picker_screen.dart`, `../api/models.dart`, `authProvider`, `../theme.dart`, `ConsumerWidget`, `page_loading.dart`, `home_screen.dart`, `VoidCallback?`, `package:flutter_riverpod/flutter_riverpod.dart`, `kavitaClientProvider`, `swipe_turn.dart`, `library_scan_test.dart`?**
  _High betweenness centrality (0.027) - this node is a cross-community bridge._
- **Why does `The profile picker (/profiles)` connect `The profile picker (/profiles)` to `Profile lock (lib/src/lock/profile_lock.dart)`, `AsyncValue.isResolvedFailure`, `ProfilePreferencesStore (profile_preferences.dart)`, `patraAccent = progress/identity, patraOffline = downloads/offline`?**
  _High betweenness centrality (0.021) - this node is a cross-community bridge._
- **What connects `name`, `version`, `private` to the rest of the system?**
  _4365 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `app_localizations.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.008368200836820083 - nodes in this community are weakly interconnected._
- **Should `app_localizations_fr.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.00881057268722467 - nodes in this community are weakly interconnected._