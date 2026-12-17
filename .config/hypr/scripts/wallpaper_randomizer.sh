#!/bin/bash

WALLPAPERS_DIR=~/Wallpapers
SCRIPTS_DIR="$HOME/.config/hypr/scripts"

echo "Randomizing wallpaper"
random_wallpaper=$(find "$WALLPAPERS_DIR" -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \) | shuf -n 1)

if [[ -z $random_wallpaper ]]; then
    echo "No wallpapers found in $WALLPAPERS_DIR"
    exit 1
fi

bash "$SCRIPTS_DIR/wallpaper_changer.sh" "$random_wallpaper" || exit 1
bash "$SCRIPTS_DIR/pywal_wrapper.sh" -g "$random_wallpaper"
