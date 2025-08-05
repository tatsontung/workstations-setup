#!/usr/bin/env bash
echo "Configuring server"

set -e

sudo apt install cockpit cockpit-dashboard cockpit-machines cockpit-networkmanager cockpit-storaged cockpit-packagekit

echo "Added cockpit addons"
curl -sSL https://repo.45drives.com/setup | sudo bash
sudo apt update
sudo apt install cockpit-file-sharing
sudo apt install cockpit-identities

echo "Setup casa os"
curl -fsSL https://get.casaos.io | sudo bash