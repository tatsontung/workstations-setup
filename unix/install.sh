#!/usr/bin/env bash

# Fail immediately if any errors occur
set -e

COMMON_PACKAGES="git tig wget curl unzip rsync btop duf bat eza tmux zsh fzf fasd neovim"

echo -e "\nBootstrapping your system with common packages"
pkgmnt=("apt" "pacman" "dnf" "quit")
# using $COMMON_PACKAGES directly in apt install
# shellcheck disable=SC2086
select opt in "${pkgmnt[@]}"; do
  case $opt in
  "apt")
    echo -e "\nInstallation some apt packages..."
    if [ "$(whoami)" != "root" ]; then
      sudo apt update -y
      
      sudo apt install -y build-essential $COMMON_PACKAGES
    else
      apt update -y
      apt install -y build-essential $COMMON_PACKAGES
    fi
    break
    ;;
  "pacman")
    echo -e "\nInstalling some pacman packages..."
    if [ "$(whoami)" != "root" ]; then
      sudo pacman -Syu --needed --noconfirm $COMMON_PACKAGES
    else
      pacman -Syu --needed --noconfirm $COMMON_PACKAGES
    fi
    break
    ;;
  "dnf")
    echo "you chose choice $REPLY which is $opt"
    break
    ;;
  "quit")
    break
    ;;
  *) echo "invalid option $REPLY" ;;
  esac
done

SCRIPTS_DIR="$(dirname "$0")/scripts"
export SCRIPTS_DIR

bash "$SCRIPTS_DIR"/fonts.sh
bash "$SCRIPTS_DIR"/git.sh
bash "$SCRIPTS_DIR"/mise.sh
bash "$SCRIPTS_DIR"/shell.sh

read -r -p "Need to use this pc as a server? [y/N] " server
if [[ "$server" =~ ^([yY][eE][sS]|[yY])$ ]]
then
    bash "$SCRIPTS_DIR"/extra/iot.sh
else
    echo "Skipping server setup"
fi

read -r -p "Need to use nix? [y/N] " nix
if [[ "$nix" =~ ^([yY][eE][sS]|[yY])$ ]]
then
    bash "$SCRIPTS_DIR"/extra/nix.sh
else
    echo "Skipping server setup"
fi

# bash "$SCRIPTS_DIR"/sysctl.sh

echo
echo "-----------------------------------------"
echo "Done!"
echo "-----------------------------------------"
echo
echo "If hostname needs to be set consider"
echo "sudo scutil --set ComputerName newname"
echo "sudo scutil --set LocalHostName newname"
echo "sudo scutil --set HostName newname"
echo
echo "After checking the above output for any problems, start a new terminal session to make use of all the installed tools."
echo "Rebooting is only necessary for keyboard repeat settings to work."
echo

exit

