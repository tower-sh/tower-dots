# tower-dots

Dark, minimal Hyprland desktop on EndeavourOS. Configs, package lists and a wallpaper to rebuild it.

![Desktop with fastfetch output](screenshots/fastfetch.png)

## Stack

| Role | Tool |
|---|---|
| Compositor | Hyprland (Lua config) |
| Login screen | greetd + tuigreet |
| Bar | Waybar |
| Launcher | rofi |
| Notifications | swaync |
| Lock / idle / night light | hyprlock, hypridle, hyprsunset |
| Wallpaper | awww |
| Terminal | kitty |
| Font | JetBrainsMono Nerd Font |
| Cursor | WhiteSur |
| Shell | zsh + Starship (autosuggestions, syntax highlighting) |
| Editor | nano |
| File manager / fuzzy finder | yazi, fzf |

Tested on an ASUS Zenbook 14 (UX3405MA), 2880x1800 @ 120 Hz. Display settings may need adjusting on other hardware.

## Layout

Each folder is one app and mirrors the home directory, so it can be linked with GNU Stow later.

- `hypr/`, `waybar/`, `rofi/`, `swaync/`, `kitty/`, `starship/`, `zsh/`: app configs
- `wallpapers/`: wallpaper, installed to `~/Pictures/Wallpapers/`
- `system/`: system files outside `~` (greetd config goes to `/etc/greetd/`)
- `screenshots/`: images used in this README
- `packages-pacman.txt`, `packages-aur.txt`: explicitly installed packages

## Packages

```bash
sudo pacman -S --needed - < packages-pacman.txt
yay -S --needed $(cat packages-aur.txt)
```

`supergfxctl` in the AUR list is an ASUS-specific tool. Skip it on other hardware.

## Status

Configs are copied by hand for now. Planned: an install script and Stow support.

## Credits

Wallpaper: ["Abstract background with black, white, and blue"](https://unsplash.com/photos/abstract-background-with-black-white-and-blue-ZV4DKkFDF54) by Am ([@mahathirr](https://unsplash.com/@mahathirr)) on Unsplash, used under the [Unsplash License](https://unsplash.com/license).
