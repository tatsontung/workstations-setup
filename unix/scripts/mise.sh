#!/usr/bin/env bash

set -e

echo "Installing mise an all-in-one package manager and build tool"
curl https://mise.run | sh
eval "$(~/.local/bin/mise activate bash)"
mise install bun
mise use -g bun
mise install node
mise use -g node
# mise install java
# mise use -g java
# mise install gradle
eval "$(~/.local/bin/mise activate bash)"
echo
echo "Installing Git Mob"
if ! command -v git-mob &> /dev/null; then
    bun install -g git-mob
else
    echo "git-mob is already installed"
fi