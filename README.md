# Leviathan

Windowed client-style UI library for Roblox script executors. Dark panels, one accent color, a sidebar that spawns draggable category windows, and modules that unfold their settings in place.

```lua
local Leviathan = loadstring(game:HttpGet("https://raw.githubusercontent.com/SyncUnofficial/Leviathan/main/source.lua"))()
```

Run `showcase.lua` to see every element in one menu.

## Window

```lua
local UI = Leviathan.Window({
	title = "Leviathan B4",
	icon = "waves",
	accent = Color3.fromRGB(0, 221, 227),
	keybind = Enum.KeyCode.RightShift,
	watermarkText = "Leviathan client V7.6",
	watermarkServer = "sync.gg",
	watermark = true,
})
```

Everything is optional. The keybind toggles the whole menu. The watermark shows the text, live FPS, ping and the server tag; pass `watermarkStats = false` to freeze it or `UI.SetWatermark({ "one", "two" })` to take it over.

Window methods: `UI.Category`, `UI.ToggleMenu`, `UI.SetMenuVisible`, `UI.SetWatermark`, `UI.SetWatermarkVisible`, `UI.SetAccent`, `UI.SaveConfig`, `UI.LoadConfig`, `UI.ListConfigs`, `UI.Destroy`.

## Categories

```lua
local Combat = UI.Category("Combat", { icon = "swords" })
```

Each category is a row in the sidebar and its own floating window. Clicking the row flies the window out from the sidebar; clicking again folds it back. Windows drag by the header, collapse with the chevron, and remember where you left them. The star in the header filters the window down to favorited modules.

Icons are Lucide names (same set Rayfield uses) or raw asset ids.

## Modules

```lua
local Aura = Combat.Module("KillAura", {
	flag = "killaura",
	default = false,
	callback = function(on) print("killaura", on) end,
	bindMode = "Toggle",
})
```

A module is one row. Clicking it unfolds the settings, which always start with an Enable toggle wired to the callback. The three dots reveal a keybind row bound to that toggle, "Toggle" or "Hold" mode via bindMode. The star marks it as a favorite.

Module methods: `SetEnabled`, `GetEnabled`, `SetExpanded`.

## Elements

All elements go on a module and share the same options: `text`, `flag`, `callback`, plus the ones below.

```lua
Aura.Toggle({ text = "Through walls", default = false })
Aura.Slider({ text = "Range", min = 3, max = 6, default = 5.9, step = 0.1, suffix = "" })
Aura.RangeSlider({ text = "FOV range", min = 1, max = 180, defaultMin = 1, defaultMax = 27, step = 0.1 })
Aura.Dropdown({ text = "Priority", options = { "Distance", "Health", "Angle" }, default = "Angle" })
Aura.MultiDropdown({ text = "Blocks", options = { "A", "B", "C" }, default = { "A" } })
Aura.ColorSlider({ text = "ESP color", default = Color3.fromRGB(0, 255, 0) })
Aura.Keybind({ text = "Bind", default = Enum.KeyCode.R, mode = "Toggle" })
Aura.Button({ text = "Reset", callback = function() end })
Aura.Textbox({ placeholder = "Name", default = "" })
```

Every element except `Button` returns `Set` and `Get`. Callbacks receive the new value (`RangeSlider` gets min and max, `Keybind` gets state and key).

## Flags and configs

Anything with a `flag` lands in `Leviathan.Flags` and is saved by the config system:

```lua
UI.SaveConfig("legit")
UI.LoadConfig("legit")
```

Configs are JSON files in `Leviathan/configs`. Loading a config pushes values back through every element, callbacks included. The built-in Settings window (gear at the bottom of the sidebar) has the menu keybind, accent color, watermark toggle and config save/load. The power icon next to the gear unloads the menu.

## Search

The circle at the top center opens the search bar. Typing filters every open window down to matching modules with their settings expanded; windows with no match collapse to their header. Escape or clearing the box puts everything back.
