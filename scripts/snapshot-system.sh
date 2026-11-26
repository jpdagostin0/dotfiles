#!/bin/bash
# Snapshot Void system configs into ~/dotfiles/system (re-run after changing them).
set -uo pipefail
D=~/dotfiles/system
mkdir -p $D
FILES="
/etc/greetd/config.toml
/etc/greetd/regreet.toml
/etc/greetd/regreet.css
/etc/greetd/data
/usr/local/bin/greeter-session
/usr/local/bin/lock-greeter
/etc/pam.d/greetd-autologin
/etc/pam.d/greetd-greeter
/etc/sv/greetd/run
/etc/sv/tpfand/run
/etc/sv/tpfand/finish
/etc/sv/tpfand/log/run
/etc/tpfand.toml
/etc/runit/core-services/98-plymouth.sh
/etc/dracut.conf.d/10-void.conf
/etc/limine/head.conf
/etc/limine/tail.conf
/etc/default/limine-cmdline
/etc/default/efibootmgr-kernel-hook
/etc/kernel.d/post-install/60-limine
/etc/kernel.d/post-remove/60-limine
/usr/local/sbin/limine-update
/usr/local/bin/hyprland-session
/etc/pam.d/polkit-1
/etc/pam.d/sudo
/etc/pam.d/hyprlock
/etc/modprobe.d/nvidia.conf
/etc/modprobe.d/thinkpad-fan.conf
/etc/udev/rules.d/80-nvidia-no-aspm.rules
/etc/elogind/logind.conf.d/10-powerkey.conf
/etc/turnstile/turnstiled.conf
/etc/xbps.d/00-repository-main.conf
/etc/rc.conf
/etc/pipewire/pipewire.conf.d
/usr/share/plymouth/themes/void-catppuccin
"
for f in $FILES; do
  if [ -r "$f" ]; then mkdir -p "$D$(dirname $f)"; cp -a "$f" "$D$(dirname $f)/" && echo "  $f"
  else echo "  SKIP (unreadable/missing) $f"; fi
done
# Limine wallpaper + Void logo artwork (from the generated assets)
mkdir -p $D/boot/EFI/limine
A=~/.hermes/cache/scratch/void/lockgreet/limine-wallpaper.png
[ -r "$A" ] && cp "$A" $D/boot/EFI/limine/wallpaper.png || echo "  SKIP limine wallpaper (scratch asset gone; repo copy kept)"
# enabled runit services + package lists
ls /var/service > $D/runit-services.txt
xbps-query -m | sed 's/-[0-9][^-]*_[0-9]*$//' | sort > ~/dotfiles/packages/xbps.txt
flatpak list --user --app --columns=application | sort > ~/dotfiles/packages/flatpak-user.txt
wc -l ~/dotfiles/packages/*.txt
