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

### Useful helpers

The `setfenv(1, _G.SlackHacks)` line makes SlackHacks helpers and WoW globals available directly:

- `isRetail()`, `isForever()`, `isClassic()`, and `isRetailOrForever()` identify the current client.
- `getGameType()` returns `"RETAIL"`, `"FOREVER"`, `"CLASSIC"`, or `"UNKNOWN"`; `getClassName()` returns the player's class token, and `getSpecName()` returns an uppercase specialization name or `nil`.
- `ensureCVar(name, value)` sets a CVar only when its current value differs, returning `true` if it already matched. Check `GetCVar(name) ~= nil` before setting CVars that may be unsupported on a client.
- `bool2int(value)` converts a boolean to `1` or `0`; `ensureLogging()` enables combat logging if necessary.
- `multilineTrim(text)` removes surrounding whitespace and indentation from multiline macro text.

See [Config.Example.lua](./Config.Example.lua) for a commented client-specific CVar example.

## Static mounts

[Config.Example.lua](./Config.Example.lua) shows `MOUNTS_BY_USAGE` with a global `DEFAULT` set and optional class sets. Each set has an optional `DEFAULT` and an ordered `RULES` list. A rule is `{ conditions, mount }`; every condition must match. Mounts can be names, mount journal IDs, or values from a custom ID table. Names are looked up in SlackHacks' built-in `MOUNT_IDS` table first, then by exact localized name in the mount journal. The **General Mount** binding tries class rules in order, the class default, global rules in order, the global default, then a random favorite. Unusable or uncollected mounts are skipped; names not found in the journal are reported.

Define `MOUNTS_BY_SERVICE` with `auction`, `transmog`, `repair`, or `mail` values to use the corresponding utility-mount bindings. These values accept the same names or IDs as general mounts; if a configured mount is unavailable, the binding reports it instead of summoning a different mount. Static mounts are used when the Mounts module is disabled. Enabling the module replaces all static general and utility choices with its per-character settings and fallbacks. Rebind the former **Mount** action to **General Mount**, as the old action has been removed.

Conditions include `FLYABLE`, `SUBMERGED`, and `MODIFIER` booleans; `IN_GROUP` (`"any"`, `"party"`, `"raid"`, or `"none"`); `TRANSMOG`, the exact name of the active saved outfit; and `SPEC`, the uppercase localized specialization name returned by `getSpecName()` (for example, `"PROTECTION"` in English). If the specialization is unavailable, the rule does not match. The Mounts module's conditions are also supported:

| Key | Example | Meaning |
| --- | --- | --- |
| `flight` | `{ flyable = true, nonflyable = true }` | Selected flight states; use this or `FLYABLE`, not both. |
| `swimming` | `true` | The player is swimming. |
| `location` | `{ dungeon = true, raid = true }` | Delve, dungeon, raid, arena, or battleground. |
| `group` | `{ party = true, raid = true, allGuild = true }` | Party or raid; `allGuild` additionally requires all members in your guild. |
| `pvp` | `{ flagged = true, warmode = true }` | PvP flagged or War Mode enabled. |
| `weather` | `{ clear = true, rain = true, snow = true, sandstorm = true }` | Selected weather states when available. |
| `time` | `{ morning = true, midday = true, evening = true, night = true }` | Selected server-time periods. |
| `specializations` | `{ [101] = true }` | Selected specialization IDs. |
| `equipment` | `{ [10] = true }` | Selected equipment-set IDs. |
| `outfits` | `{ [20] = true }` | Selected transmog outfit IDs. |

Within a selection table, enabled values are alternatives; separate conditions must all match.

The previous `GROUND`, `FLYING`, and other usage-key format is no longer supported; convert existing static presets to ordered rules and defaults.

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
