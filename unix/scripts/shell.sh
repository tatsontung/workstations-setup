#!/usr/bin/env bash

# chsh -s /usr/bin/zsh

echo "Installing Oh-My-Posh"
curl -s https://ohmyposh.dev/install.sh | bash -s

echo "Install zplug a plugin manager for zsh"
if [ ! -d ~/.zplug ]; then
	curl -sL --proto-redir -all,https https://raw.githubusercontent.com/zplug/installer/master/installer.zsh | zsh
else
	echo "Already have zplug"
fi
