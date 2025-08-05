#!/usr/bin/env bash

echo "Setup tmux config"
curl https://gitlab.com/tatsontung/workstations-setup/-/raw/main/environments/linux/config/.tmux.conf?ref_type=heads -o "$HOME/.tmux.conf"
rm $HOME/.zshrc
curl https://gitlab.com/tatsontung/workstations-setup/-/raw/main/environments/linux/config/.zshrc?ref_type=heads -o "$HOME/.zshrc"
rm $HOME/.bashrc
curl https://gitlab.com/tatsontung/workstations-setup/-/raw/main/environments/linux/config/.bashrc?ref_type=heads -o "$HOME/.bashrc"
rm $HOME/.bash_aliases
curl https://gitlab.com/tatsontung/workstations-setup/-/raw/main/environments/linux/config/.bash_aliases?ref_type=heads -o "$HOME/.bash_aliases"