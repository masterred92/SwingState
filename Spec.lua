-- Swing State: Weaponmaster extra-swing counter for Arms Warriors on WoW: Forever. Written from scratch (MIT).
--
-- Forever's talent (wowforeverbuilder, client text): Weaponmaster gives each weapon its own bonus. Sword: successful
-- melee attacks have a 1-5% chance to trigger an extra attack. Axe/Polearm: +1-5% crit. Mace/Staff: ignore 3-15% armor.
-- Client data (wago.tools db2, build 1.60.1.71037): Weaponmaster 12281 triggers 1257049 "Sword Specialization", an
-- extra-attacks effect: the same shape as Windfury's proc spell that Gale Count counts. Learn mode (/swst learn)
-- records what the client really fires, so the spell ID and meter line can be confirmed in game.
--
-- What it counts: extra swings, chained swings (an extra swing that procs another), the longest chain, and which
-- weapon type you held for each proc. A non-sword main hand gets a note instead (its bonus is crit or armor, not swings).
local _, ns = ...
local L = ns.Core.L
local S = {}
ns.SPEC = S

S.id, S.title, S.class, S.specSkillLine = "SwingState", "Swing State", "WARRIOR", 26
S.global, S.db = "KennySwingState", "KennySwingStateDB"
S.slash = { "/swst", "/swingstate" }
S.frameIcon = "Interface\\Icons\\Ability_MeleeDamage"
S.PROC = { 1257049 }
S.proc = { casts = S.PROC, instant = true, learnCast = "name", castNames = { ["Sword Specialization"] = true, ["Weaponmaster"] = true } }
S.events = { "PLAYER_EQUIPMENT_CHANGED" }
S.counters = { "chained", "chain" }
S.meter = { type = "damage", main = "swing", avgOf = "gained", mainName = L["Extra swings"],
  groups = { { key = "swing", label = L["Extra swings"], ids = S.PROC } } }
S.text = { up = L["EXTRA SWING!"], spent = L["EXTRA SWING!"], wasted = L["EXTRA SWING!"], waiting = L["Waiting for Weaponmaster..."],
  gainedL = L["extra swings"], spentL = L["chained"], classOnly = L["this box only shows on a Warrior."],
  noLine = L["No extra-swing meter line: counting procs only."] }
S.sounds = { rend = 568003, shout = 568028, thunder = 569222 }
S.theme = { frame = "B08455", title = "F2DDC0", accent = "C0392B", bg = { 0.06, 0.03, 0.02 }, sound = 568003, order = { 26, 256, 257 },
  trees = { [26] = { accent = "C0392B", sound = 568003 }, [256] = { accent = "FF5A1F", sound = 568812 },
            [257] = { accent = "A0A8B8", sound = 569222 } } }

-- Weapon subclass IDs (ItemSubClass for class 2, Weapon) and what Weaponmaster gives each.
S.WEAPONS = { [0] = { L["One-Handed Axe"], "crit" }, [1] = { L["Two-Handed Axe"], "crit" }, [6] = { L["Polearm"], "crit" },
  [4] = { L["One-Handed Mace"], "armor" }, [5] = { L["Two-Handed Mace"], "armor" }, [10] = { L["Staff"], "armor" },
  [7] = { L["One-Handed Sword"], "swing" }, [8] = { L["Two-Handed Sword"], "swing" } }
S.CHAIN_SECONDS = 0.4

-- Weapon type in a slot (16 main hand, 17 off hand): name and Weaponmaster bonus, or nil.
function S.Weapon(slot)
  if not (GetInventoryItemID and C_Item and C_Item.GetItemInfoInstant) then return nil end
  local ok, id = pcall(GetInventoryItemID, "player", slot)
  if not ok or not id or ns.Compat.IsSecret(id) then return nil end
  local ok2, _, _, _, _, _, classID, subID = pcall(C_Item.GetItemInfoInstant, id)
  if not ok2 or classID ~= 2 then return nil end
  local w = S.WEAPONS[subID]
  return w and w[1] or L["Other weapon"], w and w[2] or "none"
end

local lastProc, chain = nil, 0
S.main, S.mainBonus = nil, nil
function S.UpdateWeapon() S.main, S.mainBonus = S.Weapon(16) end
function S.OnLogin() S.UpdateWeapon() end
function S.OnEvent(E) S.UpdateWeapon(); if ns.UI then ns.UI.Refresh() end; return E end
function S.OnFightStart() lastProc, chain = nil, 0 end

function S.OnProcCast(E)
  local t = ns.Compat.Clock()
  E.Gain(1, "cast")
  E.BumpType(S.main or L["Unknown weapon"])
  if lastProc and t - lastProc <= S.CHAIN_SECONDS then
    chain = chain + 1
    E.Bump("chained")
  else chain = 1 end
  lastProc = t
  if chain > (E.fight.chain or 0) then E.fight.chain = chain end
  local s = E.Session()
  if s and chain > (s.chain or 0) then s.chain = chain end
end

function S.CountText(_, t) return tostring(t.gained or 0) end
function S.CountsLine(_, t)
  return ("%d %s, %d %s, %s %d"):format(t.gained or 0, L["swings"], t.chained or 0, L["chained"], L["chain"], t.chain or 0)
end

function S.FightLine(E)
  if S.main and S.mainBonus ~= "swing" then
    return ("|cffff8040%s:|r %s"):format(S.main, S.mainBonus == "crit" and L["crit, not swings"]
      or L["armor, not swings"])
  end
  local s = E.Session()
  local parts = {}
  for name, n in pairs(s and s.byType or {}) do parts[#parts + 1] = { name, n } end
  table.sort(parts, function(a, b) return a[2] == b[2] and a[1] < b[1] or a[2] > b[2] end)
  local shown = {}
  for i = 1, math.min(2, #parts) do shown[i] = ("%s %d"):format(parts[i][1], parts[i][2]) end
  return ("|cffffd100%s:|r %s"):format(L["By weapon"], #shown > 0 and table.concat(shown, ", ") or (S.main or "-"))
end
function S.StateLines() return { "main hand: " .. tostring(S.main) .. " (" .. tostring(S.mainBonus) .. ")" } end
