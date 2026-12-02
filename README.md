dotfiles
========

Void Linux (runit) + Hyprland 0.56 (Lua config) on a ThinkPad P1 Gen 7, orange on OLED black (GTK: Catppuccin-Peach-Dark-BK built with `--tweaks black radius 0`, accent sed to #ff8f40; cursor Quintom_Orange via scripts/recolor-cursor.py).
dwm-style keys with Alt as mod. The earlier GNOME setup is kept under gnome/ (legacy).

Boot -> desktop
---------------
  Limine (same look as Plymouth: #1e1e2e + Void logo)
    -> Plymouth "void-catppuccin" (LUKS2 passphrase prompt, Void logo)
    -> greetd lock-greeter: logs jp into Hyprland started locked (--locked-cmd hyprlock)
    -> hyprlock (fingerprint or password) -> desktop
  After logout: lock-greeter again (hyprlock is the only login UI); agreety if sessions keep dying.

What's here
-----------
  hypr/hyprland.lua          Hyprland config (converted from hyprlang with hyprlang2lua)
  hypr/hyprlock.conf         lock/login screen (fingerprint + Void logo); hypridle.conf, hyprpaper.conf
  hypr/autostart.sh          session bootstrap (pipewire, polkit agent, keyring)
  hypr/fnosd                 Fn keys (volume/brightness/mic/media) + transient indicator in waybar
  hypr/tpmode                tpfand power modes (Super+M cycles) + follows platform_profile changes
  hypr/topauth               polkit agent: password/fingerprint prompt in the top bar (cmd-polkit + wmenu)
  hypr/oled-guard            OLED burn-in: WayOLED (dims static screens) + rotating hyproled bar mask
  waybar/                    bar (Catppuccin, square blocks), fnosd module next to the clock
  swaync/                    notifications + notification centre (bell in waybar, Super+N)
  wlogout/                   power menu (bar power icon, Super+Escape)
  hypr/deskclock             desktop clock widget; fades out when the workspace has windows
  qt6ct/ Kvantum/            Qt apps: qt6ct -> Kvantum catppuccin-mocha-orange (upstream peach, #fab387 -> #ff8f40)
  bat/                       bat theme (Catppuccin Mocha)
  wallpaper-recolor/         browser app (WebGL) to recolor the wallpaper with the Catppuccin palette;
                             launcher "Wallpaper Recolor" (Alt+P), serves on 127.0.0.1:8765
  mako/ fuzzel/ rofi/        legacy notifications / launchers (mako replaced by swaync)
  wayoled/                   WayOLED profile
  service/                   turnstile (runit) user services: ollama, hermes-gateway
  zsh/ shell/                zshrc (starship, atuin, neofetch), profile (POSIX-clean for greetd)
  bin/topexec                pkexec that keeps cwd + GUI env (aliased to pkexec)
  ghostty/ gtk/              terminal + GTK settings
  system/                    Void system files: greetd (lock-greeter, greetd-autologin PAM; old ReGreet config), Limine (+ limine-update kernel hook), Plymouth
                             theme, dracut, tpfand runit service, PAM (polkit fingerprint), modprobe/udev
                             (NVIDIA ASPM workaround, thinkpad fan control), elogind, turnstile, rc.conf
  packages/                  xbps.txt (manually installed Void packages), flatpak-user.txt
  scripts/snapshot-system.sh re-copy the system files + package lists into the repo
  gnome/, scripts/catppuccin.sh, scripts/extensions.sh, scripts/dump-gnome.sh   legacy GNOME setup

Install
-------
  git clone https://github.com/jpdagostin0/dotfiles ~/dotfiles && cd ~/dotfiles
  ./install.sh links       # symlink user configs (default)
  ./install.sh packages    # Void packages (add the blackhole-vl repo first, see system/etc/xbps.d) + Flatpaks
  ./install.sh system      # system files (sudo); edit system/etc/default/limine-cmdline UUIDs first

Built from source / not in Void repos (install separately):
  cmd-polkit (topauth), WayOLED, hyproled (~/.local/bin), tpfand (~/src/tpfand), VSCodium tarball,
  neofetch (upstream script), ipsw, Helium + BinDiff (/opt).

Notes
-----
- Existing config files are moved to *.bak-<timestamp> before being symlinked.
- Legacy GNOME: ./install.sh catppuccin|extensions|gnome
  (different accent: ACCENT=blue FOLDERS=cat-mocha-blue ./install.sh catppuccin)

Credits
-------
Theme: catppuccin (GTK, Plymouth), Fausto-Korpsvart/Catppuccin-GTK-Theme
Icons: PapirusDevelopmentTeam/papirus-icon-theme + catppuccin/papirus-folders
Artwork: void-linux/void-artwork (recoloured)
