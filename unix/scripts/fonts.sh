#!/usr/bin/env bash

echo "Configuration Cmus"
mkdir -p ~/.config/cmus
cat >~/.config/cmus/rc <<EOL
set output_plugin=alsa
set dsp.alsa.device=default
set mixer.alsa.device=default
set mixer.alsa.channel=Master
EOL

echo "Installing Mono nerd fonts"
LOCAL_FONT_DIR="$HOME/.local/share/fonts"
export LOCAL_FONT_DIR
if [ ! -d "$LOCAL_FONT_DIR" ]; then
  mkdir -p "$LOCAL_FONT_DIR"
  mkdir -p "$LOCAL_FONT_DIR"/Iosevka
  mkdir -p "$LOCAL_FONT_DIR"/Monofur
fi
pushd "$LOCAL_FONT_DIR" || exit
if [ ! -d Monofur ]; then
  rm -f "$LOCAL_FONT_DIR"/*.tar.xz
  wget -P "$LOCAL_FONT_DIR" https://github.com/ryanoasis/nerd-fonts/releases/download/v3.4.0/Iosevka.tar.xz &&
    wget -P "$LOCAL_FONT_DIR" https://github.com/ryanoasis/nerd-fonts/releases/download/v3.4.0/Monofur.tar.xz &&
    tar -xvf "$LOCAL_FONT_DIR"/Monofur.tar.xz -C "$LOCAL_FONT_DIR"/Monofur &&
    tar -xvf "$LOCAL_FONT_DIR"/Iosevka.tar.xz -C "$LOCAL_FONT_DIR"/Iosevka &&
    rm "$LOCAL_FONT_DIR"/Monofur.tar.xz &&
    rm "$LOCAL_FONT_DIR"/Iosevka.tar.xz &&
    fc-cache -fv
fi

# echo "Install dotfiles"
# curl https://gitlab.com/tatsontung/workstations-setup/-/raw/main/environments/linux/config/.tmux.conf?ref_type=heads -o "$HOME/.tmux.conf"

# rm $HOME/.zshrc
# curl https://gitlab.com/tatsontung/workstations-setup/-/raw/main/environments/linux/config/.zshrc?ref_type=heads -o "$HOME/.zshrc"

# rm $HOME/.bash_aliases
# curl https://gitlab.com/tatsontung/workstations-setup/-/raw/main/environments/linux/config/.bash_aliases?ref_type=heads -o "$HOME/.bash_aliases"
