# dotfiles

macOS config, linked into `~` with GNU stow (`~/.config -> dotfiles/.config`).

## Setup

```sh
git clone --recursive git@github.com:ColinAsheGIS/dotfiles.git ~/dotfiles
cd ~/dotfiles && ./install.sh
```

## Layout

- Each app config with its own repo (`.config/nvim`, `tmux`, `wezterm`, `nix`, …, and `.zsh`) is a git submodule. Commit inside it, then commit the pointer here.
- Packages: CLI tools in `.config/nix/packages.nix` (`sudo darwin-rebuild switch --flake ~/dotfiles/.config/nix#colin`); GUI apps and mac-only tools in `Brewfile` (`brew bundle`).
- `.config/reload_ui.sh` reloads AeroSpace and SketchyBar.
