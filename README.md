# Archmallow

Lean, stable, easy-to-use, and fully customizable Arch Linux live ISO with the KDE Plasma desktop.

Built with [archiso](https://wiki.archlinux.org/title/Archiso). No bloat — only the packages you need for a working KDE desktop.

## What's inside

- **Base:** `base`, `linux`, `linux-firmware`
- **Desktop:** KDE Plasma (`plasma-desktop`, `sddm`, `konsole`, `dolphin`, `kate`, `okular`, `ark`, `breeze`, `kvantum`)
- **Drivers:** Mesa, Vulkan, Xorg
- **Network/Audio/Bluetooth:** NetworkManager, PipeWire, Bluez
- **System tools:** git, sudo, vim, reflector, arch-install-scripts, and disk utilities

## Build

Requires `archiso` and `mkarchiso` (Arch Linux host or the `archlinux:latest` container).

```bash
git clone https://github.com/gusistinani34/archmallow.git
cd archmallow
chmod +x profiles/archmallow/build.sh
./profiles/archmallow/build.sh
```

The finished ISO lands in `profiles/archmallow/out/`.

## CI

GitHub Actions builds the ISO on every push to `main`, on pull requests, and on manual dispatch. The ISO is uploaded as a workflow artifact (kept 7 days).

## Customize

Edit `profiles/archmallow/packages.x86_64` to add/remove packages.  
Edit `profiles/archmallow/airootfs/` to overlay files into the live filesystem.

## License

MIT
