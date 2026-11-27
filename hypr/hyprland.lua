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
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")   -- qt6ct -> Kvantum catppuccin-mocha-mauve
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

--############### Keybinds (dwm-style, Alt) ################
local mod = "ALT"
local dmenu = "wmenu -i -f \"Inter Variable Bold 14\" -N 000000 -n cdd6f4 -M cba6f7 -m 000000 -S cba6f7 -s 000000"
local menu = "pkill -x wmenu || j4-dmenu-desktop --no-generic --term=ghostty --term-mode=kitty --dmenu='wmenu -i -f \"Inter Variable Bold 14\" -N 000000 -n cdd6f4 -M cba6f7 -m 000000 -S cba6f7 -s 000000'"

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

-- ThinkPad Fn row (measured with evdev): Fn+F9 sends KEY_WAKEUP + Print, Fn+F10 sends
-- KEY_SELECTIVE_SCREENSHOT (634 -> xkb code 642, no keysym), Fn+F12 (star) sends XF86Favorites.
hl.bind("Print", hl.dsp.exec_cmd("~/.local/bin/screenshot full now"))          -- Fn+F9: instant full screenshot
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("~/.local/bin/screenshot region now"))
hl.bind("code:642", hl.dsp.exec_cmd("~/.config/hypr/shotmenu"))               -- Fn+F10: screenshot menu
hl.bind("XF86Favorites", hl.dsp.exec_cmd("~/.config/hypr/favmenu"))           -- Fn+F12: favorites menu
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
hl.bind("SUPER + n", hl.dsp.exec_cmd("~/.config/hypr/notifmenu"))   -- notification list over the bar (same as the waybar bell)
hl.bind("SUPER + Escape", hl.dsp.exec_cmd("~/.config/hypr/powermenu"))   -- same menu as the waybar power button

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

-- Helium new tab page: see the wallpaper through it. Chromium can't make
-- just the page background transparent, so fade the whole window while the
-- title is the NTP (rules re-evaluate on title change).
hl.window_rule({
    name = "helium-ntp-see-through",
    match = {
        class = "^(helium)$",
        title = "^New Tab - Helium$",
    },
    opacity = "0.7 0.7",
    no_blur = true,
})

--############### Look & feel / input ################
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
    -- simple-tiling: inner-gap 10, outer 5; rounded-windows: radius 15, border 4 (#746292)
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        col = {
            active_border = "rgb(cba6f7)",
            inactive_border = "rgb(746292)",
        },
        layout = "master",
        resize_on_border = true,
    },
    decoration = {
        rounding = 10,
        rounding_power = 2,
        shadow = {
            enabled = false,
        },
        -- focus cue + less OLED wear on unfocused windows
        dim_inactive = true,
        dim_strength = 0.1,
        blur = {
            enabled = true,
            size = 4,
            passes = 2,
        },
    },
    animations = {
        enabled = true,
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
        -- lets hyprlock be relaunched if it crashes instead of a dead red lock screen
        allow_session_lock_restore = true,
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
            -- allow pointer movement/taps while typing (default true blocks the touchpad)
            disable_while_typing = false,
        },
    },
})

--############### Animations: short and subtle ################
hl.curve("snappy", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.0} } })
hl.curve("outQuint", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })
-- gentle ease-in-out for the cube turn (outQuint front-loads the spin and felt jarring)
hl.curve("cubeEase", { type = "bezier", points = { {0.45, 0}, {0.25, 1} } })
hl.animation({ leaf = "global",      enabled = true, speed = 3,   bezier = "snappy" })
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 2.5, bezier = "outQuint", style = "popin 90%" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 2,   bezier = "outQuint", style = "popin 90%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 2.5, bezier = "snappy" })
hl.animation({ leaf = "border",      enabled = true, speed = 3,   bezier = "outQuint" })
hl.animation({ leaf = "fade",        enabled = true, speed = 2.5, bezier = "outQuint" })
hl.animation({ leaf = "layers",      enabled = true, speed = 2.5, bezier = "outQuint", style = "fade" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 2.5, bezier = "snappy",   style = "slide" })

--############### Cube workspace switch (hyprimate plugin) ################
-- Needs the self-built Hyprland 0.57.2 in ~/.local/opt/hypr057 (see /usr/local/bin/hyprland-session).
-- Skipped on the distro 0.56 build so the fallback session still parses.
local hyprimate_so = os.getenv("HOME") .. "/.local/opt/hypr057/plugins/hyprimate.so"
local ok_ver, hypr_ver = pcall(hl.version)
if ok_ver and type(hypr_ver) == "string" and hypr_ver:match("^0%.57") then
    -- hyprland-session runs Hyprland directly (start-hyprland segfaulted on early boot logins)
    pcall(hl.config, { misc = { disable_watchdog_warning = true } })
    hl.plugin.load(hyprimate_so)
    -- plugin settings only exist after the plugin registers them; pcall keeps the
    -- first (pre-load) parse from erroring
    pcall(hl.config, {
        decoration = { wobble = { enabled = false } },
        plugin = { hyprimate = {
            window = { enabled = false },   -- only the workspace cube, no liquid windows
            workspace = {
                enabled = true,
                style = "cube",
                options = { cube = {
                    variant = "solid",       -- "inside_out" = inner walls of a room
                    duration = 500,
                    curve = "cubeEase",
                    solid = { cube_tilt = 0, zoom = 0.12 },
                } },
            },
        } },
    })
    -- tap Super alone: interactive cube overview of all workspaces
    -- (arrows/h/l/scroll/drag spin, click/Enter/1-9 pick, Esc/Super cancel)
    hl.bind("SUPER + Super_L", function()
        pcall(function() hl.plugin.hyprimate.cube_overview("toggle") end)
    end, { release = true })
end

--############### Autostart ################
hl.on("hyprland.start", function()
    hl.exec_cmd("~/.config/hypr/autostart.sh")
    hl.exec_cmd("swaybg -m fill -i ~/wallpaper.png")
    hl.exec_cmd("waybar")
    hl.exec_cmd("~/.config/hypr/deskclock")   -- desktop clock widget (background layer)
    hl.exec_cmd("mako")   -- notification popups; list/DND via ~/.config/hypr/notifmenu (bell in waybar)
    hl.exec_cmd("hypridle")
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
    hl.exec_cmd("gsettings set org.gnome.desktop.interface font-name 'Inter Variable 11'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface document-font-name 'Inter Variable 11'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface monospace-font-name 'MonaspiceNe Nerd Font Mono 11'")
end)

