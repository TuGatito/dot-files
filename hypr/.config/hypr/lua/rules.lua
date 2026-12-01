-- =============================================================================
-- Reglas de ventanas y capas (Juegos flotantes + Utilidades + Blur)
-- =============================================================================

local game_classes = {
    { name = "albion-class", match = { class = "^(Albion-Online|albion-online|Albion.*)$" } },
    { name = "albion-title", match = { title = "^(Albion Online.*)$" } },
    { name = "wakfu-class",  match = { class = "^(wakfu|Wakfu|zaap|Zaap|com\\.ankama\\..*)$" } },
    { name = "wakfu-title",  match = { title = "^(Wakfu.*)$" } },
    { name = "metin2-class", match = { class = "^(metin2.*|.*metin2.*)$" } },
    { name = "metin2-title", match = { title = "^(METIN2|Metin2.*)$" } },
    { name = "steam-games",  match = { class = "^(steam_app_.*)$" } },
}

for _, g in ipairs(game_classes) do
    hl.window_rule({
        name        = "game-" .. g.name,
        match       = g.match,
        float       = true,
        border_size = 0,
        rounding    = 0,
        no_shadow   = true,
        no_anim     = true,
    })
end

-- Apps y diálogos flotantes por comodidad
local floating_apps = {
    { name = "pavucontrol", match = { class = "^(pavucontrol|org\\.pulseaudio\\.pavucontrol)$" } },
    { name = "nm-editor",   match = { class = "^(nm-connection-editor)$" } },
    { name = "look-qt",     match = { class = "^(nwg-look|qt5ct|qt6ct)$" } },
    { name = "img-view",    match = { class = "^(imv|feh)$" } },
    { name = "portal-gtk",  match = { class = "^(xdg-desktop-portal-gtk)$" } },
}

for _, app in ipairs(floating_apps) do
    hl.window_rule({
        name  = "float-" .. app.name,
        match = app.match,
        float = true,
    })
end

hl.window_rule({
    name  = "firefox-pip",
    match = { title = "^(Picture-in-Picture|Imagen en imagen)$" },
    float = true,
    pin   = true,
})

hl.window_rule({
    name           = "suppress-maximize-events",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

-- Reglas de capas (Blur suave en barra, dock, launcher y notificaciones)
local blur_layers = {
    "waybar",
    "rofi",
    "swaync-control-center",
    "swaync-notification-window",
    "nwg-dock",
}

for _, ns in ipairs(blur_layers) do
    hl.layer_rule({
        name         = "blur-" .. ns,
        match        = { namespace = "^" .. ns .. "$" },
        blur         = true,
        ignore_alpha = 0,
    })
end
