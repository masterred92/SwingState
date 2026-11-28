# Changelog

## 1.0.0
- First release: Weaponmaster extra-swing counter for Arms Warriors on WoW: Forever.
- EXTRA SWING! flash on every proc.
- Chained swings and best chain per fight and session.
- Per-weapon-type tally, with a note for non-sword weapons.
- Extra swing share and average after every fight.
- Learn mode for checking spell IDs and meter lines.
- Detection picks itself at login and every pull: the Weaponmaster buff when the game lets addons read it, else the proc's own cast event or the extra attack's cast time or cost; `/swst debug` shows which one is in use.
- Auto-learn: on the first proc the addon matches the real buff or cast by name and behaviour, saves its spell ID and uses it from then on; the built-in IDs stay as fallbacks. `/swst relearn` forgets what it learned.
- Default box width 280 px; short labels so fight, session and meter lines fit without an ellipsis. The headline uses the addon's accent colour.
- Fight and session counts, idle fade, compact mode, click-through, right-click menu and learn mode.
