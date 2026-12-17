#!/bin/bash

if (( $# == 0 )); then
    echo "Use either -g flag to generate palette from wallpaper path or -t to generate palette from theme"
    exit 1
fi

if ! command -v wal >/dev/null 2>&1; then
    echo "wal (pywal16) is not installed"
    exit 1
fi

echo "Generating color palette"
while getopts g:t: flag
do
    case "${flag}" in
        g) wal -n -s --cols16 lighten -i "${OPTARG}";;
        t) wal -n -s --theme "${OPTARG}";;
        *) exit 1;;
    esac
done

if command -v walogram >/dev/null 2>&1; then
    echo "Generating telegram palette"
    walogram -s -B
else
    echo "walogram not installed, skipping telegram palette"
fi

echo "Reloading kitty"
killall -SIGUSR1 kitty 2>/dev/null || true

echo "Reloading waybar"
bash "$HOME/.config/hypr/scripts/waybar_reload.sh"

echo "Reloading swaync"
swaync-client -rs || true
