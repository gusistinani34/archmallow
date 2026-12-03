#!/usr/bin/env bash
set -euo pipefail

PROFILE="profiles/archmallow"
WORK="work"
OUT="out"
ISO_LABEL="ARCHMALLOW"
ISO_PUBLISHER="Archmallow <https://github.com/gusistinani34/archmallow>"
ISO_APPLICATION="Archmallow KDE Live ISO"

echo "[archmallow] cleaning previous build artifacts"
rm -rf "$WORK" "$OUT"
mkdir -p "$WORK" "$OUT"

echo "[archmallow] enabling live-session services"
# NetworkManager and SDDM start automatically on the live ISO.
mkdir -p "$PROFILE/airootfs/etc/systemd/system/multi-user.target.wants"
mkdir -p "$PROFILE/airootfs/etc/systemd/system/graphical.target.wants"
ln -sf /usr/lib/systemd/system/NetworkManager.service \
  "$PROFILE/airootfs/etc/systemd/system/multi-user.target.wants/NetworkManager.service"
ln -sf /usr/lib/systemd/system/sddm.service \
  "$PROFILE/airootfs/etc/systemd/system/graphical.target.wants/sddm.service"

echo "[archmallow] building ISO with mkarchiso"
mkarchiso \
  -v \
  -w "$WORK" \
  -o "$OUT" \
  -L "$ISO_LABEL" \
  -P "$ISO_PUBLISHER" \
  -A "$ISO_APPLICATION" \
  "$PROFILE"

echo "[archmallow] build complete. ISO in $OUT/"
