#!/usr/bin/env bash
# Usage: ./install.sh [all|links|packages|system|gnome|extensions|catppuccin]   (default: all = links)
#   links     symlink user configs (Hyprland stack, shell, terminal, GTK) into $HOME
#   packages  install Void packages (packages/xbps.txt, needs the blackhole-vl repo) + Flatpaks
#   system    copy system/ into / (greetd, Limine, Plymouth, tpfand, PAM, ...) — needs sudo
#   gnome|extensions|catppuccin   legacy GNOME setup (pre-Hyprland)
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"

link() {  # link <repo-path> <target>; backs up an existing real file/dir
  local src="$DIR/$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" && ! -L "$dst" ]]; then mv "$dst" "$dst.bak-$STAMP"; echo "   backup: $dst.bak-$STAMP"; fi
  ln -sfn "$src" "$dst"; echo "   $dst -> $src"
}

links() {
  echo "==> Symlinking configs"
  link hypr                        "$HOME/.config/hypr"
  link waybar                      "$HOME/.config/waybar"
  link mako                        "$HOME/.config/mako"
  link swaync                      "$HOME/.config/swaync"
  link wlogout                     "$HOME/.config/wlogout"
  link qt6ct                       "$HOME/.config/qt6ct"
  link Kvantum                     "$HOME/.config/Kvantum"
  link bat                         "$HOME/.config/bat"
  link fuzzel                      "$HOME/.config/fuzzel"
  link rofi                        "$HOME/.config/rofi"
  link wayoled                     "$HOME/.config/wayoled"
  link service                     "$HOME/.config/service"
  link ghostty/config.ghostty      "$HOME/.config/ghostty/config.ghostty"
  link gtk/gtk-3.0/settings.ini    "$HOME/.config/gtk-3.0/settings.ini"
  link gtk/gtk-4.0/settings.ini    "$HOME/.config/gtk-4.0/settings.ini"
  link zsh/zshrc                   "$HOME/.zshrc"
  link zsh/zprofile                "$HOME/.zprofile"
  link zsh/zshenv                  "$HOME/.zshenv"
  link shell/profile               "$HOME/.profile"
  link bin/topexec                 "$HOME/.local/bin/topexec"
  link wallpaper-recolor/server.py "$HOME/.local/bin/wallpaper-recolor"
  link wallpaper-recolor/wallpaper-recolor.desktop "$HOME/.local/share/applications/wallpaper-recolor.desktop"
}

packages() {
  echo "==> Void packages"
  sudo xbps-install -Sy $(grep -v '^#' "$DIR/packages/xbps.txt")
  echo "==> Flatpaks (user)"
  flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
  xargs -r flatpak install --user -y flathub < "$DIR/packages/flatpak-user.txt"
}

system() {
  echo "==> Installing system/ into / (sudo)"
  sudo cp -a --no-preserve=ownership "$DIR/system/etc/." /etc/
  sudo cp -a --no-preserve=ownership "$DIR/system/usr/." /usr/
  sudo cp -a --no-preserve=ownership "$DIR/system/boot/." /boot/
  sudo plymouth-set-default-theme void-catppuccin
  while read -r s; do [ -d "/etc/sv/$s" ] && sudo ln -sfn "/etc/sv/$s" "/var/service/$s"; done < "$DIR/system/runit-services.txt"
  echo "   Rebuild initramfs + Limine entries: sudo xbps-reconfigure -f linux\$(uname -r | cut -d. -f1-2)"
  echo "   Machine-specific (edit first on another machine): etc/default/limine-cmdline (LUKS/root UUIDs)."
}

gnome() {
  echo "==> Loading dconf settings"
  dconf load /org/gnome/shell/extensions/                 < "$DIR/gnome/dconf/shell-extensions.ini"
  dconf load /org/gnome/desktop/wm/keybindings/           < "$DIR/gnome/dconf/wm-keybindings.ini"
  dconf load /org/gnome/desktop/wm/preferences/           < "$DIR/gnome/dconf/wm-preferences.ini"
  dconf load /org/gnome/settings-daemon/plugins/media-keys/ < "$DIR/gnome/dconf/media-keys.ini"
  dconf load /org/gnome/mutter/                           < "$DIR/gnome/dconf/mutter.ini"
  dconf load /org/gnome/desktop/interface/                < "$DIR/gnome/dconf/interface.ini"
}

case "${1:-all}" in
  all|links) links ;;
  packages) packages ;;
  system) system ;;
  gnome) gnome ;;
  extensions) "$DIR/scripts/extensions.sh" ;;
  catppuccin) "$DIR/scripts/catppuccin.sh" ;;
  *) echo "usage: $0 [all|links|packages|system|gnome|extensions|catppuccin]"; exit 1 ;;
esac
