#!/usr/bin/env bash

# Archmallow KDE Live ISO profile definition

profile_title="Archmallow KDE Live ISO"
profile_description="Lean, stable, easy-to-use, fully customizable Arch Linux live ISO with KDE Plasma desktop"
iso_label="ARCHMALLOW"
iso_publisher="Archmallow <https://github.com/gusistinani34/archmallow>"
iso_application="Archmallow KDE Live ISO"
iso_version=$(date +%Y.%m.%d)
buildmodes=('iso')
arch='x86_64'
pacman_conf='pacman.conf'
airootfs_override='true'
bootmodes=('bios.syslinux.mbr' 'bios.syslinux.eltorito' 'uefi-x64.grub.esp' 'uefi-x64.systemd-boot.esp' 'uefi-x64.systemd-boot.eltorito')
