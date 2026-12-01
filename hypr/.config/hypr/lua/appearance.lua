-- =============================================================================
-- Apariencia Cozy + Colores dinámicos desde Wallust
-- =============================================================================

local home = os.getenv("HOME")
local ok, colors = pcall(dofile, home .. "/.cache/wallust/colors-hyprland.lua")
if not ok or type(colors) ~= "table" then
    colors = {
        background = "0xee1e1e2e",
        foreground = "0xffcdd6f4",
        color4     = "0xff89b4fa",
        color6     = "0xff94e2d5",
    }
end

hl.config({
    general = {
        gaps_in  = 6,
        gaps_out = 12,
        border_size = 2,

        col = {
            active_border   = { colors = { colors.color4, colors.color6 }, angle = 45 },
            inactive_border = colors.background,
        },

        resize_on_border = true,
        allow_tearing    = true,
        layout           = "dwindle",
    },

    decoration = {
        rounding       = 12,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 0.96,

        shadow = {
            enabled      = true,
            range        = 16,
            render_power = 3,
            color        = 0x44000000,
        },

        blur = {
            enabled           = true,
            size              = 5,
            passes            = 2,
            new_optimizations = true,
            xray              = false,
            ignore_opacity    = true,
        },
    },

    dwindle = {
        pseudotile     = true,
        preserve_split = true,
        smart_split    = false,
    },

    xwayland = {
        force_zero_scaling = true,
    },

    input = {
        kb_layout    = "latam",
        follow_mouse = 1,
        sensitivity  = 0,
        touchpad = {
            natural_scroll = true,
        },
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
        disable_splash_rendering = true,
        vrr                     = 1,
    },
})
