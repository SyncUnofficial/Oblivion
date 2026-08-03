local Leviathan = loadstring(game:HttpGet("https://raw.githubusercontent.com/SyncUnofficial/Leviathan/main/source.lua"))()

local UI = Leviathan.Window({
	title = "Leviathan B4",
	icon = "waves",
	accent = Color3.fromRGB(0, 190, 196),
	keybind = Enum.KeyCode.RightShift,
	watermarkText = "Leviathan client V7.6",
	watermarkServer = "sync.gg",
})

local function log(...)
	print("[Leviathan]", ...)
end

local Combat = UI.Category("Combat", { icon = "swords" })

local Aura = Combat.Module("KillAura", {
	flag = "aura_enabled",
	default = true,
	callback = function(on) log("KillAura", on) end,
})
Aura.Toggle({ text = "Through walls", flag = "aura_walls", callback = function(v) log("walls", v) end })
Aura.Slider({ text = "Range", min = 3, max = 6, default = 5.9, step = 0.1, flag = "aura_range", callback = function(v) log("range", v) end })
Aura.Slider({ text = "CPS", min = 1, max = 20, default = 12, flag = "aura_cps" })
Aura.Dropdown({ text = "Priority", options = { "Distance", "Health", "Angle", "Random" }, default = "Angle", flag = "aura_priority", callback = function(v) log("priority", v) end })
Aura.Keybind({ text = "Toggle bind", default = Enum.KeyCode.R, mode = "Toggle", callback = function() Aura.SetEnabled(not Aura.GetEnabled()) end })

local Aim = Combat.Module("AimAssist", { flag = "aim_enabled" })
Aim.Slider({ text = "Strength", min = 0, max = 100, default = 100, step = 0.5, flag = "aim_strength", suffix = "%" })
Aim.RangeSlider({ text = "FOV range", min = 1, max = 180, defaultMin = 1, defaultMax = 30, step = 0.1, flag = "aim_fov", callback = function(lo, hi) log("fov", lo, hi) end })
Aim.Toggle({ text = "Team check", default = true, flag = "aim_team" })

Combat.Module("Reach", { flag = "reach" }).Slider({ text = "Distance", min = 3, max = 6, default = 3.2, step = 0.1 })
Combat.Module("TriggerBot", { flag = "trigger" }).Slider({ text = "Delay", min = 0, max = 500, default = 120, suffix = "ms" })
Combat.Module("AntiBot", { flag = "antibot" })

local Render = UI.Category("Render", { icon = "monitor" })

local ESP = Render.Module("ESP", { flag = "esp" })
ESP.Toggle({ text = "Box", flag = "esp_box", default = true })
ESP.Toggle({ text = "Health bar", flag = "esp_health" })
ESP.Toggle({ text = "Name tags", flag = "esp_names", default = true })
ESP.Slider({ text = "Max distance", min = 16, max = 256, default = 128, flag = "esp_dist" })
ESP.ColorSlider({ text = "Color", default = Color3.fromRGB(0, 255, 0), flag = "esp_color", callback = function(c) log("esp color", c) end })

local Tracers = Render.Module("Tracers", { flag = "tracers" })
Tracers.Dropdown({ text = "Target", options = { "Players", "Mobs", "Both" }, default = "Both" })
Tracers.Dropdown({ text = "Style", options = { "Line", "Beam" }, default = "Beam" })
Tracers.Slider({ text = "Thickness", min = 1, max = 10, default = 5, step = 0.1 })
Tracers.ColorSlider({ text = "Color", default = Color3.fromRGB(240, 0, 255), flag = "tracer_color" })

local Chams = Render.Module("Chams", { flag = "chams" })
Chams.Dropdown({ text = "Mode", options = { "Normal", "Wireframe", "Flat" }, default = "Wireframe" })
Chams.ColorSlider({ text = "Player", default = Color3.fromRGB(4, 0, 255) })
Chams.ColorSlider({ text = "Enemy", default = Color3.fromRGB(255, 0, 0) })

local Utility = UI.Category("Utility", { icon = "wrench" })

local Scaffold = Utility.Module("Scaffold", { flag = "scaffold" })
Scaffold.Toggle({ text = "Tower", default = true, flag = "scaffold_tower" })
Scaffold.Slider({ text = "Place delay", min = 0, max = 1000, default = 500, suffix = "ms" })
Scaffold.Dropdown({ text = "Rotation", options = { "None", "Backwards", "Down" }, default = "None" })

local Armor = Utility.Module("AutoArmor", { flag = "armor" })
Armor.Toggle({ text = "Open inventory", default = true })
Armor.MultiDropdown({ text = "Priority", options = { "Helmet", "Chestplate", "Leggings", "Boots" }, default = { "Helmet", "Chestplate" }, callback = function(list) log("armor", table.concat(list, ",")) end })

local Macro = Utility.Module("Macro", { flag = "macro" })
Macro.Textbox({ placeholder = "Command", default = "", flag = "macro_cmd", callback = function(t, enter) log("cmd", t, enter) end })
Macro.Keybind({ text = "Run key", default = Enum.KeyCode.G, mode = "Hold" })
Macro.Button({ text = "Run now", callback = function() log("macro run", UI.Flags.macro_cmd) end })

Utility.Module("Fly", { flag = "fly" }).Slider({ text = "Speed", min = 1, max = 10, default = 2, step = 0.1 })
Utility.Module("NoFall", { flag = "nofall" })

local World = UI.Category("World", { icon = "globe" })
World.Module("AutoTool", { flag = "autotool" })
World.Module("SafeWalk", { flag = "safewalk" })
World.Module("Sprint", { flag = "sprint", default = true })

UI.Category("Friends", { icon = "users" })
UI.Category("Profiles", { icon = "user" })
UI.Category("Macros", { icon = "keyboard" })

Combat.Open()
Render.Open()

log("loaded. RightShift toggles the menu. Click the search circle up top. Star a module then click the header star to filter.")
