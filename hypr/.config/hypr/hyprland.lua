-- =============================================================================
-- Hyprland 0.57+ - Configuración principal modular (Fedora 45 / Wayland / Nvidia)
-- =============================================================================

local home = os.getenv("HOME")
package.path = home .. "/.config/hypr/?.lua;" .. home .. "/.config/hypr/?/init.lua;" .. package.path

require("lua.env")
require("lua.monitors")
require("lua.appearance")
require("lua.animations")
require("lua.rules")
require("lua.keybinds")
require("lua.autostart")
