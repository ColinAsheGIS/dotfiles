#!/usr/bin/env bash

# Install nix
# Get access to git without popups and nonsense
xcode-select -p
if [[ $? != 0 ]]; then
	echo "execute 'xcode-select --install' first, then re-run install.sh."
	exit 1
fi

echo xcode-select --install | sh

curl -L https://nixos.org/nix/install | sh

# initialize nix-darwin using the local hostname as config name
sed -i '' "s/colinsmbp/$(scutil --get LocalHostName)/g" ~/dotfiles/.config/flake.nix

# install nix-darwin
nix run nix-darwin --extra-experimental-features "nix-command flakes" -- switch --flake ~/dotfiles/.config/nix
darwin-rebuild switch --flake ~/dotfiles/.config/nix
