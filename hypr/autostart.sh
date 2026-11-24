#!/bin/sh
# Session bootstrap shared by Ubuntu (systemd) and Void (runit/turnstile).
if [ -d /run/systemd/system ]; then
  dbus-update-activation-environment --systemd --all
  systemctl --user start hyprpolkitagent
else
  dbus-update-activation-environment --all
  pgrep -u "$(id -u)" -x pipewire >/dev/null || pipewire &
  # polkit agent: top-bar prompt (wmenu + waybar) via cmd-polkit; fall back to polkit-gnome
  if command -v cmd-polkit-agent >/dev/null; then ~/.config/hypr/topauth agent &
  else /usr/libexec/polkit-gnome-authentication-agent-1 &
  fi
  gnome-keyring-daemon --start --components=secrets >/dev/null 2>&1 &
fi
