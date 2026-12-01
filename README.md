# Swing State

`/swst history` shows recent observed proc and meter history. Unavailable readings remain unknown.

[![MasterRed](https://img.shields.io/badge/MasterRed-Play%20smarter%20%7C%20Know%20more-DB353A?labelColor=141416)](https://github.com/masterred92) ![WoW: Forever](https://img.shields.io/badge/WoW%3A%20Forever-Interface%2016001-C8A165?labelColor=141416) ![Independent developer](https://img.shields.io/badge/Independent-Developer-E7E7EA?labelColor=141416)

**Track Weaponmaster sword procs and extra-swing chains.**

[Download on CurseForge](https://www.curseforge.com/wow/addons/swing-state) · [Explore MasterRed addons](https://github.com/masterred92)

## Quick start

1. Install the WoW: Forever version from CurseForge.
2. Enable the addon at character selection and enter the game on the appropriate class.
3. Type `/swst test` to preview the alert; see the slash commands below for configuration.

## Overview

Weaponmaster counter for Arms Warriors: flashes EXTRA SWING! on every sword proc, counts chained swings and your longest chain, tallies procs per weapon type, then the extra swings' share from the game's own damage meter.

Made for **WoW: Forever** (client 1.60.1, Interface 16001). It only shows for a Warrior; the colours and alert sound follow the talent tree you have the most points in.

## How the numbers work
- Weaponmaster gives a sword a 1-5% chance on each hit to swing again (axes and polearms get crit instead, maces and staves ignore armor).
- Every extra swing is counted. An extra swing within 0.4 sec of the last one is **chained**, and your **best chain** is kept per fight and per session.
- Each proc is tallied under the weapon type in your main hand. With an axe, polearm, mace or staff the box says what Weaponmaster gives that weapon instead.
- After combat: the extra swings' share of your damage and their average, from Blizzard's own damage meter, when the meter lists them on their own line.
- Extra swings are instant and can't be wasted, so there is no wasted count here. Learn mode (`/swst learn`) records what the client fires, so the spell ID and meter line can be checked in game.

Damage and healing numbers are never guessed: in combat the game keeps them secret from addons, so they are read from Blizzard's own meter once the fight ends. If a number can't be read, the box says so.

## Features
- EXTRA SWING! flash on every proc
- Chained swings and best chain per fight and session
- Per-weapon-type tally, with a note for non-sword weapons
- Extra swing share and average after every fight
- Learn mode for checking spell IDs and meter lines
- Fight and session counts, saved between sessions (`KennySwingStateDB`)
- Finds its own spell IDs: on the first proc it matches the real buff or cast by name and behaviour and saves it, so nothing needs setting up
- Idle fade, compact strip, click-through when locked, right-click quick menu
- The box icon is original art made for this addon by Kenny's team. Sounds and the in-game frame textures are Blizzard's.

## Slash commands
- `/swst` (or `/swingstate`): help
- `/swst test`: 10-second preview of the proc look
- `/swst lock` / `unlock`, `resetpos`, `scale 0.5-2`, `size <w> <h>`, `show` / `hide`
- `/swst sound every|spend|record|off`, `/swst soundfile theme|<name>`
- `/swst fade`, `compact`, `clickthrough`, `menu` (right-click the box for the same menu)
- `/swst meter`: what the damage meter shows for your last fight
- `/swst relearn`: forget the spell IDs the addon learned by itself (it finds them again on the next proc)
- `/swst learn`, `learn show`, `learn clear`: learn mode, records spell IDs, buffs and meter lines
- `/swst theme`, `debug`, `report`, `reset` (clears the session)

## Development
`tests/run.sh <path to wow-ui-source, forever branch>` runs `luac -p`, luacheck, the locale check, the mock-client tests and the checks against Blizzard's Forever API docs.

## License
MIT, see [LICENSE](LICENSE).

## More from MasterRed

- [Reckoning Checkoning](https://github.com/masterred92/ReckoningCheckoning)
- [Gale Count](https://github.com/masterred92/GaleCount)
- [Complete addon collection](https://github.com/masterred92)

Independent project; not affiliated with Blizzard Entertainment.
