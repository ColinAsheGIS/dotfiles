#!/usr/bin/env bash
# Bootstrap a new Mac from this repo. Run from ~/dotfiles.
set -euo pipefail

if ! xcode-select -p >/dev/null 2>&1; then
	echo "Run 'xcode-select --install' first, then re-run install.sh."
	exit 1
fi

cd ~/dotfiles
git submodule update --init --recursive

# Homebrew packages (GUI apps, casks, mac-only tools)
command -v brew >/dev/null || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew bundle --file ~/dotfiles/Brewfile

# Nix + nix-darwin (CLI tools in .config/nix/packages.nix)
command -v nix >/dev/null || curl -L https://nixos.org/nix/install | sh
if command -v darwin-rebuild >/dev/null; then
	sudo darwin-rebuild switch --flake ~/dotfiles/.config/nix#colin
else
	sudo nix run nix-darwin --extra-experimental-features "nix-command flakes" -- switch --flake ~/dotfiles/.config/nix#colin
fi

# Symlink ~/.config, ~/.zsh, ~/.zshenv, ~/.fonts
brew list stow >/dev/null 2>&1 || brew install stow
stow .
