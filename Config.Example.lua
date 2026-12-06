-- Copy this file into your config addon's TOC. Update the addon name if you renamed its folder.
setfenv(1, _G.SlackHacks)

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
  -- ensureCVar("cameraDistanceMaxZoomFactor", 2.6)
end
Self:RegisterEventHook("PLAYER_ENTERING_WORLD", onPlayerEnteringWorld)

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
