# SlackHacks Config

This addon is a code-defined configuration layer for [SlackHacks](https://github.com/Slackwise/SlackHacks). Use it to keep personal SlackHacks settings, client-variable preferences, and keybinding presets in a separate repository that you can edit and version independently of SlackHacks.

## Install

1. Install and enable SlackHacks.
2. Clone this repository into your WoW `Interface/AddOns` folder, keeping the addon folder named `SlackHacks_Config`.
3. Edit `Config.lua` to define your settings. This is the only Lua file loaded by `SlackHacks_Config.toc`.
4. Restart WoW or reload the UI.

The addon's TOC declares SlackHacks as a dependency, so SlackHacks loads before this config addon. `Config.Example.lua` is a reference template; it is not loaded automatically.

## Define config overrides

In `Config.lua`, `STATIC_CONFIG` has optional `global` and `profile` tables. SlackHacks merges these values into its saved settings when this addon loads. Nested tables are merged, and values you specify override saved values; values you omit are left unchanged.

```lua
local STATIC_CONFIG = {
  global = {
    logs = {
      logPurgeEnabled = true,
    },
  },
  profile = {
    controls = {
      maximumCameraZoom = true,
    },
  },
}
```

Keep the existing `ADDON_LOADED` hook in `Config.lua`, updating its addon name if you rename the addon folder:

```lua
local function onAddonLoaded(eventName, loadedAddonName)
  if loadedAddonName ~= "SlackHacks_Config" then return end
  Self:ApplyConfig(STATIC_CONFIG)
end
Self:RegisterEventHook("ADDON_LOADED", onAddonLoaded)
```

## Add event hooks and client variables

Register callbacks with `Self:RegisterEventHook(eventName, callback)`. Each callback receives the event name followed by the game's event arguments. For example, use `PLAYER_ENTERING_WORLD` for client preferences you want applied when entering the world:

```lua
local function onPlayerEnteringWorld(eventName, isLogin, isReload)
  ensureCVar("cameraDistanceMaxZoomFactor", 2.6)
end
Self:RegisterEventHook("PLAYER_ENTERING_WORLD", onPlayerEnteringWorld)
```

You can register additional callbacks for other game events in `Config.lua`. Keep handlers lightweight, especially for events that fire frequently.

## Add static bindings

To enable static keybinding presets, define a `BINDINGS` table in `Config.lua`. Binding types are available through `BT`; presets can be organized by game, class, and specialization:

```lua
BINDINGS = {
  GLOBAL = {
    { "ALT-CTRL-END", "SLACKHACKS_RELOADUI", BT.COMMAND },
  },
  RETAIL = {
    MAGE = {
      CLASS = {},
      ARCANE = {},
    },
  },
}
```

Use the `/slack bind` command or the **Load Keybindings** action to apply configured presets. SlackHacks also reapplies presets after specialization changes. Applying presets loads default bindings, changes the configured bindings, and saves them, so back up your bindings before enabling this feature.
