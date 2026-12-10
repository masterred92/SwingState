## 1.1.2
- The box no longer resets its fonts on every 0.2 s update; a line's text size only changes when its text or the box width changes.
- `/swst history` lists only gains for this addon: its procs are instant and are never spent or wasted, so those always-zero counts are no longer shown.
- `/swst history` is now listed in the in-game help, and the help shows the box size as `size [w] [h]` to match the store page.
- KennyShared 2.0.1: settings load safely after going back to an older version of the addon; saved data from a newer version no longer causes a Lua error on login.

## 1.1.1

- Preserve observed fight history across rapid pulls and resets. Bind damage-meter reads to a single observed session and leave ambiguous readings unavailable.

# Changelog

## 1.1.0
- Adds a `history` subcommand to the existing slash command: recent observed proc counts and readable meter values, retaining up to 100 fights across session resets. Unknown values remain unknown; duplicate finishes are ignored.

## 1.0.0
- First release: Weaponmaster extra-swing counter for Arms Warriors on WoW: Forever.
- EXTRA SWING! flash on every proc.
- Chained swings and best chain per fight and session.
- Per-weapon-type tally, with a note for non-sword weapons.
- Extra swing share and average after every fight.
- Learn mode for checking spell IDs and meter lines.
- Detection uses the extra-swing spell's own cast event; `{c} debug` shows what is in use.
- Auto-learn: on the first proc the addon matches the real buff or cast by name and behaviour, saves its spell ID and uses it from then on; the built-in IDs stay as fallbacks. `/swst relearn` forgets what it learned.
- Default box width 280 px; short labels so fight, session and meter lines fit without an ellipsis. The headline uses the addon's accent colour.
- Fight and session counts, idle fade, compact mode, click-through, right-click menu and learn mode.
