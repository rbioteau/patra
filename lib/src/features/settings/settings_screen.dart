import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../api/client_identity.dart';
import '../../auth/session.dart';
import '../../branding/patra_lockup.dart';
import '../../catalogue/catalogue_provider.dart';
import '../../downloads/downloads_provider.dart';
import '../../downloads/image_cache_store.dart';
import '../../external_links.dart';
import '../../format.dart';
import '../../lifecycle.dart';
import '../../lock/profile_lock.dart';
import '../../settings/cache_settings.dart';
import '../../settings/eink_mode.dart';
import '../../settings/locale_settings.dart';
import '../../settings/profile_preferences.dart';
import '../../theme.dart';
import '../../widgets/profile_avatar.dart';
import '../../widgets/profile_lock_sheet.dart';
import '../downloads/resume_strip.dart';
import '../../settings/mobile_data.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(sessionProvider);
    final locale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: SafeArea(
        top: false,
        // The strip a cold start draws, above this screen's own body.
        child: DownloadsResumeStrip(
          child: ListView(
            padding: const EdgeInsets.only(bottom: sectionGap),
            children: [
              // One heading for one subject: who is reading, on what server,
              // and who else this device knows. It said "Server" while the
              // card below described a server and borrowed a verb about a
              // profile, which is where its label ran off the row.
              _Section(label: l10n.profilesSectionLabel),
              if (session != null) ...[
                _ActiveProfileCard(
                  profile: session,
                  onTap: () => ref.read(authProvider.notifier).switchProfile(),
                ),
                _ProfileLockRow(profile: session),
                // Under the card it acts on, not after the licences where it
                // used to sit — and **above** the other profiles rather than
                // below them, because a destructive button drawn under a
                // list of faces reads as acting on the last one. It kept its
                // shape, a bordered button and not one of the icons those
                // rows carry, because forgetting the profile being read as
                // ends the session, which the other verb does not.
                const SizedBox(height: 12),
                _ForgetProfile(profile: session),
              ],
              const _OtherProfiles(),

              // Right under the profiles: what the device holds is the one
              // thing here a reader comes back to, and every value in it is
              // local, so it reads the same offline.
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  gutter,
                  sectionGap,
                  gutter,
                  12,
                ),
                child: SectionLabel(l10n.storageSectionLabel),
              ),
              const _StorageRows(),

              // There is no reading section here any more (#58): everything the
              // reader's preferences can be is set from the reader's own sheet,
              // which is where somebody notices they want them. What this held
              // was a default for every series at once, which is precisely the
              // wrong shape for a direction (ADR-0007).
              _Section(label: l10n.generalSectionLabel),
              _SettingRow(
                icon: Icon(
                  Icons.language,
                  size: 18,
                  color: context.colors.accent,
                ),
                title: l10n.appLanguage,
                value: locale == null
                    ? l10n.appLanguageSystem
                    : languageEndonym(locale),
                onTap: () => _pickLanguage(context, ref, locale),
              ),
              // The device's, beside the language because both decide what the
              // whole app looks like — and unlike it, written once: the panel
              // is the same whoever is reading (ADR-0014).
              _SwitchRow(
                icon: Icon(
                  Icons.chrome_reader_mode_outlined,
                  size: 18,
                  color: context.colors.textMuted,
                ),
                title: l10n.einkSetting,
                subtitle: l10n.einkSettingCaption,
                value: ref.watch(einkModeProvider),
                onChanged: (on) => ref.read(einkModeProvider.notifier).set(on),
              ),

              _Section(label: l10n.aboutSectionLabel),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: gutter,
                  vertical: 6,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const PatraLockup(size: 18),
                        const SizedBox(width: 10),
                        // The tagline is a sentence: it wraps here rather than
                        // running off the row.
                        Expanded(
                          child: Text(
                            l10n.appTagline,
                            style: context.styles.metadata(),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const _AppVersion(),
                  ],
                ),
              ),

              // What the app is built from, reachable. The bundled faces
              // register their OFL notices into Flutter's `LicenseRegistry` and
              // every package's own licence arrives in the `NOTICES` asset the
              // build writes, and neither is worth much if a reader cannot open
              // it: this row is the attribution MIT and BSD ask for, and the
              // OFL with it.
              _SettingRow(
                // Neither progress nor a download, so no colour — the palette's
                // two hard rules say which of the two a row is, and this is
                // neither. The same reason the cached-images row has none.
                icon: const Icon(Icons.description_outlined, size: 18),
                title: l10n.licensesTitle,
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: ClientIdentity.appName,
                  applicationVersion: ref
                      .watch(clientIdentityProvider)
                      .appVersion,
                  // The field Flutter leaves empty. Nothing in the repository
                  // named a copyright holder at all, which for an Apache 2.0
                  // project is a notice there is none of to keep (§4(c)).
                  applicationLegalese: ExternalLinks.legalese,
                  // On the root navigator, as `/series` and `/reader` are
                  // declared outside the shell: this is a page of its own
                  // rather than a tab's child, and a bar of tabs under a
                  // document that scrolls for pages says otherwise.
                  useRootNavigator: true,
                ),
              ),

              // Two rows that leave. `open_in_new` rather than the chevron
              // every other row ends with: a chevron means the next thing
              // opens here, and these hand the reader to a browser. Nothing
              // about them is conditioned on `offlineProvider` — that says
              // the *Kavita server* is out of reach, which for a
              // self-hoster is the ordinary case on a train while
              // github.io answers perfectly well, and the policy is the
              // last thing to make unreachable.
              _SettingRow(
                icon: const Icon(Icons.code, size: 18),
                title: l10n.sourceCode,
                external: true,
                onTap: () => _leave(context, ref, ExternalLinks.source),
              ),
              _SettingRow(
                icon: const Icon(Icons.shield_outlined, size: 18),
                title: l10n.privacyPolicy,
                external: true,
                onTap: () => _leave(context, ref, ExternalLinks.privacy),
              ),

              // Whose work this is, at the foot of the screen. The terms it
              // is published under are named on the licence page instead,
              // where that answers the question; here it would be jargon
              // under a signature.
              //
              // Centred, unlike every row above it: those are things to
              // press and line up on the gutter with each other, and this
              // is a signature under the lot. The same shape the sign-in
              // screen's own footer has, which is the app's other note
              // about itself rather than about what is on the screen.
              const SizedBox(height: sectionGap),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: gutter),
                child: Text(
                  ExternalLinks.copyright,
                  textAlign: TextAlign.center,
                  style: context.styles.metadata(
                    color: context.colors.wash(context.colors.text, .45),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Hands the reader to a browser, and says so when there is none.
  ///
  /// `launchUrl` both **returns false** where the platform declines and
  /// **throws** where no app claims the intent, and an unawaited future
  /// turns the second into an unhandled async error — so a tap on a device
  /// with no browser did nothing at all and said nothing either. The
  /// address is put up instead of the failure: it is short, it is the whole
  /// of what the row was going to give, and somebody who cannot open it
  /// here can still read it.
  Future<void> _leave(BuildContext context, WidgetRef ref, String url) async {
    final messenger = ScaffoldMessenger.of(context);
    final animation = overlayAnimation(context);
    final l10n = AppLocalizations.of(context);
    var opened = false;
    try {
      opened = await ref.read(externalLinksProvider).open(url);
    } on Object {
      opened = false;
    }
    if (opened) return;
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.linkCouldNotOpen(url))),
      snackBarAnimationStyle: animation,
    );
  }

  /// The languages this build ships, under their own names, with the device's
  /// own choice at the top.
  ///
  /// The list is derived from `supportedLocales` rather than written out, so a
  /// new translation appears here by existing. Each is named in its own
  /// language and never translated: someone who has landed in a language they
  /// cannot read has to be able to find their way out of it.
  Future<void> _pickLanguage(
    BuildContext context,
    WidgetRef ref,
    Locale? current,
  ) async {
    final l10n = AppLocalizations.of(context);
    // Null is a value here, not the absence of one, so the sheet answers with
    // whether a choice was made rather than with the choice itself.
    final picked = await showModalBottomSheet<({Locale? locale})>(
      context: context,
      sheetAnimationStyle: overlayAnimation(context),
      builder: (sheetContext) => SafeArea(
        child: _SheetColumn(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(gutter, 18, gutter, 6),
              child: SectionLabel(l10n.appLanguage),
            ),
            for (final option in <Locale?>[
              null,
              ...AppLocalizations.supportedLocales,
            ])
              _LanguageTile(
                label: option == null
                    ? l10n.appLanguageSystem
                    : languageEndonym(option),
                selected: option == current,
                onTap: () => Navigator.of(sheetContext).pop((locale: option)),
              ),
          ],
        ),
      ),
    );
    if (picked != null) {
      await ref.read(localeProvider.notifier).set(picked.locale);
    }
  }
}

/// Removing a profile from the device, credential and all — the confirmation
/// that stands in front of every path to it.
///
/// The whole of the guard lives here rather than on the picker, and the move
/// is the point rather than a tidy-up: the picker stands in front of every
/// session and asks for nothing, so the press that used to be there let
/// anybody holding the device remove anybody. Reaching Settings means having
/// entered a profile, which means holding a credential on this device.
///
/// It names the person *and* the server, because one server holds several
/// profiles and it is one of them being removed rather than the address —
/// and it names the **saved reading** that goes with them. Those files
/// belong to this profile alone, so once it is gone nothing on any screen
/// could reach them or explain them: what is about to be deleted has to be
/// said while there is still somebody to say it to. A profile holding
/// nothing saved is told nothing, since a "0 MB" line is a sentence about
/// an absence.
Future<void> _confirmForget(
  BuildContext context,
  WidgetRef ref,
  Profile profile,
) async {
  final l10n = AppLocalizations.of(context);
  // The store of the profile being removed, which is not necessarily the one
  // doing the removing: Settings tidies up every face this device holds,
  // including one nothing can sign into any more.
  final downloads = ref.read(profileDownloadsProvider(profile.id));
  final saved = await downloads.savedTotals();
  if (!context.mounted) return;
  final confirmed = await showDialog<bool>(
    context: context,
    animationStyle: overlayAnimation(context),
    builder: (dialogContext) => AlertDialog(
      backgroundColor: context.colors.surface,
      title: Text(
        l10n.forgetProfileConfirm(profile.displayName, profile.host),
        style: context.styles.body(),
      ),
      content: saved.chapters == 0
          ? null
          : Text(
              l10n.forgetProfileDownloads(
                saved.chapters,
                formatBytes(l10n, saved.bytes),
              ),
              style: context.styles.metadata(),
            ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(
            l10n.forgetProfile,
            style: context.styles.body(color: context.colors.danger),
          ),
        ),
      ],
    ),
  );
  if (confirmed ?? false) {
    // The lock goes with the profile, before the profile does. One that
    // outlived it would sit in the keychain pointing at nobody — and would
    // lock this same person out on the day they sign back in, behind a PIN
    // nothing remembers asking them to choose.
    await ref.read(profileLocksProvider.notifier).clear(profile.id);
    // And what they had chosen for themselves, for the same reason: a row
    // left behind points at nobody, and would come back to whoever next signs
    // in under that id as a device they have never used.
    await ref.read(profilePreferencesStoreProvider).forget(profile.id);
    // The files first: forgetting the profile being read as ends the session
    // that owns the store, and a deletion asked for after that would be
    // asking a container on its way out. This is the only path to `forget`,
    // and has to stay so — a profile removed anywhere else would leave its
    // chapters on disk with nothing left that could reach or explain them.
    await downloads.removeAll();
    // And what the device remembered of their shelves, which is theirs alone
    // for the same reason. Deliberately **not** named in the confirmation
    // above: that copy lists what a person chose to keep and what losing it
    // costs them, and a catalogue is neither — every byte of it is one
    // refresh away from coming back.
    await ref.read(profileCatalogueProvider(profile.id)).removeAll();
    // That person alone: the others on their server stay, because somebody
    // leaving the household is not the server being forgotten. Removing the
    // profile being read as ends the session, and the redirect then lands on
    // whichever gate the device now belongs at.
    await ref.read(authProvider.notifier).forget(profile.id);
  }
}

/// Everybody else this device remembers, so that a profile can be removed
/// without being signed into first.
///
/// This is what makes "profile management lives in Settings" true rather than
/// half true. Removing only the *active* profile would mean a household of
/// four signing into each in turn to tidy up — and a profile nothing can sign
/// into any more (an account deleted on the server) could never be removed at
/// all, which is a face stuck on the picker for good.
///
/// Renders nothing on a device holding one profile: an empty section under a
/// heading says less than no section.
class _OtherProfiles extends ConsumerWidget {
  const _OtherProfiles();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final auth = ref.watch(authProvider);
    final others = [
      for (final profile in auth.profiles)
        if (profile.id != auth.activeId) profile,
    ];
    if (others.isEmpty) return const SizedBox.shrink();
    // The same rule the picker follows: the host tells two faces apart, and
    // with one server remembered it is the same word under every one.
    final showHost = auth.servers.length > 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // A sub-header and not a `_Section`: these people are part of the
        // Profiles section, not a section beside it. Drawn as one was the
        // whole of what said otherwise — the same uppercase, letter-spaced
        // label the screen's four real sections wear — so "Other profiles"
        // read as a sibling of "Profiles", and the button above it looked
        // like it belonged to whichever of the two you took it to end.
        _SubSection(label: l10n.otherProfilesSectionLabel),
        for (final profile in others)
          _OtherProfileRow(profile: profile, showHost: showHost),
      ],
    );
  }
}

class _OtherProfileRow extends ConsumerWidget {
  const _OtherProfileRow({required this.profile, required this.showHost});

  final Profile profile;
  final bool showHost;

  /// Big enough to recognise a face by, small enough to read as a row rather
  /// than as the picker's own faces, which are what a person taps to enter.
  static const _avatarSize = 32.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: gutter, vertical: 6),
      // One stop for a screen reader, announced whole: the name, the server
      // where there is one worth saying, and the one thing that can be done
      // about it.
      child: MergeSemantics(
        child: Row(
          children: [
            ProfileAvatar(profile: profile, size: _avatarSize),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile.displayName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.styles.rowTitle(),
                  ),
                  if (showHost) ...[
                    const SizedBox(height: 2),
                    Text(
                      profile.host,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.styles.metadata(),
                    ),
                  ],
                ],
              ),
            ),
            // No tap on the row itself: entering a profile is the picker's
            // job, and a row that both opened and removed a person would be
            // one gesture away from the wrong one.
            IconButton(
              tooltip: l10n.forgetProfile,
              icon: Icon(
                Icons.person_remove_outlined,
                size: 20,
                color: context.colors.danger,
              ),
              onPressed: () => _confirmForget(context, ref, profile),
            ),
          ],
        ),
      ),
    );
  }
}

/// Removing the profile the app is being read as, which ends the session.
class _ForgetProfile extends ConsumerWidget {
  const _ForgetProfile({required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: gutter),
      child: Align(
        child: ConstrainedBox(
          // One short phrase; a button as wide as the screen reads as a
          // banner rather than as something to press.
          constraints: const BoxConstraints(maxWidth: 280),
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => _confirmForget(context, ref, profile),
              style: OutlinedButton.styleFrom(
                foregroundColor: context.colors.danger,
                side: BorderSide(
                  color: context.colors.wash(context.colors.danger, .45),
                ),
              ),
              child: Text(l10n.forgetThisProfile),
            ),
          ),
        ),
      ),
    );
  }
}

/// The PIN in front of the profile being read as.
///
/// A switch rather than a row that opens a menu, because there are two states
/// and the third thing a person might want — a different PIN — is a line of
/// its own underneath rather than a mode of the same control.
///
/// It lives here and not on the picker for the same reason removing a profile
/// does: the picker stands in front of every session and asks for nothing, so
/// a lock that could be set or taken off from there would be one anybody
/// holding the device could take off. Reaching Settings means having got
/// past this lock already, which is also why changing or clearing it does not
/// ask for the current PIN a second time.
///
/// **Only the profile being read as**, which is the one place Settings does
/// *not* manage every remembered face — and the asymmetry is the whole point.
/// A lock is chosen by the person it stands in front of: setting one on
/// somebody else's face would shut them out behind a PIN nobody told them,
/// and clearing one would be taking their lock off for them. Removing a
/// profile stays the household-wide verb it was, and takes that person's
/// lock with it.
class _ProfileLockRow extends ConsumerWidget {
  const _ProfileLockRow({required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locked = ref.watch(profileLocksProvider).containsKey(profile.id);

    Future<void> change(bool on) async {
      if (!on) {
        // The lock alone. Taking a PIN off is not removing the profile, and
        // what that person has chosen for themselves is none of its business.
        await ref.read(profileLocksProvider.notifier).clear(profile.id);
        return;
      }
      // Nothing is read back: the switch draws the lock itself, watched
      // above, so a PIN sheet backed out of leaves the profile unlocked and
      // the switch where it was.
      await chooseProfilePin(context, profile);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SwitchRow(
          icon: Icon(
            locked ? Icons.lock_outline : Icons.lock_open_outlined,
            size: 18,
            color: context.colors.accent,
          ),
          title: l10n.profileLock,
          // Says what it does *and* what it is not. The auth key this device
          // keeps for the profile is a whole Kavita account and only its
          // owner can rotate one (ADR-0004), so a lock that let anybody read
          // it as protection for a lost device would be a lie the app told.
          subtitle: l10n.profileLockExplained,
          value: locked,
          onChanged: change,
        ),
        if (locked)
          _UnderRow(
            child: InkWell(
              onTap: () => chooseProfilePin(context, profile),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(
                  l10n.profileLockChange,
                  style: context.styles.metadata(color: context.colors.accent),
                ),
              ),
            ),
          )
        // Suggested to a profile the server holds back from nothing — an
        // administrator counted among them whatever rating is set on it,
        // since an admin can edit any account's restriction including their
        // own. **Never** to a restricted one: that account is already
        // limited by the server, and what its restriction cannot do is
        // anything at all once its owner is reading inside somebody else's
        // session (ADR-0003).
        else if (suggestsLock(profile))
          _UnderRow(
            child: Text(
              l10n.profileLockSuggested,
              style: context.styles.metadata(color: context.colors.accent),
            ),
          ),
      ],
    );
  }
}

/// A line that belongs to the row above it: indented past that row's icon so
/// it reads as part of it rather than as a row of its own.
class _UnderRow extends StatelessWidget {
  const _UnderRow({required this.child});

  final Widget child;

  /// The gutter plus the width a [_SwitchRow] gives its icon and the gap
  /// after it, so this line starts where that row's text does.
  static const _indent = gutter + 36;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(_indent, 0, gutter, 10),
    child: child,
  );
}

/// What a setting row says under its title: smaller than the title, and
/// spaced to be read as a sentence rather than scanned as a value.
TextStyle _captionStyle(BuildContext context) =>
    context.styles.metadata(size: 12).copyWith(height: 1.45);

/// A setting that is simply on or off, with a line saying what turning it on
/// changes. The subtitle is not decoration here: this one takes the swipe that
/// turns a page away, and a switch alone would not say so.
class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final Widget icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      child: Container(
        constraints: const BoxConstraints(minHeight: minHitTarget),
        padding: const EdgeInsets.symmetric(horizontal: gutter, vertical: 12),
        // The switch is the control, and the row is one thing to a screen
        // reader rather than a label and a toggle announced apart.
        child: MergeSemantics(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 22,
                child: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Center(child: icon),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.styles.body()),
                    const SizedBox(height: 2),
                    Text(subtitle, style: _captionStyle(context)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Switch(value: value, onChanged: onChanged),
            ],
          ),
        ),
      ),
    );
  }
}

/// What the app is keeping on the device, said once as a meter, and the
/// settings that decide what goes on it.
///
/// There was a batch size here, how many unread chapters one tap on a series
/// saved. It went with the batch card: a series screen now selects any run
/// by hand, and a number chosen once for every series was a setting nobody
/// could see the reason for.
class _StorageRows extends ConsumerWidget {
  const _StorageRows();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final downloads = ref.watch(downloadsProvider).value;
    final savedBytes = downloads?.totalBytes ?? 0;
    final cacheBytes = ref.watch(imageCacheSizeProvider).value ?? 0;
    final cacheLimit = ref.watch(imageCacheLimitProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _UsageCard(savedBytes: savedBytes, cacheBytes: cacheBytes),
        const SizedBox(height: 6),
        // Saved chapters are managed in the Downloads tab; this row is the
        // way there. In the offline blue, like everything about downloads.
        InkWell(
          onTap: () => GoRouter.of(context).go('/downloads'),
          child: Container(
            constraints: const BoxConstraints(minHeight: 52),
            padding: const EdgeInsets.symmetric(
              horizontal: gutter,
              vertical: 6,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 22,
                  child: Icon(
                    Icons.download_done,
                    size: 18,
                    color: context.colors.offline,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    l10n.downloadedChapters(downloads?.saved.length ?? 0),
                    style: context.styles.body(),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: context.colors.textMuted,
                ),
              ],
            ),
          ),
        ),
        // Whether a download away from Wi-Fi asks first (the question's own
        // "Don't ask again" turns this on, and this is the way back). The
        // device's, not a person's — see `lib/src/settings/mobile_data.dart`.
        _SwitchRow(
          icon: Icon(
            Icons.signal_cellular_alt,
            size: 18,
            color: context.colors.offline,
          ),
          title: l10n.mobileDataSetting,
          subtitle: l10n.mobileDataSettingCaption,
          value: ref.watch(mobileDataDownloadsProvider).value ?? false,
          onChanged: (allowed) =>
              ref.read(mobileDataDownloadsProvider.notifier).set(allowed),
        ),
        // Neither progress nor a download, so no colour.
        _StorageRow(
          icon: Icon(
            Icons.image_outlined,
            size: 18,
            color: context.colors.textMuted,
          ),
          title: l10n.imageCacheLabel,
          caption: l10n.imageCacheCaption,
          trailing: TextButton(
            // Nothing to clear is not a control to press.
            onPressed: cacheBytes == 0 ? null : () => _clearCache(context, ref),
            style: TextButton.styleFrom(
              foregroundColor: context.colors.accent,
              minimumSize: const Size(0, minHitTarget),
              textStyle: context.styles.rowTitle(size: 14),
            ),
            child: Text(l10n.clearCache),
          ),
        ),
        // The budget the cache is swept down to. Not in the handoff, which
        // drew the cache as something to clear; kept, because without it
        // the cache grows until the OS takes it back.
        _StorageRow(
          icon: Icon(
            Icons.data_usage,
            size: 18,
            color: context.colors.textMuted,
          ),
          title: l10n.imageCacheLimit,
          caption: l10n.imageCacheLimitCaption,
          onTap: () => _pickLimit(context, ref, cacheLimit),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                formatBytes(l10n, cacheLimit.bytes),
                style: context.styles.body(color: context.colors.accent),
              ),
              Icon(
                Icons.chevron_right,
                size: 20,
                color: context.colors.textMuted,
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Empties the image cache — never the saved chapters, which are another
  /// store altogether — and says so, the meter moving with it.
  Future<void> _clearCache(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final animation = overlayAnimation(context);
    final l10n = AppLocalizations.of(context);
    await ref.read(imageCacheStoreProvider).clear();
    ref.invalidate(imageCacheSizeProvider);
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.imageCacheCleared)),
      snackBarAnimationStyle: animation,
    );
  }

  /// Picking a smaller budget has to bite right away, not on the next launch.
  Future<void> _pickLimit(
    BuildContext context,
    WidgetRef ref,
    ImageCacheLimit current,
  ) async {
    final l10n = AppLocalizations.of(context);
    final picked = await showModalBottomSheet<ImageCacheLimit>(
      context: context,
      sheetAnimationStyle: overlayAnimation(context),
      builder: (sheetContext) => SafeArea(
        child: _SheetColumn(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(gutter, 18, gutter, 6),
              child: SectionLabel(l10n.imageCacheLimit),
            ),
            for (final option in ImageCacheLimit.values)
              ListTile(
                title: Text(
                  formatBytes(l10n, option.bytes),
                  style: context.styles.body(
                    color: option == current
                        ? context.colors.accent
                        : context.colors.text,
                  ),
                ),
                trailing: option == current
                    ? Icon(Icons.check, color: context.colors.accent, size: 18)
                    : null,
                onTap: () => Navigator.of(sheetContext).pop(option),
              ),
          ],
        ),
      ),
    );
    if (picked == null) return;
    await ref.read(imageCacheLimitProvider.notifier).set(picked);
    await ref.read(imageCacheStoreProvider).trim(picked.bytes);
    ref.invalidate(imageCacheSizeProvider);
  }
}

/// What the device holds, in one sentence and one bar: saved chapters in the
/// offline blue from the left, the image cache in the outline grey after
/// them, each as its share of the total.
class _UsageCard extends StatelessWidget {
  const _UsageCard({required this.savedBytes, required this.cacheBytes});

  final int savedBytes;
  final int cacheBytes;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final total = savedBytes + cacheBytes;

    Widget legend(Color color, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(radiusTrack),
          ),
        ),
        const SizedBox(width: 6),
        Text(text, style: context.styles.metadata()),
      ],
    );

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: gutter),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: context.colors.surface,
        border: Border.all(color: context.colors.border),
        borderRadius: BorderRadius.circular(radiusCard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.storageOnDevice(formatBytes(l10n, total)),
            style: context.styles.rowTitle(size: 15),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(radiusMeter),
            child: Container(
              height: 8,
              color: context.colors.track,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  double share(int bytes) =>
                      total == 0 ? 0 : constraints.maxWidth * bytes / total;
                  Widget segment(String key, int bytes, Color color) =>
                      AnimatedContainer(
                        key: ValueKey(key),
                        duration: motion(
                          context,
                          const Duration(milliseconds: 300),
                        ),
                        curve: Curves.easeOut,
                        width: share(bytes),
                        decoration: BoxDecoration(color: color),
                      );
                  return Row(
                    children: [
                      segment(
                        'meter-saved',
                        savedBytes,
                        context.colors.offline,
                      ),
                      segment(
                        'meter-cache',
                        cacheBytes,
                        context.colors.outline,
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 16,
            runSpacing: 6,
            children: [
              legend(
                context.colors.offline,
                l10n.storageSavedLegend(formatBytes(l10n, savedBytes)),
              ),
              legend(
                context.colors.outline,
                l10n.storageCacheLegend(formatBytes(l10n, cacheBytes)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A storage setting: its icon in the leading slot, aligned to the first
/// line; a title and the sentence saying what it does; and on the trailing
/// edge the value or the one thing to do.
class _StorageRow extends StatelessWidget {
  const _StorageRow({
    required this.icon,
    required this.title,
    required this.caption,
    required this.trailing,
    this.onTap,
  });

  final Widget icon;
  final String title;
  final String caption;
  final Widget trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final row = Padding(
      padding: const EdgeInsets.symmetric(horizontal: gutter, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 22,
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Center(child: icon),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.styles.body()),
                const SizedBox(height: 2),
                Text(caption, style: _captionStyle(context)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          trailing,
        ],
      ),
    );
    return onTap == null ? row : InkWell(onTap: onTap, child: row);
  }
}

/// The rows of a bottom sheet, held to the same column as the screen behind
/// it: a full-width tablet sheet puts its ticks against the far edge.
class _SheetColumn extends StatelessWidget {
  const _SheetColumn({required this.mainAxisSize, required this.children});

  final MainAxisSize mainAxisSize;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) =>
      Column(mainAxisSize: mainAxisSize, children: children);
}

/// Which Patra this is.
///
/// Read off the binary rather than compiled in: CI passes the release tag to
/// `--build-name`, so what is shown here is the version that shipped, with
/// nothing in the repository to keep in step with it.
class _AppVersion extends ConsumerWidget {
  const _AppVersion();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Text(
      l10n.aboutVersion(ref.watch(clientIdentityProvider).appVersion),
      style: context.styles.metadata(),
    );
  }
}

/// A heading **inside** a section, for a group of rows that belongs to what
/// the section above already named.
///
/// Sentence case in the muted row-title face rather than the uppercase,
/// letter-spaced label a [_Section] wears — the same two levels the series
/// screen draws, where a volume's name heads its own chapters under the
/// storyline's own heading. The distinction is the whole point: one is a
/// subject, the other is a part of one.
class _SubSection extends StatelessWidget {
  const _SubSection({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(gutter, 18, gutter, 6),
      child: Text(
        label,
        style: context.styles.rowTitle(color: context.colors.textMuted),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(gutter, sectionGap, gutter, 8),
      child: SectionLabel(label),
    );
  }
}

/// The profile being read as, and the server it is on.
///
/// It was a card about the **server** that borrowed a verb about a
/// **profile**, and the two together are what broke it: the verb sat in the
/// row as a `Text` with no flex of its own, so "Switch profile" took its
/// intrinsic width, squeezed what was beside it and then ran off the row
/// outright under a large system font. Shortening the word would have moved
/// that threshold rather than removed it.
///
/// Drawn as a profile instead, the verb has nothing to say: a face that opens
/// opens the picker, which is exactly what the face on the Home bar
/// already means, and the chevron alone carries it. What is left is
/// `avatar + Expanded(text) + chevron`, a row with no competitor for width,
/// which cannot overflow however the type is scaled — pinned at 320pt by
/// `test/settings_test.dart`.
///
/// The state dot went down with the host it qualifies. It is about the
/// **server**, and above the host it would have read as a state of the
/// person; an avatar is also where the picker draws its own badge, and two
/// vocabularies on one face is one too many.
///
/// That dot used to be a `const` [PatraColors.online]: it said "connected" from the
/// moment the screen was drawn, with nothing behind it. It reads a real
/// probe, and re-runs it when the app comes back to the foreground — which
/// is where connectivity usually changes, and the four tabs live in an
/// `IndexedStack`, so this card is never rebuilt from scratch and nothing
/// else would think to ask again.
class _ActiveProfileCard extends ConsumerStatefulWidget {
  const _ActiveProfileCard({required this.profile, required this.onTap});

  final Profile profile;
  final VoidCallback onTap;

  @override
  ConsumerState<_ActiveProfileCard> createState() => _ActiveProfileCardState();
}

class _ActiveProfileCardState extends ConsumerState<_ActiveProfileCard> {
  /// Larger than the 32 an other-profile row carries: this is the face the
  /// app is being read as, and the card is the one place it is stated.
  static const _avatarSize = 40.0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Coming back to the foreground is when a server that was upgraded has to
    // be asked again: Kavita pushes `UpdateAvailable` to admins only and has
    // no restart event at all, so a spell of unreachability and a return is
    // the only thing noticing it can be made of. Listened to rather than
    // watched, and through the app's one lifecycle seam (`appLifecycleProvider`)
    // rather than an observer of its own — two answers to one platform fact
    // is how they come to disagree.
    ref.listen(appLifecycleProvider, (_, state) {
      if (state != AppLifecycleState.resumed) return;
      ref.invalidate(serverReachableProvider);
      ref.invalidate(serverVersionProvider);
    });
    // A request that has just failed is fresher news than a probe that
    // succeeded a while ago, so being offline outranks a stale success.
    // Null is "not known yet", which is neither colour.
    final probe = ref.watch(serverReachableProvider);
    final offline = ref.watch(offlineProvider);
    final reachable = offline ? false : probe.value;
    // `.value` rather than a pattern match on the state, so a refresh keeps
    // painting the last answer instead of blanking the line on every
    // foreground. Offline suppresses it outright: a version is only ever
    // true of a server we can reach right now, and a card that reads
    // "Kavita 0.9.1.4 · Offline" asserts a fact about the server in the
    // same breath as admitting it cannot reach it.
    final version = reachable == false
        ? null
        : ref.watch(serverVersionProvider).value;
    final (dotColor, status) = switch (reachable) {
      true => (context.colors.online, l10n.serverOnline),
      false => (context.colors.danger, l10n.serverOffline),
      null => (context.colors.textMuted, l10n.serverChecking),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: gutter),
      // The verb left the row, and a chevron says nothing to a screen
      // reader. What the tap does is spoken as a **hint** — after the face,
      // the server and its state, rather than in place of them — which keeps
      // the rule that a tap is always worded, without drawing a word or
      // costing the row a point of width.
      child: Semantics(
        button: true,
        hint: l10n.switchProfile,
        child: Material(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(radiusCard),
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(radiusCard),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(radiusCard),
                border: Border.all(color: context.colors.border),
              ),
              // One stop for a screen reader, announced whole: whose profile
              // this is, where it lives, and how that server is answering.
              child: MergeSemantics(
                child: Row(
                  children: [
                    ProfileAvatar(profile: widget.profile, size: _avatarSize),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            // The same name the rows underneath use. A server
                            // has no business being named two ways on one
                            // screen, and `username` was the other way.
                            widget.profile.displayName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.styles.rowTitle(),
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              // The state reaches a screen reader as a word; an
                              // 8pt dot that only changes colour reaches no one
                              // who cannot tell these two colours apart.
                              //
                              // And it is a shape as well as a colour (#166):
                              // a disc where the server answers, a ring where
                              // it does not, a point while asking — on a
                              // greyscale panel the three colours are one.
                              Semantics(
                                label: status,
                                child: Container(
                                  key: ValueKey('serverState:$reachable'),
                                  width: 8,
                                  height: 8,
                                  margin: const EdgeInsets.only(right: 7),
                                  alignment: Alignment.center,
                                  decoration: reachable == false
                                      ? BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: dotColor,
                                            width: 1.5,
                                          ),
                                        )
                                      : null,
                                  child: reachable == false
                                      ? null
                                      : Container(
                                          width: reachable == true ? 8 : 4,
                                          height: reachable == true ? 8 : 4,
                                          decoration: BoxDecoration(
                                            color: dotColor,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                ),
                              ),
                              // One `Text` and not three in a row, so there
                              // is one place the line can give. Three of
                              // them, with only the host flexible, meant the
                              // release was drawn at its intrinsic width
                              // whatever was left: at double type on a 320pt
                              // screen that ran the row over by 219 points,
                              // which is the very thing the card was redrawn
                              // to make impossible.
                              //
                              // It gives at the **end**, so the host — which
                              // says which server this is — is the part that
                              // survives, and the release, which is a
                              // courtesy, is the part that goes. The version
                              // and the status word can never share the line
                              // anyway: being offline is what takes the
                              // version away. Where the ellipsis does reach
                              // "Offline", the dot beside it is already red
                              // and already worded for a screen reader.
                              Expanded(
                                child: Text.rich(
                                  TextSpan(
                                    children: [
                                      // Always drawn, unlike the host under
                                      // an other profile's name, which
                                      // appears only where the device knows
                                      // several servers: this is the one card
                                      // carrying a server's state, and a dot
                                      // beside nothing qualifies nothing.
                                      TextSpan(text: widget.profile.host),
                                      if (version != null)
                                        TextSpan(
                                          text:
                                              ' · ${l10n.serverVersion(version)}',
                                        ),
                                      // Said in words only when it is bad
                                      // news: a green dot needs no caption,
                                      // an unreachable server does.
                                      if (reachable == false)
                                        TextSpan(
                                          text: ' · $status',
                                          style: context.styles.metadata(
                                            color: context.colors.danger,
                                          ),
                                        ),
                                    ],
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.styles.metadata(),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, size: 18),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// One row of the language sheet. The device's own choice carries no flag or
/// globe of its own: a language is not a country, and picking an icon for one
/// is picking a country for it.
class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        label,
        style: context.styles.body(
          color: selected ? context.colors.accent : context.colors.text,
        ),
      ),
      trailing: selected
          ? Icon(Icons.check, color: context.colors.accent, size: 18)
          : null,
      onTap: onTap,
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.icon,
    required this.title,
    this.value,
    this.external = false,
    required this.onTap,
  });

  final Widget icon;
  final String title;

  /// What the row has to report, on the trailing edge — the language in force,
  /// and so on. A row that only opens a page has nothing to report, and says
  /// so with the chevron alone rather than an empty gap where a value goes.
  final String? value;

  /// Whether the tap hands the reader to a browser. The trailing glyph says
  /// which: a chevron means the next thing opens here.
  final bool external;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: minHitTarget),
        padding: const EdgeInsets.symmetric(horizontal: gutter, vertical: 12),
        child: Row(
          children: [
            SizedBox(width: 22, child: Center(child: icon)),
            const SizedBox(width: 14),
            Expanded(child: Text(title, style: context.styles.body())),
            if (value != null) ...[
              Text(value!, style: context.styles.metadata()),
              const SizedBox(width: 4),
            ],
            Icon(external ? Icons.open_in_new : Icons.chevron_right, size: 18),
          ],
        ),
      ),
    );
  }
}
