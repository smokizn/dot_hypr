
-- Internal stuff --
require("hyprlua.lib")
require("hyprlua.services")
-- Environment variables --
require("hyprlua.env")
if is_file_exists(HOME .. "/.config/hypr/custom/env.lua") then
    require("custom.env")
end
-- default configs--
require("hyprlua.execs")
require("hyprlua.general")
require("hyprlua.rules")
require("hyprlua.colors")
require("hyprlua.keybinds")

-- custom configs--
if is_file_exists(HOME .. "/.config/hypr/custom/execs.lua") then
    require("custom.execs")
end

if is_file_exists(HOME .. "/.config/hypr/custom/general.lua") then
    require("custom.general")
end

if is_file_exists(HOME .. "/.config/hypr/custom/rules.lua") then
    require("custom.rules")
end

if is_file_exists(HOME .. "/.config/hypr/custom/keybinds.lua") then
    require("custom.keybinds")
end

-- Animations
if is_file_exists(HOME .. "/.config/hypr/hyprlua/animations.lua") then
    require("hyprlua.animations")
end

-- Workspaces / monitors
if is_file_exists(HOME .. "/.config/hypr/workspaces.lua") then
    require("workspaces")
end

if is_file_exists(HOME .. "/.config/hypr/monitors.lua") then
    require("monitors")
end

-- Shell overrides
require("hyprlua.shellOverrides.main")
