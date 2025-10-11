#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -eEo pipefail

logo='
    ___    ____  ________  ____________
   /   |  / __ \/ ____/ / / / ____/ __ \
  / /| | / /_/ / /   / /_/ / __/ / /_/ /
 / ___ |/ _, _/ /___/ __  / /___/ _, _/
/_/  |_/_/ |_|\____/_/ /_/_____/_/ |_|
'

clear
echo -e "\n$logo\n"

sudo pacman -Syu --noconfirm --needed git

ARCHER_REPO="${ARCHER_REPO:-matthiase/archer}"
ARCHER_PATH="$HOME/.local/share/archer"

echo -e "\nCloning archer from: https://github.com/${ARCHER_REPO}.git"
rm -rf ~/.local/share/archer/
git clone "https://github.com/${ARCHER_REPO}.git" $ARCHER_PATH >/dev/null

# Use custom branch if instructed, otherwise default to main
ARCHER_REF="${ARCHER_REF:-main}"
if [[ $ARCHER_REF != "main" ]]; then
  echo -e "\e[32mUsing branch: $ARCHER_REF\e[0m"
  cd ~/.local/share/archer
  git fetch origin "${ARCHER_REF}" && git checkout "${ARCHER_REF}"
  cd -
fi

echo -e "\Installing packages..."
mapfile -t packages < <(grep -v '^#' "$ARCHER_PATH/packages/base" | grep -v '^$')
sudo pacman -S --noconfirm --needed "${packages[@]}"

# Refresh the font cache
fc-cache
