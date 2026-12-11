#!/usr/bin/env zsh

sleep 2

WALLPAPER_DIR="$HOME/Pictures/Wallpaper"

if [[ ! -d "$WALLPAPER_DIR" ]]; then
    exit 1
fi

wallpapers=("${(@f)$(find "$WALLPAPER_DIR" -type f \
    \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \
       -o -iname '*.webp' -o -iname '*.bmp' \))}")

if (( ${#wallpapers[@]} == 0 )); then
    exit 1
fi

wall="${wallpapers[$(( RANDOM % ${#wallpapers[@]} + 1 ))]}"

hyprctl hyprpaper wallpaper ",$wall"
