# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

macOS dotfiles. Git root is `~/dotfiles`; this directory is `~/dotfiles/.config`, installed with GNU stow (`stow .` from `~/dotfiles`), so `~/.config` is a symlink to here. Anything an app writes to `~/.config` lands in this working tree.

## Submodules
- Most app configs are git submodules with their own GitHub repos: `nvim` (repo `nvim-config`), `aerospace`, `direnv`, `nix`, `sketchybar`, `spotify-player`, `tmux`, `wezterm`, `yazi`, plus `~/dotfiles/.zsh`. Commit and push inside the submodule first, then commit the updated pointer in `~/dotfiles`.
- tmux plugins are not tracked; tpm bootstraps them from the `@plugin` lines in `tmux.conf`.

## Applying changes
- AeroSpace + SketchyBar: `./reload_ui.sh`
- tmux: `tmux source-file ~/.config/tmux/tmux.conf`
- WezTerm auto-reloads its config.
- Packages: Homebrew via `~/dotfiles/Brewfile`. Don't change nix or run `darwin-rebuild` unless asked.

## Gotchas
- `.zshrc` sets `XDG_CONFIG_HOME="$HOME"`, so XDG-aware tools read config from `~/<app>` (`~/gh`, `~/op`, `~/nvm`, `~/doom`, `~/direnv`, …), not `~/.config/<app>`. nvim works via the symlink `~/nvim -> ~/.config/nvim`. Don't remove the export without migrating those dirs.
- Never commit app-generated or sensitive files: `gcloud/`, shell history (`*_history`), `.zcompdump*`, `1Password/`, `gtk-2.0/`. Ask before adding new untracked dirs.
- Don't put a CLAUDE.md at `~/dotfiles` root: stow would link it to `~/CLAUDE.md`.
