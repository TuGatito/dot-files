# Changelog

Todos los cambios notables en este repositorio de dotfiles se documentarán en este archivo.

## [Unreleased]

### Mejora - Cursor con respiración en Kitty y reloj de 12 horas
- Actualizado `kitty.conf` con `font_size 13.5`, `font_features MapleMono-NF +liga +calt`, cursor `block` con respiración (`cursor_blink_interval 0.6 ease-in-out`), `cursor_trail 3`, `repaint_delay 10`, `sync_to_monitor yes` y `background_opacity 0.92`.
- Añadido `cursor_text_color` dinámico al template `colors-kitty.conf` de `wallust`.
- Cambiado el formato del reloj a **12 horas** (`%I:%M %p`) en Waybar y Hyprlock.

### Ajuste - Posición de monitores
- Intercambiadas las posiciones de los 2 monitores en `monitors.lua`: `DP-2` en `0x0` (izquierda) y `DP-1` en `1920x0` (derecha) a `1920x1080@60`. Confirmada distribución de teclado `latam` (Latinoamérica/México).

### Mejora - Módulo de Bluetooth en Waybar
- Añadido módulo `bluetooth` en `waybar/.config/waybar/config.jsonc` y `style.css` junto al módulo de redes (clic izquierdo abre `bluetoothctl` en Kitty, clic derecho activa/desactiva Bluetooth).

### Fix - Migración a `awww` (sucesor de `swww`)
- Actualizados `AGENTS.md`, `autostart.lua` y `~/.local/bin/set-wallpaper` para usar `awww-daemon` y `awww img` con transiciones animadas y auto-arranque del daemon si no está activo.

### Fix - Migración a Hyprland 0.57.2 (`hyprland.lua`)
- Migrada la configuración de Hyprland de `.conf` a **Lua nativo (`hyprland.lua` + `lua/*.lua`)**, requerido por **Hyprland 0.57.2** en Fedora 45.
- Eliminada la clave obsoleta `dwindle.pseudotile` en `appearance.lua` para compatibilidad limpia con Hyprland 0.57.2 (`hyprctl configerrors` vacío).
- Corregido inicio de `swaync` en `autostart.lua` usando `systemctl --user restart swaync.service` para evitar conflicto de doble instancia con systemd.
- Añadido el template `colors-hyprland.lua` en `wallust` para generar `~/.cache/wallust/colors-hyprland.lua`.
- Restauración automática del último wallpaper al iniciar Hyprland desde `autostart.lua`.

### Fase 6 - Wallust, Kitty, TUIs, Pywalfox y Scripts de Wallpaper
- Configurado `wallust.toml` y sus templates en `wallust/.config/wallust/templates/` para generar paletas en `~/.cache/wallust/` (Hyprland, Waybar, Rofi, Kitty, Btop, Cava, Starship) y `~/.cache/wal/colors.json` para **Pywalfox**.
- Configurado **Kitty** (`kitty.conf`) con `Maple Mono NF`, `cursor_trail`, padding, opacidad `0.90` e inclusión de colores de Wallust.
- Configuradas las apps TUI: **Btop** (`btop.conf`), **Cava** (`config`) y **Starship** (`starship.toml`).
- Creados los scripts `~/.local/bin/set-wallpaper` y `~/.local/bin/wallpaper-picker` para cambiar de fondo con `swww` + `wallust` y recargar todo en vivo.

### Fase 5 - Barra, Dock inteligente, SwayNC, Rofi y Lockscreen
- Configurada **Waybar** (`config.jsonc` y `style.css`) con diseño de píldoras flotantes en la parte superior y colores dinámicos desde `~/.cache/wallust/colors-waybar.css`.
- Configurado **nwg-dock-hyprland** (`style.css`) junto al script `~/.local/bin/toggle-dock` para auto-hide en el borde inferior o activación manual con `SUPER + A`.
- Configurados **SwayNC** (notificaciones y panel lateral), **Rofi** (`config.rasi` + `theme.rasi`), **Hyprlock** y **Hypridle** adaptados a `Maple Mono NF` y `wallust`.

### Fase 4 - Core de Hyprland (Nvidia + 2 Monitores + Animaciones + Juegos)
- Creado `hypr/.config/hypr/hyprland.conf` modular enlazando `env.conf`, `monitors.conf`, `appearance.conf`, `animations.conf`, `rules.conf`, `keybinds.conf` y `autostart.conf`.
- Configuradas variables de entorno para Nvidia RTX A2000 sobre Wayland y XWayland (`env.conf`).
- Configuradas curvas `bezier` suaves estilo *cozy*, bordes redondeados, sombras y *blur* leyendo colores de `~/.cache/wallust/colors-hyprland.conf`.
- Añadidas reglas `windowrulev2` para mantener flotantes, sin bordes, sin blur y sin animaciones a **Albion Online**, **Wakfu**, **Metin2** y juegos de **Steam**.

### Fase 3 - Atajos de teclado de Hyprland
- Creado `hypr/.config/hypr/keybinds.conf` con navegación por flechas (`SUPER + Flechas`), `SUPER + Space` para Rofi, `SUPER + L` para Hyprlock, controles de dock (`SUPER + A`), SwayNC (`SUPER + N`), selector de wallpaper (`SUPER + W`), portapapeles (`SUPER + C`), capturas (`SUPER + Shift + S`) y teclas multimedia.

### Fase 2 - Estructura inicial y reglas del proyecto
- Actualizado `AGENTS.md` para usar **Hyprland sobre Wayland** (tiling `dwindle` por defecto, reglas flotantes para juegos, recarga con `hyprctl reload`, colores dinámicos vía `wallust`).
- Creada la estructura modular compatible con **GNU Stow** (`hypr`, `waybar`, `nwg-dock-hyprland`, `rofi`, `swaync`, `kitty`, `wallust`, `starship`, `btop`, `cava`, `scripts`).
