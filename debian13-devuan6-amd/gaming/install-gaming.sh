#!/usr/bin/env bash
# Optional Steam + MangoHud + GameMode stack for AMD Ryzen/Radeon.
# Source adaptation only: intentionally NOT tested.
set -Eeuo pipefail
die() { printf '[gaming] ERROR: %s\n' "$*" >&2; exit 1; }
[[ "$EUID" -ne 0 ]] || die "Run as a normal user, not root."
command -v sudo >/dev/null 2>&1 || die "sudo is required."
. /etc/os-release
case "${ID:-}:${VERSION_ID:-}:${VERSION_CODENAME:-}" in
  debian:13:trixie|devuan:6:excalibur) ;;
  *) die "Expected Debian 13/trixie or Devuan 6/excalibur." ;;
esac

sudo -v
sudo dpkg --add-architecture i386
sudo apt-get update
apt-cache show steam-installer >/dev/null 2>&1 || die "steam-installer unavailable. Enable contrib and non-free, then apt-get update."

GAMING_PACKAGES=(
  steam-installer mangohud gamemode libgamemode0 libgamemodeauto0
  mesa-vulkan-drivers:amd64 mesa-vulkan-drivers:i386
  libgl1-mesa-dri:amd64 libgl1-mesa-dri:i386
)
sudo apt-get install -y "${GAMING_PACKAGES[@]}"

cat <<'EOF'
Gaming packages installed (not runtime-tested).
Steam launch options:
  mangohud %command%
  gamemoderun %command%
  mangohud gamemoderun %command%
EOF
