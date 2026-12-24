#! /bin/sh
set -e

# Install homebrew
if [ "$(uname)" = "Darwin" ]; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Install punkt
curl --proto '=https' --tlsv1.2 -LsSf https://github.com/AnH0ang/punkt/releases/latest/download/punkt-installer.sh | sh
export PATH="${HOME}/.local/bin:${PATH}"

# Clone to ~/.config, choose the profile of this machine and apply
punkt clone https://github.com/AnH0ang/dotfiles.git

# Set remote to ssh
git -C "${HOME}/.config" remote set-url origin git@github.com:AnH0ang/dotfiles.git
