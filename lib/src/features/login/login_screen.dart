import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../api/connection_failure.dart';
import '../../auth/session.dart';
import '../../routes.dart';
import '../../theme.dart';
import '../../widgets/patra_masthead.dart';
import '../../widgets/patra_spinner.dart';

/// Signing in: the one screen that asks for a password.
///
/// It is reached three ways, and what it asks depends on which. Adding a
/// profile to a device that already knows **one** server asks for a username
/// and a password and nothing else — nobody should have to type an address
/// they have typed before — while a device that knows several has to be told
/// which one. Signing a remembered profile back in asks for the password
/// alone: everything else about that person is already here.
///
/// The list of profiles used to live here too, and is now the picker;
/// [signedOutLocation] decides which of the two a signed-out device lands on.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key, this.profileId, this.expired = false});

  /// The [Profile.id] being signed back in, when this is a remembered person
  /// rather than a new one.
  final String? profileId;

  /// Whether the stored key was **refused** rather than merely absent, which
  /// is a different sentence: nothing the person typed was rejected, because
  /// nothing they typed was sent. The screen cannot work this out for itself
  /// — by the time it is drawn the key has already been dropped.
  final bool expired;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _serverController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _serverFocus = FocusNode();
  final _usernameFocus = FocusNode();
  final _passwordFocus = FocusNode();

  bool _busy = false;
  String? _error;

  /// Whether the password is legible. It is **not** put back on submit: this
  /// screen is gone the moment a sign-in works, and on one that failed the
  /// person is looking at exactly what they are correcting, which is the
  /// only moment the eye is worth having.
  bool _showPassword = false;

  /// The profile being signed back in, resolved once: it is still remembered
  /// after its key was dropped, which is what makes this possible at all.
  Profile? _profile;

  /// Whether the address is one this screen does not need to ask for — this
  /// profile's own, or the only server the device knows.
  bool _serverIsKnown = false;

  /// Whether the refused-key sentence has been put up. Once only, so it is
  /// not rebuilt over whatever the form has said since.
  bool _explainedRefusal = false;

  @override
  void initState() {
    super.initState();
    final auth = ref.read(authProvider);
    final id = widget.profileId;
    for (final profile in auth.profiles) {
      if (profile.id == id) _profile = profile;
    }
    final profile = _profile;
    if (profile != null) {
      _serverController.text = profile.baseUrl;
      _usernameController.text = profile.username;
      _serverIsKnown = true;
    } else {
      // Adding somebody. A device that knows exactly one server assumes it;
      // one that knows several has to be told which, and one that knows none
      // has to be told what.
      final servers = auth.servers;
      if (servers.length == 1) {
        _serverController.text = servers.single;
        _serverIsKnown = true;
      }
    }
    if (_serverIsKnown) {
      // Straight to the first empty field: the password for somebody the
      // device already knows, the name for somebody it is meeting.
      final focus = profile == null ? _usernameFocus : _passwordFocus;
      WidgetsBinding.instance.addPostFrameCallback((_) => focus.requestFocus());
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_explainedRefusal) return;
    _explainedRefusal = true;
    final profile = _profile;
    if (widget.expired && profile != null) {
      // Before the first build, so no setState: the form is drawn already
      // saying why it is asking.
      _error = AppLocalizations.of(context)
          .connectionSignInExpired(profile.displayName, profile.host);
    }
  }

  @override
  void dispose() {
    _serverController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _serverFocus.dispose();
    _usernameFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  /// Hands the assumed address back to the person, to keep or to overwrite.
  ///
  /// The only way out of a dead end. This screen assumes a server whenever it
  /// can, and on the path that assumes the most — the last remaining profile,
  /// signed out, which lands here prefilled — the device would otherwise be
  /// that person's for good: no address to change, no picker behind it to go
  /// back to, and no slot to add anybody. The list this screen replaced
  /// always carried one.
  ///
  /// It **takes nothing away**, which is what makes it a door rather than a
  /// one-way one: the field appears holding the address that was assumed, and
  /// the name beside it stays. There is no going back from here because there
  /// is nothing to go back to — leave the fields alone and this is the form
  /// it was a moment ago, with one more of it visible. Clearing them instead
  /// would have made a mistyped tap cost the very address the device was
  /// remembering *for* the person, which on this path is the only one it has.
  ///
  /// The text is selected rather than merely focused, so typing replaces the
  /// address that is there — the person asked for another server, and should
  /// not have to clear this one first.
  void _askForServer() {
    setState(() {
      _serverIsKnown = false;
      _error = null;
    });
    _serverController.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _serverController.text.length,
    );
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _serverFocus.requestFocus(),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(authProvider.notifier)
          .login(
            // The controller either way: where the field is not drawn it
            // holds the address this screen was opened for, so there is one
            // place the address comes from rather than two.
            baseUrl: _serverController.text.trim(),
            username: _usernameController.text.trim(),
            password: _passwordController.text,
          );
      // Redirection handled by the router.
    } catch (e) {
      // Guarded like the finally below: login has a 10s connect timeout, and
      // anything that tears the route down while it is outstanding would
      // otherwise land a setState on a disposed State.
      //
      // The raw error is a DioException naming a type, a URI and a socket
      // error under it — true, and useless to the person who just mistyped
      // a host. `ConnectionFailure` sorts it into the few cases that change
      // what they would do next, and only `unknown` still shows the text.
      final failure = ConnectionFailure.from(e);
      final host = serverHost(_serverController.text.trim());
      if (mounted) setState(() => _error = failure.message(l10n, host));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // There is somewhere to go back to exactly when a signed-out device would
    // have landed on the picker: this screen was reached from it.
    final canGoBack =
        signedOutLocation(ref.watch(authProvider)) == profilesLocation;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: gateGutter,
                    vertical: gutter,
                  ),
                  child: ConstrainedBox(
                    // Masthead and fields sit at the optical centre while they
                    // fit, and the column scrolls once the keyboard is up.
                    constraints: BoxConstraints(
                      minHeight: math.max(
                        0,
                        constraints.maxHeight - gutter * 2,
                      ),
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: _buildForm(canGoBack: canGoBack),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // The footer is pinned to the bottom edge, never centred with the
            // rest: it is a note about the app, not part of the form.
            //
            // And it stands down while the keyboard is up. It is the one
            // thing on this screen that does not scroll, so it went on
            // taking two French lines and some sixty points off the top of
            // the keyboard while the part holding Sign in was the part being
            // squeezed — a note about the app, at the one moment it has
            // nothing to say. It comes back as the keyboard falls.
            if (MediaQuery.viewInsetsOf(context).bottom == 0)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  gateGutter,
                  8,
                  gateGutter,
                  24,
                ),
                child: Text(
                  l10n.loginFooter,
                  textAlign: TextAlign.center,
                  style: context.styles.metadata(
                    color: context.colors.wash(context.colors.text, .35),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm({required bool canGoBack}) {
    final l10n = AppLocalizations.of(context);
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const PatraMasthead(),
          const SizedBox(height: sectionGap * 1.5),
          if (!_serverIsKnown) ...[
            _Field(
              label: l10n.serverAddress,
              child: TextFormField(
                controller: _serverController,
                focusNode: _serverFocus,
                decoration: InputDecoration(hintText: l10n.serverAddressHint),
                keyboardType: TextInputType.url,
                autocorrect: false,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.url],
                validator: (v) {
                  final value = v?.trim() ?? '';
                  if (value.isEmpty) return l10n.serverAddressRequired;
                  final uri = Uri.tryParse(value);
                  // `hasScheme` alone let three bad addresses through, each of
                  // which failed later as an unreadable dio error: a host with
                  // a port and no scheme parses with a *scheme* of
                  // "kavita.local", `ftp://x.y` has a scheme we cannot speak,
                  // and `http://` has none of the host we need.
                  if (uri == null ||
                      (uri.scheme != 'http' && uri.scheme != 'https') ||
                      uri.host.isEmpty) {
                    return l10n.serverAddressInvalid;
                  }
                  return null;
                },
              ),
            ),
            // No standing note that `http://` is allowed. A self-hosted
            // server is usually a bare IP with no certificate, but the
            // validator below already says so — "starting with http:// or
            // https://" — at the one moment somebody is asking, and a
            // permanent two-line caption told everyone in advance for the
            // sake of the few who would have got it wrong once.
            const SizedBox(height: 14),
          ],
          _Field(
            label: l10n.username,
            child: TextFormField(
              controller: _usernameController,
              focusNode: _usernameFocus,
              autocorrect: false,
              textInputAction: TextInputAction.next,
              onFieldSubmitted: (_) => _passwordFocus.requestFocus(),
              validator: (v) =>
                  (v?.trim().isEmpty ?? true) ? l10n.usernameRequired : null,
            ),
          ),
          const SizedBox(height: 14),
          _Field(
            label: l10n.password,
            child: TextFormField(
              controller: _passwordController,
              focusNode: _passwordFocus,
              obscureText: !_showPassword,
              // Stated rather than left to `obscureText`, which does not
              // imply them: `EditableText` passes both straight through to
              // the platform, so revealing the password would otherwise
              // hand the keyboard a field it may autocorrect mid-entry and
              // add to the device's own dictionary — offered back, later,
              // in somebody else's app.
              autocorrect: false,
              enableSuggestions: false,
              // The last field, so the keyboard offers the verb rather than
              // a carriage return: the button under this one is reachable
              // without ever being looked for.
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submit(),
              // Keeps what follows the field on screen and not merely the
              // field: the default 20 lands the caret just above the
              // keyboard with Sign in behind it, which is the scroll this
              // screen used to cost on every attempt.
              scrollPadding: const EdgeInsets.only(bottom: 140),
              decoration: InputDecoration(
                // Worded for a screen reader and for a long press, never a
                // bare glyph. Neither progress nor a download, so no colour.
                suffixIcon: IconButton(
                  tooltip: _showPassword
                      ? l10n.passwordHide
                      : l10n.passwordShow,
                  icon: Icon(
                    _showPassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 20,
                  ),
                  onPressed: () =>
                      setState(() => _showPassword = !_showPassword),
                ),
              ),
              validator: (v) =>
                  (v?.isEmpty ?? true) ? l10n.passwordRequired : null,
            ),
          ),
          const SizedBox(height: gutter),
          if (_error != null) ...[
            Text(
              _error!,
              style: context.styles.metadata(color: context.colors.danger),
            ),
            const SizedBox(height: 12),
          ],
          FilledButton(
            onPressed: _busy ? null : _submit,
            child: _busy
                ? SizedBox(
                    height: 20,
                    width: 20,
                    child: PatraSpinner(
                      strokeWidth: 2,
                      color: context.colors.busyInk,
                    ),
                  )
                : Text(l10n.signIn),
          ),
          // The address this screen assumed, and the way to say it is the
          // wrong one. Offered wherever anything was assumed — including
          // while signing a remembered profile back in, which is the one
          // path with no picker behind it and so the one that would strand a
          // device on somebody else's server. It only ever reveals the
          // field, so there is nothing to offer the way back from.
          if (_serverIsKnown) ...[
            const SizedBox(height: 6),
            Center(
              child: TextButton(
                onPressed: _askForServer,
                style: TextButton.styleFrom(
                  foregroundColor: context.colors.textMuted,
                ),
                child: Text(l10n.useAnotherServer),
              ),
            ),
          ],
          // The way back sits under the button rather than in a top-left
          // arrow: the masthead owns the top of this screen.
          if (canGoBack) ...[
            const SizedBox(height: 6),
            Center(
              child: TextButton.icon(
                onPressed: () => context.canPop()
                    ? context.pop()
                    : context.go(profilesLocation),
                style: TextButton.styleFrom(
                  foregroundColor: context.colors.textMuted,
                ),
                icon: const Icon(Icons.chevron_left, size: 18),
                label: Text(l10n.backToProfiles),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// A field under its own uppercase label, rather than a floating one: the
/// labels stay readable while typing and line up with the section labels.
class _Field extends StatelessWidget {
  const _Field({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [SectionLabel(label), const SizedBox(height: 7), child],
    );
  }
}
