# Fedora 44

Steps for Fedora only. Steps needed on every system are in [setup.md](setup.md).
Packages with the same name in `dnf` and `pacman` are not listed, install them as in the main README.
Everything here is done manually, outside of the repo, to keep dotfiles Arch-oriented.

Differences from the Arch package list:

| Arch | Fedora |
|---|---|
| `rofi-lbonn-wayland-git` | `rofi` |
| `hyprland`, `hyprpaper` | [COPR](#hyprland-copr) |
| `python-pywal16` | [`pipx`](#pywal16-pipx) |
| `walogram-git` | not installed yet (TODO) |
| `satty` | [`cargo`](#satty-cargo) |
| `nerd-fonts` | [manual](#nerd-fonts-manual) |
| `dracula` (GTK theme) | [manual](#dracula-gtk-theme-manual) |
| `breeze` (cursor) | `breeze-cursor-theme` |

## Hyprland (COPR)
1. Enable the repo and install:
   ```
   sudo dnf copr enable ashbuk/Hyprland-Fedora
   sudo dnf install hyprland hyprpaper
   ```

Why: `hyprland` is not in the Fedora repos. `hyprpaper` is in the same COPR, but is not pulled in by `hyprland`.
COPR is a third-party repo, its packages are not reviewed by Fedora.

## pywal16 (pipx)
1. Install:
   ```
   pipx install pywal16
   ```
2. `walogram`: `pipx install walogram` did not work (TODO). Without it `pywal_wrapper.sh` skips the Telegram palette.

## satty (cargo)
1. Install build dependencies:
   ```
   sudo dnf install rust cargo gcc pkg-config gtk4-devel libadwaita-devel libepoxy-devel fontconfig-devel
   ```
2. Install satty to `~/.local/bin`:
   ```
   cargo install satty --locked --root ~/.local
   ```
3. Update later with the same command plus `--force`.
4. Build error `The system library 'xxx' ... was not found`: install the missing `xxx-devel` package and repeat step 2.

Why: satty is not in the Fedora repos.

## rofi: "requires support for the layer shell protocol"
1. Run rofi inside the Hyprland session, not GNOME.

Why: Wayland rofi needs a compositor with `wlr-layer-shell`. Hyprland has it, GNOME does not.

## chromium does not start from a shortcut or script
1. Create the symlink (not a config change, so it keeps working on Arch):
   ```
   sudo ln -s /usr/bin/chromium-browser /usr/local/bin/chromium
   ```

Why: Fedora installs the binary as `chromium-browser`, config and scripts call `chromium`.

## Tools in `~/.local/bin` (`wal`, `satty`) not found from shortcuts
1. Nothing to do, `hyprland.lua` already has `hl.env("PATH", ...)` which prepends `~/.local/bin`.
2. After a change in `hyprland.lua` log out and in, `hl.env` is applied on Hyprland start.

Why: Hyprland is started from GDM, so its session does not read `.zshrc`. `~/.config/environment.d` does not help
(read only by `systemd --user`).

## Dracula GTK theme (manual)
1. Download the GTK theme (`dracula/gtk` on GitHub, linked from https://draculatheme.com/gtk) and extract it
   in a separate, empty directory.
2. Copy the theme directory to `~/.themes/Dracula`.
3. Directory name must match `GTK_THEME` in `hyprland.lua` (case sensitive).
4. Other GTK settings (icons, cursor, dark mode) are in [setup.md](setup.md).

Why: the theme is not in the Fedora repos.

## Nerd Fonts (manual)
Needed by waybar, rofi and kitty (`JetBrainsMono Nerd Font`, kitty: `... Mono`) and by waybar (`NotoSans Nerd Font`).
Installed per user, no `sudo`.

1. Download `JetBrainsMono.tar.xz` and `Noto.tar.xz` (and the checksums file, if any) from
   `https://github.com/ryanoasis/nerd-fonts/releases/latest` to `~/Downloads`.
2. Optional, compare with the checksums file (detects a broken download, not a compromised release):
   ```
   cd ~/Downloads && sha256sum JetBrainsMono.tar.xz Noto.tar.xz
   ```
3. Extract to separate, empty directories (files from the internet, not in `~/Downloads`):
   ```
   mkdir -p /tmp/nf-jb /tmp/nf-noto
   tar -xf ~/Downloads/JetBrainsMono.tar.xz -C /tmp/nf-jb
   tar -xf ~/Downloads/Noto.tar.xz -C /tmp/nf-noto
   ```
4. Copy fonts (`.ttf` here, check with `ls`) and refresh the cache:
   ```
   mkdir -p ~/.local/share/fonts
   cp /tmp/nf-jb/*.ttf /tmp/nf-noto/*.ttf ~/.local/share/fonts/
   fc-cache -fv
   ```
5. Check that family names match the configs (Noto names differ between releases):
   ```
   fc-list : family | grep -i nerd | cut -d, -f1 | sort -u
   ```
6. Reload waybar and open a new kitty window.
7. Optional cleanup: `rm -r /tmp/nf-jb /tmp/nf-noto` and remove the archives from `~/Downloads`.

Why: Fedora does not package them (COPR not checked).
