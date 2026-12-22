# i3 desktop refresh — Debian 13 / Devuan 6 / AMD

Modernization of the personal branch for Debian 13 (trixie) and Devuan 6 (excalibur), AMD Ryzen/Radeon, Xorg X11 and upstream i3. This version still uses Xorg; it is not an X11Libre port.

**Not tested.** This is a source-level adaptation only. No installer, shellcheck, package-resolution, graphical-session, Steam, Vulkan, MangoHud or GameMode tests have been run.

## Files
- install.sh — base X11/i3 desktop and AMD Mesa baseline.
- gaming/install-gaming.sh — optional Steam, MangoHud, GameMode and 32-bit Mesa runtime.
- .config/i3/ — refreshed i3 configuration.

Run scripts as a normal desktop user; sudo is used for system package operations.

## Before running
1. Configure repositories for the correct release.
2. Enable non-free-firmware for AMD firmware/microcode where required.
3. Enable contrib and non-free before running the gaming installer.
4. Review package lists and test on a disposable installation.

## Main changes
- Removed the old Airblader i3-gaps source build: gaps are now upstream in i3.
- Removed systemctl enable calls; service activation is left to distribution package/init integration.
- Removed Bumblebee Status and global pip installation; status bar uses packaged i3status.
- Removed pinned, obsolete Nerd Fonts download script and old Neofetch/youtube-dl-era bundle.
- Removed TeamViewer entirely.
- Separated gaming into its own optional installer.
- Uses Mesa OpenGL/Vulkan and optional AMD firmware/microcode packages. The X server is Xorg, inherited from the source project's X11 design; X11Libre integration remains a separate future task.
- Uses xfce4-appfinder as a conventional categorized application finder. Rofi is not installed or used as the app menu.
- Existing ~/.config/i3 is backed up before replacement.

## AMD notes
The exact kernel driver and firmware needs depend on Radeon generation and kernel version. This is a Mesa-based baseline, not a guarantee for every AMD GPU. The gaming script installs amd64 and i386 Mesa Vulkan/OpenGL packages for Steam compatibility.

## Excluded
TeamViewer, VMware host-module patch script, vendor Brave/AnyDesk repository setup, global pip environment, Flatpak app grab-bag and the old personal multimedia bundle.

No APT sources are rewritten, no system upgrade or reboot is triggered, and no service is manually enabled.
