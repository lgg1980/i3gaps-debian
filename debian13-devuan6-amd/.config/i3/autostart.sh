#!/usr/bin/env bash
# X11 session autostart; no systemd user services or automatic profile switching.
command -v picom >/dev/null 2>&1 && picom &
command -v dunst >/dev/null 2>&1 && dunst &
command -v nm-applet >/dev/null 2>&1 && nm-applet &
command -v volumeicon >/dev/null 2>&1 && volumeicon &
command -v blueman-applet >/dev/null 2>&1 && blueman-applet &
