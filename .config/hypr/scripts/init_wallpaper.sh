#!/bin/bash
CACHED_WALLPAPER="$HOME/.cache/wallpaper_changer/wallpaper"
SCRIPTS_DIR="$HOME/.config/hypr/scripts"

# Wait for hyprpaper to create its IPC socket
HYPRPAPER_SOCKET="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.hyprpaper.sock"
for _ in {1..50}; do
    [[ -S $HYPRPAPER_SOCKET ]] && break
    sleep 0.2
done

if [[ ! -S $HYPRPAPER_SOCKET ]]; then
    echo "hyprpaper is not running"
    exit 1
fi

if [[ -e "${HOME}/.cache/wal/colors.json" && -f "$CACHED_WALLPAPER" ]]; then
    echo "Palette found, loading recent wallpaper"

    recent_wallpaper_path=$(cat "$CACHED_WALLPAPER")

    bash "$SCRIPTS_DIR/wallpaper_changer.sh" "$recent_wallpaper_path"
else
    echo "Palette not found, randomizing wallpaper"

    bash "$SCRIPTS_DIR/wallpaper_randomizer.sh"
fi
