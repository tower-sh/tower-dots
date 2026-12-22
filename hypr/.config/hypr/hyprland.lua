hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("LIBVA_DRIVER_NAME", "iHD")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("GDK_BACKEND", "wayland")
hl.env("XCURSOR_THEME", "WhiteSur-cursors")
hl.env("XCURSOR_SIZE", "24")

local terminal = "kitty"
local fileManager = "dolphin"
local menu = "rofi -show drun"
local mainMod = "SUPER"

hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 10,
        border_size = 1,
        col = {
            active_border = { colors = {"rgba(ffffffaa)", "rgba(88888844)"}, angle = 45 },
            inactive_border = "rgba(59595933)",
        },
        layout = "dwindle",
    },
    decoration = {
        rounding = 18,
        active_opacity = 0.92,
        inactive_opacity = 0.82,
        blur = {
            enabled = true,
            size = 8,
            passes = 4,
            vibrancy = 0.25,
            noise = 0.02,
        },
        shadow = {
            enabled = true,
            range = 25,
            render_power = 3,
            color = 0x55000000,
        },
    },
    dwindle = {
        preserve_split = true,
    },
})

hl.curve("liquid", { type = "bezier", points = { {0.16, 1}, {0.3, 1} } })
hl.animation({ leaf = "windows", enabled = true, speed = 4, bezier = "liquid", style = "popin 90%" })
hl.animation({ leaf = "fade",    enabled = true, speed = 4, bezier = "liquid" })
hl.animation({ leaf = "border",  enabled = true, speed = 8, bezier = "liquid" })

hl.layer_rule({ match = { namespace = "waybar" }, blur = true })
hl.layer_rule({ match = { namespace = "rofi" },   blur = true })

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy"))

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("wl-paste --watch cliphist store")
end)

hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.config({
    input = {
        kb_layout = "us,ua",
        kb_options = "grp:alt_shift_toggle",
        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.config({
    input = {
        kb_layout = "us,ua",
        kb_options = "grp:alt_shift_toggle",
        touchpad = {
            natural_scroll = true,
        },
    },
})
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = false })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = false })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })
hl.bind("XF86KbdBrightnessUp", hl.dsp.exec_cmd("brightnessctl -d asus::kbd_backlight set +1"), { locked = true, repeating = false })
hl.bind("XF86KbdBrightnessDown", hl.dsp.exec_cmd("brightnessctl -d asus::kbd_backlight set 1-"), { locked = true, repeating = false })
hl.bind("SUPER + L", hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))
hl.bind("SUPER + B", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))
hl.bind("SUPER + space", hl.dsp.exec_cmd("pkill rofi || rofi -show drun"))

hl.layer_rule({
    name = "rofi-blur",
    match = { namespace = "rofi" },
    blur = true,
    ignore_alpha = 0.6,
})

-- swaync
hl.on("hyprland.start", function()
    hl.exec_cmd("pgrep -x swaync || swaync")
end)
hl.bind("SUPER + N", hl.dsp.exec_cmd("swaync-client -t -sw"))

hl.window_rule({ name = "tui-float", match = { class = "^tui-float$" }, float = true, size = "900 600" })

-- нічний режим
hl.on("hyprland.start", function()
    hl.exec_cmd("pgrep -x hyprsunset || hyprsunset")
end)

hl.layer_rule({ name = "swaync-blur", match = { namespace = "^swaync-.*" }, blur = true })

hl.layer_rule({ name = "waybar-blur", match = { namespace = "waybar" }, blur = true, ignore_alpha = 0.3 })

-- шпалери (awww)
hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("sh -c 'sleep 1 && awww img ~/Pictures/Wallpapers/abstract-blue.jpg --transition-type none'")
end)
