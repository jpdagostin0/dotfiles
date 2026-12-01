#!/bin/sh
# Session bootstrap shared by Ubuntu (systemd) and Void (runit/turnstile).
if [ -d /run/systemd/system ]; then
  dbus-update-activation-environment --systemd --all
  systemctl --user start hyprpolkitagent
else
  dbus-update-activation-environment --all
  # dbus-run-session puts the bus on a random /tmp path; link it to the standard
  # $XDG_RUNTIME_DIR/bus so processes outside this session (ssh, cron, agents) find the
  # session bus, and with it the keyring, without DBUS_SESSION_BUS_ADDRESS
  bus=${DBUS_SESSION_BUS_ADDRESS#unix:path=}
  [ -S "${bus%%,*}" ] && ln -sfn "${bus%%,*}" "$XDG_RUNTIME_DIR/bus"
  pgrep -u "$(id -u)" -x pipewire >/dev/null || pipewire &
  # polkit agent: top-bar prompt (wmenu + waybar) via cmd-polkit
  ~/.config/hypr/topauth agent &
  # login keyring has a blank password (disk is LUKS-encrypted) so it opens without a prompt;
  # --start just registers the PAM-started daemon on this session's D-Bus
  gnome-keyring-daemon --start --components=secrets >/dev/null 2>&1 &
fi
