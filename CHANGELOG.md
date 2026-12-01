# Changelog

Todos los cambios notables en este repositorio de dotfiles se documentarán en este archivo.

## [Unreleased]

### Fase 3 - Atajos de teclado de Hyprland
- Creado `hypr/.config/hypr/keybinds.conf` con navegación por flechas (`SUPER + Flechas`), `SUPER + Space` para Rofi, `SUPER + L` para Hyprlock, controles de dock (`SUPER + A`), SwayNC (`SUPER + N`), selector de wallpaper (`SUPER + W`), portapapeles (`SUPER + C`), capturas (`SUPER + Shift + S`) y teclas multimedia.

### Fase 2 - Estructura inicial y reglas del proyecto
- Actualizado `AGENTS.md` para usar **Hyprland sobre Wayland** (tiling `dwindle` por defecto, reglas flotantes para juegos, recarga con `hyprctl reload`, colores dinámicos vía `wallust`).
- Creada la estructura modular compatible con **GNU Stow** (`hypr`, `waybar`, `nwg-dock-hyprland`, `rofi`, `swaync`, `kitty`, `wallust`, `starship`, `btop`, `cava`, `scripts`).
