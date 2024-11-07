# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.

# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#   source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi

[[ -f "${ZSH_DIR}/profiles/${ZSH_PROFILE}.rc.zsh" ]] &&
    source "${ZSH_DIR}/profiles/${ZSH_PROFILE}.rc.zsh"

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export XDG_CONFIG_HOME="$HOME"

# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="powerlevel10k/powerlevel10k"
# ZSH_THEME="agnoster"

zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)
plugins+=(zsh-vi-mode)
plugins+=zsh-autosuggestions
plugins+=zsh-syntax-highlighting
plugins+=docker
plugins+=docker-compose
plugins+=poetry
# plugins+=fzf-docker
plugins+=tmuxinator
plugins+=yarn
plugins+=colored-man-pages

zstyle ':omz:plugins:docker' legacy-completion yes

# Everything oh my zosh gotta happen before this
source $ZSH/oh-my-zsh.sh

# export C_INCLUDE_PATH=/opt/homebrew/Frameworks/Python.framework/Headers

# Pyenv disabled for now
export PYENV_ROOT="$HOME/.pyenv"
command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

# One password
eval "$(op completion zsh)"; compdef _op op

# Maturin and poetry on path always
export PATH="/Users/colin/.local/bin:$PATH"

# Go modules on path too i guess
export PATH="/Users/colin/go/bin:$PATH"

# Never vim sorry
alias vim=nvim

# clang tools r bastard
export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
export ASAN_SYMBOLIZER_PATH="/opt/homebrew/opt/llvm/bin/llvm-symbolizer"

fpath+=${ZDOTDIR:-~}/.zsh_functions

# Haskell said so

# Alacritty won't match tmux when this isn't set?
export TERM='xterm-256color'

# fzf nonsense
source ~/.config/fzf/fzf_config.sh
source ~/.config/fzf/key-bindings.zsh
source ~/.config/fzf/completion.zsh
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
bindkey -v "^I" fzf-completion
bindkey -a "^I" fzf-completion

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Better bat theme
export BAT_THEME='1337'
# and use bat for man pages
# export MANPAGER=bat


export EDITOR='nvim'

# Go stuff
eval "$(starship init zsh)"

autoload -Uz compinit
zstyle ':completion:*' menu select
fpath+=~/.zfunc
export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"

zstyle ':omz:plugins:yarn' berry yes

source "${HOME}/.config/wezterm/completions.sh"

# alias mtga="open /Users/Shared/Epic\ Games/MagicTheGathering/MTGA.app --args -screen-fullscreen 1 -screen-width 2560 -screen-height 1600"
alias mtga="open /Users/Shared/Epic\ Games/MagicTheGathering/MTGA.app --args -screen-fullscreen 1 -screen-width 2560 -screen-height 1600"

fpath+=~/.zfunc; autoload -Uz compinit; compinit

# Turn on if ur scripts r 2 slow -- this helps me grep easier
# export PYTHONDONTWRITEBYTECODE=1
export YAZI_CONFIG_HOME=~/.config/yazi

[ -f "/Users/colin/.ghcup/env" ] && . "/Users/colin/.ghcup/env" # ghcup-env
