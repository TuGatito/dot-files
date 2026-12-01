-- =============================================================================
-- Configuración de Monitores (2 Pantallas)
-- =============================================================================
-- Ejecuta `hyprctl monitors` dentro de Hyprland para ver los nombres exactos
-- (ej. DP-1, HDMI-A-1) y ajustar posición, resolución y Hz.

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})

-- Ejemplo para fijar 2 monitores (descomenta y ajusta según `hyprctl monitors`):
-- hl.monitor({ output = "DP-1",     mode = "1920x1080@144", position = "0x0",    scale = 1 })
-- hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60",  position = "1920x0", scale = 1 })
