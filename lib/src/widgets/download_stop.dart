import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../downloads/downloads_service.dart';
import '../theme.dart';

/// What a copy that stopped short is: the word for the state it is in, the
/// word for the tap that starts it again, and the one colour and glyph both
/// wear.
///
/// One place, because these copies are drawn on two surfaces — the row's pill
/// on a series screen and the Downloads tab's own row — and two mappings of
/// one fact drift apart. The three states are deliberately not one: a **pause**
/// is the app's own doing and wears the blue every download wears, where a
/// failure and a process that died are named in danger and offered a retry.
/// The two pauses are one case here — the reader is told one word and offered
/// one control, and only the queue knows which of them the app may start
/// again by itself.
class DownloadStop {
  const DownloadStop({
    required this.state,
    required this.action,
    required this.icon,
    required this.color,
    this.failed = false,
  });

  /// What the copy is: Paused, Stopped, or one that could not finish.
  final String state;

  /// What the control beside it does: Resume or Retry.
  final String action;

  final IconData icon;
  final Color color;

  /// Whether it stopped without being asked to. At night [color] says so,
  /// in danger; on paper danger is ink like everything else, so a cover's
  /// ring also carries a mark that says it (#166).
  final bool failed;

  /// Null where nothing stopped: a copy that is on its way, one that is here,
  /// or one nobody asked for. A failure is named by its [failure] where one
  /// was kept, since that is what says whether the retry is worth the tap.
  static DownloadStop? of(
    DownloadQueueStatus? status,
    AppLocalizations l10n,
    PatraColors colors, {
    DownloadFailureCause? failure,
  }) => switch (status) {
    DownloadQueueStatus.paused ||
    DownloadQueueStatus.pausedByUser => DownloadStop(
      state: l10n.downloadsPaused,
      action: l10n.resumeDownload,
      icon: Icons.play_arrow,
      color: colors.offline,
    ),
    DownloadQueueStatus.failed => DownloadStop(
      state: switch (failure) {
        DownloadFailureCause.tooSlow => l10n.downloadsFailedTooSlow,
        DownloadFailureCause.unreachable => l10n.serverUnreachable,
        DownloadFailureCause.notProvided => l10n.downloadsFailedNotProvided,
        DownloadFailureCause.noRoom => l10n.downloadsFailedNoRoom,
        null => l10n.downloadsFailed,
      },
      action: l10n.retry,
      icon: Icons.refresh,
      color: colors.danger,
      failed: true,
    ),
    DownloadQueueStatus.interrupted => DownloadStop(
      state: l10n.downloadsStoppedShort,
      action: l10n.retry,
      icon: Icons.refresh,
      color: colors.danger,
      failed: true,
    ),
    _ => null,
  };
}
