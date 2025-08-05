#!/usr/bin/env bash
# This script installs various applications using Homebrew Cask.
# All these applications are independent, so if one
# fails to install, don't stop.
set +e
echo
echo "Installing applications"

# Utilities
brew install --cask flycut
brew install --cask shiftit
echo
echo "configure shiftit to select 1/3 screen width, 1/2 screen width and 2/3 screen width:"
echo "`defaults write org.shiftitapp.ShiftIt multipleActionsCycleWindowSizes YES`"
echo
brew install --cask dash
brew install --cask bruno
brew install --cask kitty

echo "Install Browsers"
brew install --cask google-chrome
brew install --cask firefox

echo "Installing SDK and Visual Code"
brew install --cask jetbrains-toolbox --force # guard against pre-installed jetbrains-toolbox
brew install --cask visual-studio-code

echo "Show wireless network on terminal"
sudo ln -s /System/Library/PrivateFrameworks/Apple80211.framework/Versions/Current/Resources/airport /usr/local/bin/airport

echo "Install nerdfont"
brew tap homebrew/cask-fonts
brew install --cask font-hack-nerd-font
brew install --cask font-monofur-nerd-font
brew install --cask font-monofur-nerd-font-mono
brew install --cask font-iosevka-nerd-font
brew install --cask font-iosevka-nerd-font-mono

