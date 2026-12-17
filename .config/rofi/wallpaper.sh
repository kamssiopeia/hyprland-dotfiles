#!/bin/bash
CACHE_DIR=$HOME/.cache/rofi_wallpaper_picker
WALLPAPERS_DIR=$HOME/Wallpapers
SCRIPTS_DIR=$HOME/.config/hypr/scripts

rofi_cmd() {
	rofi -dmenu \
		-i \
		-p "Select wallpaper to change" \
		-theme "$HOME/.config/rofi/wallpaper/style"
}

mkdir -p "$CACHE_DIR"

list_wallpapers() {
    while IFS= read -r -d '' wallpaper; do
        relative_path=${wallpaper#"$WALLPAPERS_DIR"/}
        thumbnail="$CACHE_DIR/$relative_path"

        if [[ ! -f $thumbnail || $wallpaper -nt $thumbnail ]]; then
            mkdir -p "$(dirname "$thumbnail")"
            magick "$wallpaper" -thumbnail '320x180>' "$thumbnail"
        fi

        printf '%s\0icon\x1f%s\n' "$relative_path" "$thumbnail"
    done < <(find "$WALLPAPERS_DIR" -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \) -print0 | sort -z)
}

selected_wallpaper=$(list_wallpapers | rofi_cmd)

if [[ -z $selected_wallpaper ]]; then
    exit 1
fi

selected_wallpaper_path=$WALLPAPERS_DIR/$selected_wallpaper

bash "$SCRIPTS_DIR/wallpaper_changer.sh" "$selected_wallpaper_path" || exit 1
bash "$SCRIPTS_DIR/pywal_wrapper.sh" -g "$selected_wallpaper_path"
