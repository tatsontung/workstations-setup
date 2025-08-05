#!/usr/bin/env bash

set -e

echo "setting sysctl to 9001!!!"
sudo mkdir -p /etc/sysctl.d/
sudo touch /etc/sysctl.d/99-inode.conf
echo fs.inotify.max_user_watches=524288 | sudo tee -a /etc/sysctl.d/99-inode.conf
sudo sysctl -p