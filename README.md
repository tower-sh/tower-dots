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
| Wallpaper | awww, [abstract-blue](https://unsplash.com/photos/abstract-background-with-black-white-and-blue-ZV4DKkFDF54) |
| Terminal | kitty |
| Font | JetBrainsMono Nerd Font |
| Cursor | WhiteSur |
| Shell | zsh + Starship (autosuggestions, syntax highlighting) |
| Editor | nano |
| File manager / fuzzy finder | yazi, fzf |

Tested on an ASUS Zenbook 14 (UX3405MA), 2880x1800 @ 120 Hz. Display settings may need adjusting on other hardware.

## Gallery

**Lock screen (hyprlock)**

![Lock screen](screenshots/lock.png)

**Terminal file manager (yazi)**

![Yazi file manager](screenshots/yazi.png)

## Keybinds

`Super` is the Windows key.

| Keys | Action |
|---|---|
| `Super + Q` | Terminal (kitty) |
| `Super + C` | Close window |
| `Super + E` | File manager (Dolphin) |
| `Super + R` / `Super + Space` | App launcher (rofi) |
| `Super + V` | Toggle floating |
| `Super + P` | Pseudotile |
| `Super + J` | Toggle split direction |
| `Super + Arrows` | Move focus |
| `Super + 1-9` | Switch workspace |
| `Super + Shift + 1-9` | Move window to workspace |
| `Super + Shift + S` | Screenshot of a selected area to clipboard |
| `Super + L` | Lock screen (hyprlock) |
| `Super + B` | Toggle Waybar |
| `Super + N` | Notification center (swaync) |
| Fn media keys | Volume, mic mute, screen and keyboard backlight |

## Install

```bash
git clone https://github.com/tower-sh/tower-dots.git ~/tower-dots
cd ~/tower-dots
./install.sh
```

The script installs the packages, links the configs with [GNU Stow](https://www.gnu.org/software/stow/) and copies the greetd config to `/etc/greetd/`. It changes system files, so read it before running. AUR packages need `yay`; without it they are skipped.

Stow never overwrites existing files. If it reports conflicts, move the listed files away and run it again. To link a single app, for example `stow -v kitty`.

`supergfxctl` in the AUR list is an ASUS-specific tool. Skip it on other hardware.

## Layout

Each folder is one app and mirrors the home directory, so Stow can link it into place.

- `hypr/`, `waybar/`, `rofi/`, `swaync/`, `kitty/`, `starship/`, `zsh/`: app configs
- `wallpapers/`: wallpaper, linked into `~/Pictures/Wallpapers/`
- `system/`: system files outside `~` (greetd config goes to `/etc/greetd/`)
- `screenshots/`: images used in this README
- `packages-pacman.txt`, `packages-aur.txt`: explicitly installed packages
- `install.sh`: installs packages, runs Stow, installs the greetd config

## Status

The install script has not been tested on a fresh installation yet.

## License

Configs and scripts: MIT, see `LICENSE`. The wallpaper is covered by the Unsplash License.

## Credits

Wallpaper: ["Abstract background with black, white, and blue"](https://unsplash.com/photos/abstract-background-with-black-white-and-blue-ZV4DKkFDF54) by Am ([@mahathirr](https://unsplash.com/@mahathirr)) on Unsplash, used under the [Unsplash License](https://unsplash.com/license).
