-- Hyprland (Lua config, 0.56+) — converted from hyprland.conf with hyprlang2lua
-- dwm-style keys with Alt as mod; Catppuccin Mocha / Mauve, Papirus-Dark, Quintom cursor.

--############### Monitors ################
-- Laptop panel at 2x (same as GNOME)

hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "auto",
    scale = "2",
})

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "1",
})


--############### Environment ################
hl.env("XCURSOR_THEME", "Quintom_Catppuccin_Mocha_Mauve")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Quintom_Catppuccin_Mocha_Mauve")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GTK_THEME", "Catppuccin-Mauve-Dark")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "gtk3")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

--############### Keybinds (dwm-style, Alt) ################
local mod = "ALT"
local dmenu = "wmenu -i -f \"Ubuntu Sans Bold 12\" -N 11111b -n cdd6f4 -M cba6f7 -m 11111b -S cba6f7 -s 11111b"
local menu = "pkill -x wmenu || j4-dmenu-desktop --no-generic --term=ghostty --term-mode=kitty --dmenu='wmenu -i -f \"Ubuntu Sans Bold 12\" -N 11111b -n cdd6f4 -M cba6f7 -m 11111b -S cba6f7 -s 11111b'"

hl.bind(mod .. " + SHIFT + Return", hl.dsp.exec_cmd("ghostty"))
hl.bind(mod .. " + p", hl.dsp.exec_cmd(menu))
hl.bind(mod .. " + F2", hl.dsp.exec_cmd(menu))
hl.bind(mod .. " + SHIFT + c", hl.dsp.window.close())
hl.bind(mod .. " + F4", hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + q", hl.dsp.exit())
hl.bind("SUPER + l", hl.dsp.exec_cmd("loginctl lock-session"))

hl.bind(mod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + j", hl.dsp.focus({ direction = "down" }))
hl.bind(mod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + SHIFT + h", hl.dsp.window.move({ direction = "l" }))
hl.bind(mod .. " + SHIFT + j", hl.dsp.window.move({ direction = "d" }))
hl.bind(mod .. " + SHIFT + k", hl.dsp.window.move({ direction = "u" }))
hl.bind(mod .. " + SHIFT + l", hl.dsp.window.move({ direction = "r" }))
hl.bind(mod .. " + Return", hl.dsp.layout("swapwithmaster master"))

hl.bind(mod .. " + CTRL + h", hl.dsp.layout("mfact -0.05"))
hl.bind(mod .. " + CTRL + l", hl.dsp.layout("mfact +0.05"))

hl.bind(mod .. " + m", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mod .. " + space", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mod .. " + period", hl.dsp.window.cycle_next({ next = true }))
hl.bind(mod .. " + comma", hl.dsp.window.cycle_next({ prev = true }))
hl.bind(mod .. " + period", hl.dsp.window.alter_zorder({ mode = "top" }))
hl.bind(mod .. " + comma", hl.dsp.window.alter_zorder({ mode = "top" }))

hl.bind(mod .. " + SHIFT + space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + t", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + f", hl.dsp.window.float({ action = "toggle" }))

hl.bind(mod .. " + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind(mod .. " + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind(mod .. " + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind(mod .. " + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind(mod .. " + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind(mod .. " + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind(mod .. " + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind(mod .. " + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind(mod .. " + 9", hl.dsp.focus({ workspace = 9 }))
hl.bind(mod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1, follow = false }))
hl.bind(mod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2, follow = false }))
hl.bind(mod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3, follow = false }))
hl.bind(mod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4, follow = false }))
hl.bind(mod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5, follow = false }))
hl.bind(mod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6, follow = false }))
hl.bind(mod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7, follow = false }))
hl.bind(mod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8, follow = false }))
hl.bind(mod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9, follow = false }))

hl.bind(mod .. " + SHIFT + comma", hl.dsp.window.move({ monitor = "l" }))
hl.bind(mod .. " + SHIFT + period", hl.dsp.window.move({ monitor = "r" }))
hl.bind("SUPER + SHIFT + left", hl.dsp.window.move({ monitor = "l" }))
hl.bind("SUPER + SHIFT + right", hl.dsp.window.move({ monitor = "r" }))

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("Print", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("grim - | wl-copy"))
hl.bind(mod .. " + v", hl.dsp.exec_cmd("cliphist list | " .. dmenu .. " | cliphist decode | wl-copy"))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("~/.config/hypr/fnosd vol-up"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("~/.config/hypr/fnosd vol-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("~/.config/hypr/fnosd mute"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("~/.config/hypr/fnosd mic-mute"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("~/.config/hypr/fnosd bright-up"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("~/.config/hypr/fnosd bright-down"), { locked = true, repeating = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("~/.config/hypr/fnosd next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("~/.config/hypr/fnosd play"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("~/.config/hypr/fnosd play"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("~/.config/hypr/fnosd prev"), { locked = true })
hl.bind("SUPER + m", hl.dsp.exec_cmd("~/.config/hypr/tpmode next"))

--############### Window rules ################
hl.window_rule({
    name = "suppress-maximize-events",
    match = {
        class = ".*",
    },
    suppress_event = "maximize",
})

hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})

hl.window_rule({
    name = "float-utilities",
    match = {
        class = "^(pavucontrol|org.pulseaudio.pavucontrol|blueman-manager|nm-connection-editor|hyprpolkitagent)$",
    },
    float = true,
})

hl.window_rule({
    name = "tray-popups",
    match = {
        class = "^(tpfand-panel|org.pulseaudio.pavucontrol|pavucontrol|blueman-manager)$",
    },
    float = true,
    size = "470 780",
    move = "monitor_w-window_w-8 30",
    pin = true,
})

--############### Look & feel / input ################
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
    -- simple-tiling: inner-gap 10, outer 5; rounded-windows: radius 15, border 4 (#746292)
    general = {
        gaps_in = 5,
        gaps_out = 5,
        border_size = 4,
        col = {
            active_border = "rgb(cba6f7)",
            inactive_border = "rgb(746292)",
        },
        layout = "master",
        resize_on_border = true,
    },
    decoration = {
        rounding = 15,
        rounding_power = 2,
        shadow = {
            enabled = false,
        },
        blur = {
            enabled = true,
            size = 4,
            passes = 2,
        },
    },
    animations = {
        enabled = false,
    },
    -- simple-tiling: master-ratio 55, new windows become master
    master = {
        new_status = "master",
        mfact = 0.55,
    },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
        focus_on_activate = true,
    },
    ecosystem = {
        no_update_news = true,
    },
    input = {
        kb_layout = "us",
        follow_mouse = 1,
        touchpad = {
            natural_scroll = true,
            tap_to_click = true,
        },
    },
})

--############### Autostart ################
hl.on("hyprland.start", function()
    hl.exec_cmd("~/.config/hypr/autostart.sh")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("waybar")
    hl.exec_cmd("mako")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("~/.local/bin/harper-linux")
    hl.exec_cmd("~/.local/bin/tpfand-panel")
    hl.exec_cmd("~/.config/hypr/tpmode watch")
    hl.exec_cmd("~/.config/hypr/oled-guard")   -- OLED burn-in: WayOLED + rotating bar mask
    hl.exec_cmd("hyprctl setcursor Quintom_Catppuccin_Mocha_Mauve 24")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme Catppuccin-Mauve-Dark")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface icon-theme Papirus-Dark")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme Quintom_Catppuccin_Mocha_Mauve")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme prefer-dark")
end)

