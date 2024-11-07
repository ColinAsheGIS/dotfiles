#!/usr/bin/env bash

# Install nix
curl -L https://nixos.org/nix/install | sh

# initialize nix-darwin using the local hostname as config name
sed -i '' "s/colinsmbp/$(scutil --get LocalHostName)/g" flake.nix

# install nix-darwin
nix run nix-darwin --extra-experimental-features "nix-command flakes" -- switch --flake .config/nix
