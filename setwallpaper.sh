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

# Random wallpaper
wall="${wallpapers[$(( RANDOM % ${#wallpapers[@]} + 1 ))]}"

# Dynamic monitor detection -> dependency: jq
monitors=("${(@f)$(hyprctl monitors -j | jq -r '.[].name')}")

if (( ${#monitors[@]} == 0 )); then
    exit 1
fi

for monitor in "${monitors[@]}"; do
    hyprctl hyprpaper wallpaper "$monitor, $wall"
done
