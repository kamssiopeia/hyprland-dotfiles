# Fixes

Recurring problems and what to do. Apply on any system.

## Waybar window title: ugly name or missing icon
Step 1 is the same for both problems.

1. Open the application and find the window class:
   ```
   hyprctl clients | grep -E "^\s+(class|initialClass):"
   ```

### Ugly name (e.g. `com.github.IsmaelMartinez.teams_for_linux`)
2. Add an entry to `rewrite` in the `hyprland/window` section of `.config/waybar/config.jsonc`
   (key is the class, value is the displayed name). Keep the old entries so the config works on every system:
   ```
   "rewrite": {
       "teams-for-linux": "teams",
       "com.github.IsmaelMartinez.teams_for_linux": "teams"
   }
   ```
3. Restart waybar.

Why: the class depends on how the app was installed (package, Flatpak, Toolbox...), so it differs between systems.
Keys are regular expressions.

### Missing icon (e.g. IntelliJ)
2. Find the icon name in the theme (here Papirus):
   ```
   find /usr/share/icons/Papirus -iname '*idea*'
   ```
3. Create `~/.local/share/applications/jetbrains-idea.desktop` (outside of the repo):
   ```
   [Desktop Entry]
   Type=Application
   Name=IntelliJ IDEA
   Icon=idea
   StartupWMClass=jetbrains-idea
   NoDisplay=true
   ```
   - `Icon`: icon name from step 2, without extension,
   - `StartupWMClass`: window class from step 1,
   - `NoDisplay=true`: hides the entry in launchers.
4. Restart waybar.

Why: waybar looks for the icon by the window class (or by the `.desktop` file matching it). If the theme has no icon
with that name, nothing is shown, even if it has the icon under another name.
