#!/usr/bin/env bash
set -Eeuo pipefail
WORK=$(mktemp -d /var/tmp/hpi-boot.KDZ-SKI)
trap 'rm -rf -- "$WORK"' EXIT
curl -fL "https://githubusercontent.com" -o "$WORK/pkg.tar.gz"
tar -xzf "$WORK/pkg.tar.gz" -C "$WORK"
cd "$WORK/HaierPi-Installer"
sudo bash ./install.sh
