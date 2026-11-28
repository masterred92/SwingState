-- Swing State: extra swings, chains, the per-weapon tally, and the note shown with a non-sword weapon.
package.path = "./tests/?.lua;" .. package.path
local M = require("mock_wow")
M.install()
require("mock_spec").install(M)
local check = M.check
M.class = "WARRIOR"; M.className = "Warrior"; M.trees = { { 26, "Arms", 31 } }
M.items[16] = 1001; M.itemInfo[1001] = { 2, 8 } -- two-handed sword
M.readable()
local ns = M.loadAddon(".", "SwingState"); local E, S = ns.E, ns.SPEC
M.fire("PLAYER_LOGIN")
check(S.main == "Two-Handed Sword" and S.mainBonus == "swing", "main hand read: two-handed sword")
M.combatStart()
M.cast(1257049); M.advance(0.2); M.cast(1257049); M.advance(0.2); M.cast(1257049)
M.advance(5); M.cast(1257049)
check(E.fight.gained == 4 and E.fight.chained == 2 and E.fight.chain == 3, "4 extra swings, 2 chained, best chain 3")
check(E.Session().byType["Two-Handed Sword"] == 4, "tallied under the sword")
M.combatEnd({ { 1257049, 900 } }, 3000)
check(E.lastFight.groups.swing == 900 and E.lastFight.avg == 225, "extra swing meter line and average")
M.items[16] = 1002; M.itemInfo[1002] = { 2, 1 }; M.fire("PLAYER_EQUIPMENT_CHANGED", 16)
check(S.FightLine(E):find("crit", 1, true), "two-handed axe: note that Weaponmaster gives crit")
M.done("test_SwingState")
