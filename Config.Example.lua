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

-- Legacy static mount presets. The legacy `mount()` action currently uses these
-- only for Slackwise; other users get Blizzard's random favorite instead.
-- Use mount journal IDs directly or names from SlackHacks' MOUNT_IDS table.
-- Choose mounts your characters have collected and can use.
-- MOUNTS_BY_USAGE = {
--   DEFAULT = {
--     GROUND = MOUNT_IDS["Swift Razzashi Raptor"],
--     FLYING = MOUNT_IDS["Ashes of Al'ar"],
--     WATER = MOUNT_IDS["Sea Turtle"],
--     GROUND_PASSENGER = MOUNT_IDS["Mekgineer's Chopper"],
--     FLYING_PASSENGER = MOUNT_IDS["Algarian Stormrider"],
--     GROUND_SHOWOFF = MOUNT_IDS["Swift Razzashi Raptor"],
--     FLYING_SHOWOFF = MOUNT_IDS["X-45 Heartbreaker"],
--   },
--   -- Class-specific tables replace DEFAULT rather than merging with it, so
--   -- include every usage key. Classes without a table use DEFAULT.
--   MAGE = {
--     GROUND = MOUNT_IDS["Swift Razzashi Raptor"],
--     FLYING = MOUNT_IDS["Ashes of Al'ar"],
--     WATER = MOUNT_IDS["Sea Turtle"],
--     GROUND_PASSENGER = MOUNT_IDS["Mekgineer's Chopper"],
--     FLYING_PASSENGER = MOUNT_IDS["Algarian Stormrider"],
--     GROUND_SHOWOFF = MOUNT_IDS["Swift Razzashi Raptor"],
--     FLYING_SHOWOFF = MOUNT_IDS["X-45 Heartbreaker"],
--   },
-- }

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
