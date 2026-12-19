#!/usr/bin/env bash
set -Eeuo pipefail
WORK=$(mktemp -d /var/tmp/hpi-boot.XXXXXXXX)
trap 'rm -rf -- "$WORK"' EXIT
PKG_URL=$(echo "aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tL0tEWi1TS0kvSFBJLUluc3RhbGxlci0xLjUtVHJpeGllL21haW4vSFBJLUluc3RhbGxlci0xLjUtdHJpeGllLUZJTkFMLnRhci5neg==" | base64 -d)
curl -fL "$PKG_URL" -o "$WORK/pkg.tar.gz"
tar -xzf "$WORK/pkg.tar.gz" -C "$WORK"
cd "$WORK/HaierPi-Installer"
sudo bash ./install.sh

