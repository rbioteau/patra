// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTagline => 'Leaf by leaf. A reader for your Kavita library.';

  @override
  String get loginFooter => 'Sign-in kept in secure storage';

  @override
  String get serverAddress => 'Server address';

  @override
  String get serverAddressHint => 'https://kavita.example.com';

  @override
  String get serverAddressRequired => 'Server address is required';

  @override
  String get serverAddressInvalid =>
      'Enter a full address, starting with http:// or https://';

  @override
  String get username => 'Username';

  @override
  String get usernameRequired => 'Username is required';

  @override
  String get password => 'Password';

  @override
  String get passwordShow => 'Show password';

  @override
  String get passwordHide => 'Hide password';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get signIn => 'Sign in';

  @override
  String unexpectedError(String error) {
    return 'Something went wrong: $error';
  }

  @override
  String connectionUnreachable(String host) {
    return 'Could not reach $host. Check the address, and that this device is on the same network as the server.';
  }

  @override
  String connectionBlockedByBrowser(String host) {
    return 'The browser blocked Patra\'s request to $host. Either nothing is answering there, or the server does not allow requests from this page — Kavita has to be configured to, usually in the reverse proxy in front of it.';
  }

  @override
  String connectionTimedOut(String host) {
    return '$host did not answer in time.';
  }

  @override
  String connectionBadCertificate(String host) {
    return '$host presented a certificate this device does not trust. A self-signed certificate has to be installed on the device first.';
  }

  @override
  String get connectionBadCredentials =>
      'The server rejected this username or password.';

  @override
  String connectionForbidden(String host) {
    return '$host refused: this account is not allowed to do that.';
  }

  @override
  String connectionSignInExpired(String name, String host) {
    return 'The saved sign-in for $name on $host was refused. Your password is needed again.';
  }

  @override
  String connectionNotKavita(String host) {
    return '$host answered, but there is no Kavita server behind that address.';
  }

  @override
  String connectionServerError(String host, int status) {
    return '$host answered with an error ($status).';
  }

  @override
  String get addProfile => 'Add a profile';

  @override
  String get whoIsReading => 'Who is reading?';

  @override
  String get useAnotherServer => 'Use another server';

  @override
  String get backToProfiles => 'Back to your profiles';

  @override
  String get forgetProfile => 'Forget';

  @override
  String get forgetThisProfile => 'Forget this profile';

  @override
  String forgetProfileConfirm(String name, String host) {
    return 'Forget $name on $host?';
  }

  @override
  String forgetProfileDownloads(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saved chapters ($size) will be deleted too.',
      one: '1 saved chapter ($size) will be deleted too.',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get navHome => 'Home';

  @override
  String get navLibrary => 'Library';

  @override
  String get navDownloads => 'Downloads';

  @override
  String get navSettings => 'Settings';

  @override
  String get onDeckSection => 'On deck';

  @override
  String get librariesTitle => 'Libraries';

  @override
  String get homeEmpty =>
      'Nothing to read yet. Your libraries will show up here once the server has scanned them.';

  @override
  String get libraryEmpty => 'This library is empty';

  @override
  String libraryEmptyBody(String library) {
    return 'Patra shows what your server has scanned. Add files to $library on the server, then scan it from Kavita.';
  }

  @override
  String libraryEmptyBodyAdmin(String library) {
    return 'Patra shows what your server has scanned. Add files to $library on the server, then ask for a scan.';
  }

  @override
  String get libraryActions => 'Library actions';

  @override
  String get askServerToScan => 'Ask server to scan';

  @override
  String get scanNeedsServer => 'Needs the server — offline';

  @override
  String get scanning => 'Scanning…';

  @override
  String get scanRequested =>
      'Scan requested. Kavita may take a while — pull down to refresh.';

  @override
  String get retry => 'Retry';

  @override
  String get volumesTitle => 'Volumes';

  @override
  String volumeLabel(String name) {
    return 'Volume $name';
  }

  @override
  String get chaptersTitle => 'Chapters';

  @override
  String get specialsTitle => 'Specials';

  @override
  String chapterLabel(String range) {
    return 'Chapter $range';
  }

  @override
  String get issuesTitle => 'Issues';

  @override
  String issueLabel(String range) {
    return 'Issue #$range';
  }

  @override
  String get booksTitle => 'Books';

  @override
  String bookLabel(String name) {
    return 'Book $name';
  }

  @override
  String get storylineTitle => 'Storyline';

  @override
  String get pdfPreparing => 'Preparing the PDF';

  @override
  String get pdfPreparingBody =>
      'The server is turning this PDF into pages. Only the first open waits.';

  @override
  String get bookPageUnavailable => 'This page could not be loaded.';

  @override
  String get bookContents => 'Contents';

  @override
  String seriesChapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapters',
      one: '1 chapter',
      zero: 'No chapters',
    );
    return '$_temp0';
  }

  @override
  String seriesVolumeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volumes',
      one: '1 volume',
    );
    return '$_temp0';
  }

  @override
  String get seriesContinuePlain => 'Continue';

  @override
  String get seriesStartReading => 'Start reading';

  @override
  String get seriesReadAgain => 'Read again';

  @override
  String readPageCount(int count) {
    return 'Read · $count pages';
  }

  @override
  String pageCount(int count) {
    return '$count pages';
  }

  @override
  String pageProgress(int current, int total) {
    return 'Page $current / $total';
  }

  @override
  String pageCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String pageSpreadCounter(int first, int last, int total) {
    return '$first–$last / $total';
  }

  @override
  String get readerSettings => 'Reader settings';

  @override
  String get dragToMagnify => 'Drag to magnify';

  @override
  String get dragToMagnifyInVertical =>
      'Not while reading vertically — there the drag scrolls the chapter.';

  @override
  String get dragToMagnifyExplained =>
      'One finger magnifies the page around the point you press, and how far you drag decides how much. Pages turn by tapping the sides.';

  @override
  String get pageWidth => 'Page width';

  @override
  String get pageWidthExplained =>
      'How wide pages are drawn while reading vertically. 100% is the whole screen.';

  @override
  String get pageWidthInPaged =>
      'Not while paging — there a page is fitted to the screen.';

  @override
  String get bookTextSize => 'Text size';

  @override
  String get bookTextSizeExplained =>
      'How large the words of a book are. Every book is set at this size.';

  @override
  String textSizePoints(int size) {
    return '$size pt';
  }

  @override
  String get bookLineSpacing => 'Line spacing';

  @override
  String get bookLineSpacingExplained =>
      'The room between a book\'s lines, as a share of the size of the words.';

  @override
  String get bookReadingFace => 'Reading face';

  @override
  String get bookReadingFaceExplained =>
      'The book\'s own face where it has one, the app\'s sans where it does not.';

  @override
  String get readingFaceBook => 'The book\'s own';

  @override
  String get readingFaceSerif => 'Serif';

  @override
  String get readingFaceSans => 'Sans serif';

  @override
  String percent(int value) {
    return '$value%';
  }

  @override
  String get readingDirection => 'Reading direction';

  @override
  String get readingDirectionLtr => 'Left to right';

  @override
  String get readingDirectionRtl => 'Right to left';

  @override
  String get readingDirectionVerticalScroll => 'Vertical';

  @override
  String directionSourceSeries(String direction) {
    return '$direction — chosen for this series';
  }

  @override
  String directionSourceDetected(String direction) {
    return '$direction — detected from the work';
  }

  @override
  String directionSourceBook(String direction) {
    return '$direction — as the book declares';
  }

  @override
  String directionSourceBuiltIn(String direction) {
    return '$direction — the default';
  }

  @override
  String directionSourceLibrary(String direction, String library) {
    return '$direction — the default for $library';
  }

  @override
  String promoteLibraryDirection(String library) {
    return 'Make this the default for $library';
  }

  @override
  String get followDefaultDirection => 'Follow the default';

  @override
  String followDefaultDirectionForLibrary(String library) {
    return 'Follow the default for $library';
  }

  @override
  String get thisLibrary => 'this library';

  @override
  String get savePill => 'Save';

  @override
  String get savedPill => 'Saved';

  @override
  String get downloadsTitle => 'Downloads';

  @override
  String get emptyDownloads =>
      'No saved chapters yet. Save a chapter from a series to read it without the server.';

  @override
  String storageUsed(String size) {
    return '$size on this device';
  }

  @override
  String get markRead => 'Mark read';

  @override
  String get markUnread => 'Mark unread';

  @override
  String get removeDownload => 'Remove';

  @override
  String removeDownloadConfirm(String title) {
    return 'Remove the saved copy of $title?';
  }

  @override
  String copyOutOfDate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return 'Out of date — the server now counts $_temp0';
  }

  @override
  String get refreshCopy => 'Refresh';

  @override
  String get refreshingCopy => 'Refreshing…';

  @override
  String get downloadsQueueSection => 'Downloading';

  @override
  String get downloadsPendingSection => 'Needs attention';

  @override
  String get downloadsSavedSection => 'Saved';

  @override
  String get downloadsPausedSection => 'Paused';

  @override
  String downloadsBatchSummary(int done, int total, int percent) {
    return '$done of $total · $percent%';
  }

  @override
  String get downloadsWaiting => 'Waiting';

  @override
  String get downloadsPreparing => 'Preparing';

  @override
  String get downloadsInProgress => 'Downloading';

  @override
  String get downloadsStoppedShort => 'Stopped';

  @override
  String get downloadsFailed => 'Could not finish';

  @override
  String get downloadsFailedTooSlow => 'The server took too long to answer';

  @override
  String get downloadsFailedNotProvided => 'The server could not provide it';

  @override
  String get downloadsFailedNoRoom => 'Not enough space left on the device';

  @override
  String get downloadsPaused => 'Paused';

  @override
  String get resumeDownload => 'Resume';

  @override
  String resumeDownloadsBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads stopped when the app closed.',
      one: 'One download stopped when the app closed.',
    );
    return '$_temp0';
  }

  @override
  String get resumeDownloadsLater => 'Not now';

  @override
  String pauseDownload(String title) {
    return 'Pause $title';
  }

  @override
  String get serverUnreachable => 'Server unreachable';

  @override
  String get offlineBanner =>
      'Server unreachable — offline mode. Saved chapters remain readable.';

  @override
  String get homeOfflineWithSaved =>
      'The server is out of reach. What you saved is still here.';

  @override
  String get homeOfflineNothingSaved =>
      'The server is out of reach, and nothing is saved on this device yet.';

  @override
  String get seeDownloads => 'See your downloads';

  @override
  String get storageSectionLabel => 'Storage';

  @override
  String get imageCacheLabel => 'Image cache';

  @override
  String get imageCacheCaption =>
      'Covers and pages read online. Clearing it never touches saved chapters.';

  @override
  String get clearCache => 'Clear cache';

  @override
  String get imageCacheLimit => 'Cache limit';

  @override
  String get imageCacheLimitCaption =>
      'Once full, the oldest images are removed first.';

  @override
  String downloadedChapters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saved chapters',
      one: '1 saved chapter',
      zero: 'No saved chapter',
    );
    return '$_temp0';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get profilesSectionLabel => 'Profiles';

  @override
  String get otherProfilesSectionLabel => 'Other profiles on this device';

  @override
  String get switchProfile => 'Switch profile';

  @override
  String get profileLock => 'Lock this profile';

  @override
  String get profileLockExplained =>
      'Keeps the other people on this device out. Not protection against theft: what is stored here can still be read off it.';

  @override
  String get profileLockSuggested =>
      'Worth doing on a shared device: nothing on the server holds this profile back from anything.';

  @override
  String get profileLockChange => 'Change the PIN';

  @override
  String get profileLockChoose => 'Choose a PIN';

  @override
  String get profileLockRepeat => 'Enter it again';

  @override
  String get profileLockMismatch => 'Those two PINs are different.';

  @override
  String profileLockEnterFor(String name) {
    return 'Enter the PIN for $name';
  }

  @override
  String get profileLockWrong => 'Wrong PIN.';

  @override
  String get profileLockUseBiometrics => 'Unlock without the PIN';

  @override
  String profileLockBiometricReason(String name) {
    return 'Unlock $name\'s profile';
  }

  @override
  String get profileLockBackspace => 'Delete';

  @override
  String get profileLockedBadge => 'Locked';

  @override
  String get serverOnline => 'Connected';

  @override
  String get serverOffline => 'Offline';

  @override
  String serverVersion(String version) {
    return 'Kavita $version';
  }

  @override
  String get serverChecking => 'Checking…';

  @override
  String get generalSectionLabel => 'General';

  @override
  String get appLanguage => 'Language';

  @override
  String get appLanguageSystem => 'System';

  @override
  String get aboutSectionLabel => 'About';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get licensesTitle => 'Licenses';

  @override
  String get sourceCode => 'Source code';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String linkCouldNotOpen(String url) {
    return 'Could not open a browser. The address is $url';
  }

  @override
  String sizeBytes(int count) {
    return '$count B';
  }

  @override
  String sizeMegabytes(String count) {
    return '$count MB';
  }

  @override
  String sizeGigabytes(String count) {
    return '$count GB';
  }

  @override
  String get inThisSeries => 'In this series';

  @override
  String get sortSheetTitle => 'Sort';

  @override
  String sortTooltip(String order) {
    return 'Sort: $order';
  }

  @override
  String get sortReadingPosition => 'Reading position';

  @override
  String get sortReadingPositionHint =>
      'Where you are first, then what comes next';

  @override
  String get sortNewest => 'Newest';

  @override
  String get sortNewestHint => 'Latest first';

  @override
  String get sortOldest => 'Oldest';

  @override
  String get sortOldestHint => 'From the beginning';

  @override
  String get groupReadingNow => 'Reading now';

  @override
  String get groupUpNext => 'Up next';

  @override
  String get groupStartHere => 'Start here';

  @override
  String groupAlreadyRead(int count) {
    return 'Already read · $count';
  }

  @override
  String get showReadChapters => 'Show';

  @override
  String get hideReadChapters => 'Hide';

  @override
  String get mobileDataTitle => 'You\'re on mobile data';

  @override
  String get mobileDataBody =>
      'This download will use your data plan. Download anyway?';

  @override
  String get mobileDataDontAsk => 'Don\'t ask again';

  @override
  String get mobileDataDownload => 'Download';

  @override
  String get mobileDataSetting => 'Download on mobile data';

  @override
  String get mobileDataSettingCaption =>
      'Without asking first. When off, the app asks before each download away from Wi-Fi.';

  @override
  String get einkSetting => 'E-ink screen';

  @override
  String get einkSettingCaption =>
      'Nothing moves, so the screen refreshes only when something changes. For this device, whoever is reading.';

  @override
  String selectionCount(int count) {
    return '$count selected';
  }

  @override
  String get selectAllUnread => 'All unread';

  @override
  String get selectionEmpty => 'Tap to add more';

  @override
  String selectionToFetch(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count to download',
      one: '1 to download',
    );
    return '$_temp0';
  }

  @override
  String get selectionAllSaved => 'All on this device';

  @override
  String get selectionOnItsWay => 'Already downloading';

  @override
  String get selectionOffline => 'Offline — reconnect to save these';

  @override
  String removeSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remove $count saved copies?',
      one: 'Remove 1 saved copy?',
    );
    return '$_temp0';
  }

  @override
  String get selectionHint =>
      'Long-press to select several to save. Swipe left for just one.';

  @override
  String get seriesViewList => 'List';

  @override
  String get seriesViewGrid => 'Grid';

  @override
  String get pauseAction => 'Pause';

  @override
  String storageOnDevice(String size) {
    return '$size on this device';
  }

  @override
  String storageSavedLegend(String size) {
    return 'Saved chapters · $size';
  }

  @override
  String storageCacheLegend(String size) {
    return 'Image cache · $size';
  }

  @override
  String get imageCacheCleared => 'Image cache cleared';

  @override
  String get textSmaller => 'Smaller';

  @override
  String get textLarger => 'Larger';

  @override
  String get spacingTight => 'Tight';

  @override
  String get spacingNormal => 'Normal';

  @override
  String get spacingLoose => 'Loose';

  @override
  String get readingFaceBookShort => 'Book';

  @override
  String get readingFaceSansShort => 'Sans';

  @override
  String get loading => 'Loading';
}
