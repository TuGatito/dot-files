-- =============================================================================
-- Autostart de sesión Hyprland 0.57+
-- =============================================================================

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")

    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("waybar")
    hl.exec_cmd("systemctl --user restart swaync.service")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("~/.local/bin/toggle-dock --start")

    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("hypridle")

    -- Restaurar último wallpaper si existe
    hl.exec_cmd('sleep 0.5 && if [ -f "$HOME/.cache/wallust/current_wallpaper" ]; then awww img "$(cat "$HOME/.cache/wallust/current_wallpaper")" --transition-type fade; fi')
end)
