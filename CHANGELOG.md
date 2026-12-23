# Changelog

All notable changes to PinOS will be documented here.

## [0.2.0] - 23-12-2026

### Added
- Native experimental `pinos` commands and `pinfetch` terminal application.
- Added minimal build script to aid with development speed and efficiency.
- PinOS live environment configuration (Wallpapers, `Adwaita-dark` for `lightdm-gtk-greeter`)
- `hostname` utility (`inetutils`)

### Changed
- Switched SquashFS compression from XZ to Zstandard (`zstd`) to significantly reduce build time and therefore aid with development.
- Improved desktop integration and default configuration.

### Removed
- `fastfetch` in `packages.x86_64`, temporarily.

## [0.1.0] - 28-11-2026

### Added
- XFCE desktop environment.
- Revised and added functional LightDM display manager and GTK greeter.
- Zsh shell.
- Configured pinos live user.
- Sudo privileges for the wheel group (incl. live user).
- Project documentation catch-up.

### Changed
- Customised Archiso profile for PinOS.
- Updated package selection for a graphical environment.
- Configured ISO identity and boot entries.
- Configured automatic graphical session startup.
- Established the ISO build workflow.

### Removed
- None.

## [Unreleased]

### Added
- Initial PinOS branding assets.
- Initial Package selection.
- LightDM display manager support.
- PinOS live user configuration.
- British English locale and UK keyboard layout.

### Changed
- Updated distribution identity in `/etc/os-release`.
- Updated BIOS and UEFI boot menu branding.

### Removed
- TTY automatic login configuration.


