# ADR-0014 — The e-ink mode is the device's, and an e-ink maker is its default

**Status:** accepted · **Date:** 2026-12-05 · **Amends:** [ADR-0011](0011-a-second-theme-is-deferred-not-rejected.md)

## Context

ADR-0011 deferred a second theme and said what it would be if built: whole-app,
hue-free, gold kept where the brand lives — and two things this record revisits:
**"a preference per profile, with a device default — the same shape as the text
size and the line spacing"**, and **"detection was considered and refused"**.

An e-ink device is now on its way (a BOOX Go 10.3 Gen 2, #151), and the work it
asks for (#162–#172) is more than a palette: no motion, pages that jump rather
than slide, a launch window that matches. Drawing that up showed two things
ADR-0011 did not weigh.

**The gate has nobody to ask.** The picker and the sign-in form are drawn before
any profile is chosen, and so is the window the OS paints at launch, before
Flutter has drawn anything. A per-profile setting leaves the gate in whatever
the device holds — which is exactly the language's situation, and the language
had to be **written twice** to get out of it (`lib/src/settings/CLAUDE.md`:
*"the only preference read where there is no person"*). A handover would also
change what the whole app looks like depending on who opened it, which on an
e-ink panel is a full refresh for the act of tapping one's own face.

**What ADR-0011 refused is a heuristic about the screen.** There is still no
Android API that says "this panel is e-ink", and guessing from the screen
would be right on a handful of devices and wrong on the rest. But a
manufacturer that makes **nothing but e-ink devices** is not a guess about the
panel: every device it ships has one.

## Decision

**The e-ink mode is a device setting.** It is the device's for the reason the
image cache budget and mobile data are: it is about the hardware — the panel,
as the data plan is about the SIM — and two people sharing the tablet both read
on e-ink. It is shaped like `MobileDataDownloads`: one row of the device's own
in the `Keychain`, read before `runApp` because it decides the first frame,
offered on every device, off unless chosen or defaulted on.

**An e-ink-only manufacturer makes it the default, and nothing else does.**
`Build.MANUFACTURER` is compared, case-insensitively, against an allow-list
that holds only what has been read off a real device — `BOOX` first, once the
Go 10.3 Gen 2 confirms it. Detection supplies the default and writes nothing;
an explicit choice wins in both directions and is what is stored.

Everything else in ADR-0011 stands: whole-app, hue-free, no accent on it, no
invented bronze, and gold kept on the icon and in the launch animation.

## Why

**Scope follows what the setting is about.** `lib/src/settings/CLAUDE.md`
scopes a setting by whichever of person or device it is really about, and this
one is about the panel. Somebody who wants a light theme *by taste* on an
ordinary screen is asking a different question — a person's preference, about a
theme that may well keep a hue — and nothing here builds or forbids that.

**An allow-list cannot invert somebody's reader by mistake.** Its false
positives are nil, since every device the manufacturer makes is e-ink; its
false negatives fall back to exactly the manual switch ADR-0011 left everybody
with. The one silent case — somebody on such a device who prefers the night
palette — finds the switch where everybody else does.

## Consequences

- The gate, the sign-in form and the launch window can follow the mode, since
  all three are drawn on the device's behalf; the window's own variant is #170.
- Forgetting a profile does not touch the setting, and a handover does not
  change it.
- The allow-list grows only by observation, one manufacturer at a time; a
  maker that also ships LCD tablets never joins it.
- Reduced motion (#163) is not a setting of its own: the platform already offers
  "remove animations" to everybody, and the e-ink mode implies it.

## Considered options

- **Keep ADR-0011's per-profile preference with a device default.** Rejected:
  the gate and the launch window have no profile, and it would recreate the
  language's two writes.
- **A heuristic about the screen** (refresh rate, colour depth, model names).
  Still rejected, for ADR-0011's reason.
- **No detection at all.** Viable, and the manual switch alone ships first
  (#164); the allow-list (#167) is a convenience on top of it.
