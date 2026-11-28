# Swing State: store text (CurseForge / Wago)

## Summary (under 100 characters)
Weaponmaster counter for Arms Warriors: extra swings, chains, per-weapon tally.

## Description
**Swing State** is a small Weaponmaster counter for Arms Warriors on WoW: Forever.

Weaponmaster counter for Arms Warriors: flashes EXTRA SWING! on every sword proc, counts chained swings and your longest chain, tallies procs per weapon type, then the extra swings' share from the game's own damage meter.

### How the numbers work
- Weaponmaster gives a sword a 1-5% chance on each hit to swing again (axes and polearms get crit instead, maces and staves ignore armor).
- Every extra swing is counted. An extra swing within 0.4 sec of the last one is **chained**, and your **best chain** is kept per fight and per session.
- Each proc is tallied under the weapon type in your main hand. With an axe, polearm, mace or staff the box says what Weaponmaster gives that weapon instead.
- After combat: the extra swings' share of your damage and their average, from Blizzard's own damage meter, when the meter lists them on their own line.
- Extra swings are instant and can't be wasted, so there is no wasted count here. Learn mode (`/swst learn`) records what the client fires, so the spell ID and meter line can be checked in game.

Nothing is guessed: damage and healing come from Blizzard's own meter after the fight, because the game keeps them secret during it.

### Features
- EXTRA SWING! flash on every proc
- Chained swings and best chain per fight and session
- Per-weapon-type tally, with a note for non-sword weapons
- Extra swing share and average after every fight
- Learn mode for checking spell IDs and meter lines
- Fight and session counts that survive a reload
- Finds its own spell IDs on the first proc (by name and behaviour) and remembers them, nothing to set up
- Idle fade, compact strip, click-through and a right-click quick menu
- The box icon is original art made for this addon by Kenny's team. Sounds and the in-game frame textures are Blizzard's. No libraries to install.

### Slash commands
- `/swst` (or `/swingstate`): help
- `/swst test`: 10-second preview of the proc look
- `/swst lock` / `unlock`, `resetpos`, `scale 0.5-2`, `size <w> <h>`, `show` / `hide`
- `/swst sound every|spend|record|off`, `/swst soundfile theme|<name>`
- `/swst fade`, `compact`, `clickthrough`, `menu` (right-click the box for the same menu)
- `/swst meter`: what the damage meter shows for your last fight
- `/swst relearn`: forget the spell IDs the addon learned by itself (it finds them again on the next proc)
- `/swst learn`, `learn show`, `learn clear`: learn mode, records spell IDs, buffs and meter lines
- `/swst theme`, `debug`, `report`, `reset` (clears the session)
