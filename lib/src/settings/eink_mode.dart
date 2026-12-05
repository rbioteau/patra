import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../keychain.dart';

/// Whether this device's screen is e-ink (#164, ADR-0014).
///
/// The **device's**, not a person's: it is about the panel, as mobile data is
/// about the SIM, and two people sharing the tablet both read on e-ink. It is
/// also read where there is no person — the picker, the sign-in form — so a
/// per-person setting would leave the gate animating on an e-ink panel or
/// have to be written twice, as the language is.
///
/// A store holding its loaded state rather than a value read once, for the
/// reason `ProfileLockStore` is one: a switch flipped mid-session has to
/// survive a handover building the app again on a container of its own, and
/// what survives is what `main()` handed to `SessionScope`. Read before
/// `runApp`, because it decides the very first frame.
///
/// What is stored is a **choice**, written in both directions, and absence is
/// "nobody chose": that is the slot #167's allow-list of e-ink makers fills
/// with a default without writing anything, and an explicit "off" on such a
/// device has to outrank it. Nothing here leaves the device.
class EinkModeStore {
  EinkModeStore(this._keychain);

  final Keychain _keychain;

  static const _key = 'einkMode';

  bool? _chosen;

  /// Whether the mode is on: what was chosen, or off where nobody has.
  bool get isOn => _chosen ?? false;

  Future<void> load() async {
    try {
      final raw = await _keychain.read(_key);
      _chosen = raw == null ? null : raw == 'true';
    } on Exception {
      // The night palette and its motion are what every device had before
      // this existed; a row that cannot be read falls back to them.
      _chosen = null;
    }
  }

  /// Records [on] as this device's choice. Held at once, so a handover in
  /// the middle of the write already sees it.
  Future<void> choose(bool on) async {
    _chosen = on;
    try {
      await _keychain.write(_key, '$on');
    } on Exception {
      // Kept for the session; the next launch falls back, which costs a tap.
    }
  }
}

/// The device's store, injected in `main()` once loaded. The default is an
/// unloaded one on the same keychain, which reads as off — what a test that
/// never mentions e-ink should get.
final einkModeStoreProvider = Provider<EinkModeStore>(
  (ref) => EinkModeStore(ref.watch(keychainProvider)),
);

class EinkMode extends Notifier<bool> {
  @override
  bool build() => ref.watch(einkModeStoreProvider).isOn;

  Future<void> set(bool on) async {
    state = on;
    await ref.read(einkModeStoreProvider).choose(on);
  }
}

/// Whether the e-ink mode is on. Read through `reduceMotionProvider` for
/// motion (#163); the palette (#166) and the turning page (#171) read it too.
final einkModeProvider = NotifierProvider<EinkMode, bool>(EinkMode.new);
