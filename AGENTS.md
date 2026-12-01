# Reglas del proyecto

- Sistema: Fedora 45, GNOME, Wayland, Nvidia RTX A2000, 2 monitores.
- GNOME se mantiene instalado como respaldo, no lo toques ni lo desinstales.
- Estética: cozy, anime, colores que vienen del wallpaper. Nunca colores fijos neón.
- Window Manager: Hyprland sobre Wayland en modo tiling por defecto (`dwindle`).
- Juegos Albion Online, Wakfu, Metin2 y juegos de Steam siempre `float` (flotantes), sin bordes, sin sombras, sin blur y sin animaciones.
- Colores: nunca hardcodear. Todo debe leer de wallust en `~/.cache/wallust/`.
- Terminal: Kitty con Maple Mono NF, cursor con trail.
- Estructura del repo: módulos compatibles con GNU Stow (`stow -t ~ <modulo>`).
- Antes de cambiar archivos principales de Hyprland (`hyprland.conf`), haz backup `.bak` si ya existen en el sistema.
- Cada cambio debe poder probarse con `hyprctl reload` o cambiando wallpaper (`swww` + `wallust`).
- No instales cosas fuera de este repositorio (`~/Documentos/GitHub/dot-files`) sin preguntar.
