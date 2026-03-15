[[ -f "${ZSH_DIR}/profiles/${ZSH_PROFILE}.rc.zsh" ]] &&
    source "${ZSH_DIR}/profiles/${ZSH_PROFILE}.rc.zsh"

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export XDG_CONFIG_HOME="$HOME"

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
plugins+=yarn
plugins+=colored-man-pages
plugins+=arduino-cli
# plugins+=direnv
plugins+=nvm
plugins+=gh

zstyle ':omz:plugins:docker' legacy-completion yes

# Everything oh my zosh gotta happen before this
source $ZSH/oh-my-zsh.sh

# One password
# eval "$(op completion zsh)"; compdef _op op

# Maturin and poetry on path always
# export PATH="/Users/colin/.local/bin:$PATH"

# Go modules on path too i guess
export PATH="/Users/colin/go/bin:$PATH"

# nightly vim now sorry
# export PATH="/Users/colin/nvim_nightly/nvim-macos-arm64/bin:$PATH"
export PATH="/Users/colin/nvim_stable/bin:$PATH"

# Never vim sorry
alias vim=nvim

# clang tools r bastard
# export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
# export ASAN_SYMBOLIZER_PATH="/opt/homebrew/opt/llvm/bin/llvm-symbolizer"

# fpath+=${ZDOTDIR:-~}/.zsh_functions
fpath+=~/.zsh/.zfunc

# Haskell said so

# Alacritty won't match tmux when this isn't set?
# export TERM='xterm-256color'

# fzf nonsense
# source ~/.config/fzf/fzf_config.sh
# source ~/.config/fzf/key-bindings.zsh
# source ~/.config/fzf/completion.zsh
# [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
# bindkey -v "^I" fzf-completion
# bindkey -a "^I" fzf-completion

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Better bat theme
export BAT_THEME='1337'
# and use bat for man pages
export MANPAGER=bat


export EDITOR='nvim'

# Go stuff
eval "$(starship init zsh)"

# autoload -Uz compinit
# zstyle ':completion:*' menu select
# fpath+=~/.zfunc
# export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"
# export PATH="/opt/homebrew/lib:$PATH"

# zstyle ':omz:plugins:yarn' berry yes

source "${HOME}/.config/wezterm/completions.sh"

# alias mtga="open /Users/Shared/Epic\ Games/MagicTheGathering/MTGA.app --args -screen-fullscreen 1 -screen-width 2560 -screen-height 1600"
# alias mtga="open /Users/Shared/Epic\ Games/MagicTheGathering/MTGA.app --args -screen-fullscreen 1 -screen-width 2560 -screen-height 1600"

# fpath+=~/.zfunc; autoload -Uz compinit; compinit

# Turn on if ur scripts r 2 slow -- this helps me grep easier
# export PYTHONDONTWRITEBYTECODE=1
export YAZI_CONFIG_HOME=~/.config/yazi

# [ -f "/Users/colin/.ghcup/env" ] && . "/Users/colin/.ghcup/env" # ghcup-env

# Created by `pipx` on 2024-11-13 21:36:53
export PATH="$PATH:/Users/colin/.local/bin"
export PATH="/Users/colin/.config/emacs/bin:$PATH"

export PATH="/opt/homebrew/bin:$PATH"
export PATH="$PATH:/Users/colin/google-cloud-sdk/bin"

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/colin/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/colin/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/colin/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/colin/google-cloud-sdk/completion.zsh.inc'; fi

# Macport path
export PATH="$PATH:/opt/local/bin:$PATH"

#arduino stuff
export ARDUINO_CONFIG_FILE="${HOME}/.config/arduino/arduino-cli.yaml"

alias get_idf='. $HOME/esp/esp-idf/export.sh'


# Begin: PlatformIO Core completion support
# eval "$(_PIO_COMPLETE=zsh_source pio)"
# End: PlatformIO Core completion support

# eval "$(direnv hook zsh)"

export NVM_DIR="$HOME/nvm"
# [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
# [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# federato tooling
#compdef fed-cli

_fed_cli_completion() {
  eval $(env _TYPER_COMPLETE_ARGS="${words[1,$CURRENT]}" _FED_CLI_COMPLETE=complete_zsh fed-cli)
}

compdef _fed_cli_completion fed-cli
export PATH="/opt/homebrew/sbin:$PATH"
export CPATH="/opt/homebrew/include:$CPATH"
export PATH="/Applications/LibreOffice.app/Contents/MacOS:$PATH"

# alias gcc="gcc-13"
# alias g++="g++-13"
# alias cc="cc-13"
# alias c++="c++-13"

export PATH="/opt/chicken/bin:$PATH"
export PATH="$HOME/.config/emacs/bin:$PATH"

fpath+=~/.zfunc; autoload -Uz compinit; compinit
zstyle ':completion:*' menu select


# BEGIN opam configuration
[[ ! -r '/Users/colin/.opam/opam-init/init.zsh' ]] || source '/Users/colin/.opam/opam-init/init.zsh' > /dev/null 2> /dev/null
# END opam configuration

export PATH="$HOME/.elan/bin:$PATH"
export PATH="$HOME/.elan/env:$PATH"
export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"
export STARSHIP_CONFIG=~/.config/starship/starship.toml
