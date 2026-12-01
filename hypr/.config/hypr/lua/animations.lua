-- =============================================================================
-- Animaciones suaves estilo Cozy / Hyprland 0.57+
-- =============================================================================

hl.config({
    animations = {
        enabled = true,
    },
})

hl.curve("cozy",     { type = "bezier", points = { {0.22, 1.0}, {0.36, 1.0} } })
hl.curve("smoothIn", { type = "bezier", points = { {0.25, 1.0}, {0.50, 1.0} } })
hl.curve("liner",    { type = "bezier", points = { {1.0, 1.0},  {1.0, 1.0}  } })

hl.animation({ leaf = "global",     enabled = true, speed = 4, bezier = "cozy" })
hl.animation({ leaf = "windowsIn",  enabled = true, speed = 4, bezier = "cozy",     style = "popin 88%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "smoothIn", style = "popin 88%" })
hl.animation({ leaf = "windowsMove",enabled = true, speed = 4, bezier = "cozy",     style = "slide" })
hl.animation({ leaf = "border",     enabled = true, speed = 6, bezier = "cozy" })
hl.animation({ leaf = "borderangle",enabled = true, speed = 8, bezier = "liner" })
hl.animation({ leaf = "fade",       enabled = true, speed = 4, bezier = "smoothIn" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "cozy",     style = "slide" })
hl.animation({ leaf = "layers",     enabled = true, speed = 3, bezier = "cozy",     style = "fade" })
