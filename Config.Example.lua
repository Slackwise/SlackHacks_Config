-- Copy this file into your config addon's TOC. Update the addon name if you renamed its folder.
-- SlackHacks helpers and WoW globals are available directly in this namespace.
setfenv(1, _G.SlackHacks)

-- Useful SlackHacks helpers:
-- isRetail(), isForever(), isClassic(): identify the current WoW client.
-- isRetailOrForever(): true for either client with the modern Retail UI.
-- getGameType(): "RETAIL", "FOREVER", "CLASSIC", or "UNKNOWN".
-- getClassName(): the player's class token, e.g. "MAGE".
-- getSpecName(): the uppercase specialization name, or nil if unavailable.
-- ensureCVar(name, value): set a CVar only if it differs; returns true if it was already set.
-- bool2int(value): convert a boolean to 1 or 0 for CVars.
-- ensureLogging(): enable combat logging if it is not already enabled.
-- multilineTrim(text): remove surrounding whitespace and indentation from multiline macro text.

local CONFIG_ADDON_NAME = "SlackHacks_Config"

local STATIC_CONFIG = {
  global = {
    -- logs = { logPurgeEnabled = true },
  },
  profile = {
    -- controls = { maximumCameraZoom = true },
  },
}

--- Apply saved global/profile overrides once this config addon has loaded.
---@param eventName string Event name.
---@param loadedAddonName string Name of the addon that loaded.
local function onAddonLoaded(eventName, loadedAddonName)
  if loadedAddonName ~= CONFIG_ADDON_NAME then return end
  Self:ApplyConfig(STATIC_CONFIG)
end
Self:RegisterEventHook("ADDON_LOADED", onAddonLoaded)

--- Apply client preferences whenever the player enters the world.
---@param eventName string Event name.
---@param isLogin boolean Whether this is a login.
---@param isReload boolean Whether this is a UI reload.
local function onPlayerEnteringWorld(eventName, isLogin, isReload)
  -- Only use a CVar on clients that support it. Uncomment and adapt this example:
  -- if isRetail() and GetCVar("nameplateSimplifiedScale") ~= nil then
  --   ensureCVar("nameplateSimplifiedScale", 0.5)
  -- end
end
Self:RegisterEventHook("PLAYER_ENTERING_WORLD", onPlayerEnteringWorld)

-- Static presets for the "General Mount" binding. Rules are checked top to bottom;
-- all conditions in a rule must match. Use mount names or journal IDs.
-- Optionally maintain your own mount ID list:
-- local MY_MOUNTS = {
--   ["Algarian Stormrider"] = 1792,
--   ["Sea Turtle"] = 312,
-- }
-- MOUNTS_BY_USAGE = {
--   DEFAULT = {
--     DEFAULT = "Swift Razzashi Raptor",
--     RULES = {
--       { { FLYABLE = true }, "Ashes of Al'ar" },
--     },
--   },
--   PALADIN = {
--     DEFAULT = "Chaos-Forged Gryphon",
--     RULES = {
--       { { SPEC = "PROTECTION", TRANSMOG = "Green" }, "Swift Razzashi Raptor" },
--       { { TRANSMOG = "Green", FLYABLE = false }, "Swift Razzashi Raptor" },
--       { { IN_GROUP = "any" }, MY_MOUNTS["Algarian Stormrider"] },
--       { { SUBMERGED = true, MODIFIER = false }, 312 },
--       { { time = { night = true } }, "Ashes of Al'ar" },
--     },
--   },
-- }
-- Order: class rules, class default, global rules, global default, random favorite.
-- TRANSMOG matches the active saved outfit's exact name. IN_GROUP accepts
-- "any", "party", "raid", or "none"; FLYABLE, SUBMERGED, and MODIFIER are booleans.
-- SPEC matches the uppercase localized specialization name returned by getSpecName().
-- The Mounts module's condition tables also work; see the README for their keys.

-- Static service mounts used by their corresponding bindings:
-- MOUNTS_BY_SERVICE = {
--   auction = "Trader's Gilded Brutosaur",
--   transmog = "Grizzly Hills Packmaster",
--   repair = "Traveler's Tundra Mammoth",
--   mail = 2265,
-- }
-- When the Mounts module is enabled, its settings replace all static mount presets.

-- Define this table to enable binding presets. Keep it unset if you do not want
-- SlackHacks to apply static bindings automatically on specialization changes.
-- BINDINGS = {
--   GLOBAL = {
--     { "ALT-CTRL-END", "SLACKHACKS_RELOADUI", BT.COMMAND },
--   },
--   RETAIL = {
--     MAGE = {
--       CLASS = {},
--       ARCANE = {},
--     },
--   },
-- }
