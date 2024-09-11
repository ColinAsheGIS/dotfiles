export ZSH_DIR=~/.zsh
export ZDOTDIR=~/.zsh

# Artifact from iterm I think
export ZSH_PROFILE=${${ITERM_PROFILE:=default}:l}

# Change if you actually want profs beyond default
[[ -f "${ZSH_DIR}/profiles/${ZSH_PROFILE}.env.zsh" ]] && source "${ZSH_DIR}/profiles/${ZSH_PROFILE}.env.zsh"
. "$HOME/.cargo/env"

