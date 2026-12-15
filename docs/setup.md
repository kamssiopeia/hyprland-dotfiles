# Manual setup

Steps needed after a fresh install on any distribution. Distribution specific steps: [fedora.md](fedora.md).

## Hyprland does not start (first start)
1. Put some wallpaper in `~/Wallpapers`.
2. Generate the palette:
   ```
   sh ~/.config/hypr/scripts/pywal_wrapper.sh -g ~/Wallpapers/<file>
   ```
3. Start Hyprland. From now on `init_wallpaper.sh` keeps the palette up to date on each start.

Why: `hyprland.lua` loads `~/.cache/wal/colors-hyprland.lua`, which does not exist on a fresh system.

## Icons, cursor and dark mode in GTK apps
Do it once, then restart applications (e.g. `nemo -q`) and log out and in.
Read the current value of any key with `gsettings get <schema> <key>`, e.g.
`gsettings get org.gnome.desktop.interface icon-theme`.

1. Icons (check the exact name with `ls /usr/share/icons | grep -i papirus`):
   ```
   gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark'
   ```
2. Cursor (check the exact name with `ls /usr/share/icons | grep -i breeze`). Be careful, `/usr/share/icons` holds both
   icon themes and cursor themes, so not every match is a cursor (here `breeze_cursors` and `Breeze_Light` are cursors,
   `breeze` and `breeze-dark` are icons):
   ```
   gsettings set org.gnome.desktop.interface cursor-theme 'Breeze_Light'
   ```
3. Dark mode (Chromium and others), the value should be `'prefer-dark'`:
   ```
   gsettings set org.gnome.desktop.interface color-scheme prefer-dark
   ```
4. Make sure `xdg-desktop-portal-gtk` is installed (dark mode in Chromium needs it).

Why: `hyprland.lua` sets `GTK_THEME`, `QT_QPA_PLATFORMTHEME` and `XCURSOR_THEME` with `hl.env`, but icons and the GTK cursor
are read from `gsettings`, which is not in the repo. `gsettings` has priority over `~/.config/gtk-3.0/settings.ini`.
`nwg-look` writes the same keys with a GUI. They are shared with GNOME if it is installed side by side.
