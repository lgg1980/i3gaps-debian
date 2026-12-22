#!/usr/bin/env bash
# Debian 13 (trixie) / Devuan 6 (excalibur), X11 + upstream i3, AMD baseline.
# Source adaptation only: intentionally NOT tested.

set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
die() { printf '[desktop] ERROR: %s\n' "$*" >&2; exit 1; }
info() { printf '[desktop] %s\n' "$*"; }

[[ "$EUID" -ne 0 ]] || die "Run as a normal user, not root."
command -v sudo >/dev/null 2>&1 || die "sudo is required."
command -v apt-get >/dev/null 2>&1 || die "APT is required."
. /etc/os-release
case "${ID:-}:${VERSION_CODENAME:-}" in
  debian:trixie|devuan:excalibur) ;;
  *) die "Expected Debian 13/trixie or Devuan 6/excalibur; found ${PRETTY_NAME:-unknown}." ;;
esac

sudo -v
sudo apt-get update

BASE_PACKAGES=(
  xorg xinit x11-xserver-utils
  i3-wm i3status i3lock dmenu
  lightdm lightdm-gtk-greeter
  xfce4-appfinder
  kitty nemo mousepad firefox-esr
  feh picom dunst libnotify-bin flameshot
  network-manager-gnome policykit-1-gnome
  pulseaudio pavucontrol alsa-utils volumeicon-alsa playerctl
  bluez blueman
  lxappearance xclip gvfs-backends
  dialog mtools dosfstools htop
  fonts-font-awesome fonts-powerline fonts-liberation2 fonts-terminus fonts-cascadia-code
  xdg-user-dirs
)
info "Installing X11, i3, desktop utilities and Mesa."
sudo apt-get install -y "${BASE_PACKAGES[@]}"

# Firmware/microcode may require the non-free-firmware APT component.
for package in amd64-microcode firmware-amd-graphics; do
  if apt-cache show "$package" >/dev/null 2>&1; then
    sudo apt-get install -y "$package"
  else
    info "$package not found in configured repositories; check non-free-firmware."
  fi
done
if apt-cache show xserver-xorg-video-amdgpu >/dev/null 2>&1; then
  sudo apt-get install -y xserver-xorg-video-amdgpu
fi
sudo apt-get install -y libgl1-mesa-dri mesa-vulkan-drivers

# Back up any pre-existing i3 configuration before copying this branch's config.
CONFIG_SOURCE="$SCRIPT_DIR/.config/i3"
CONFIG_TARGET="$HOME/.config/i3"
if [[ -d "$CONFIG_SOURCE" ]]; then
  if [[ -e "$CONFIG_TARGET" ]]; then
    BACKUP="$HOME/.config/i3.backup.$(date +%Y%m%d-%H%M%S)"
    cp -a "$CONFIG_TARGET" "$BACKUP"
    info "Previous i3 configuration saved to $BACKUP"
  fi
  install -d "$HOME/.config"
  cp -a "$CONFIG_SOURCE" "$CONFIG_TARGET"
  chmod +x "$CONFIG_TARGET/autostart.sh"
fi
xdg-user-dirs-update || true

cat <<'EOF'
Base package installation completed. This source adaptation has NOT been tested.
Choose the i3 session in LightDM. Super+D opens xfce4-appfinder (not Rofi).
Optional gaming packages are in ./gaming/install-gaming.sh.
EOF
