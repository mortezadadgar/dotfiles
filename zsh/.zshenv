export ZDOTDIR="$HOME/.config/zsh"

# XDG
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"

# PATH
export PATH="$PATH:$HOME/.local/bin"
export PATH="$PATH:$XDG_DATA_HOME/go/bin"
export PATH="$PATH:$XDG_DATA_HOME/cargo/bin"
export PATH="$PATH:$XDG_DATA_HOME/nvim/mason/bin/"
export PATH="$PATH:$XDG_DATA_HOME/npm/bin/"
export PATH="$PATH:$XDG_DATA_HOME/pnpm/bin/"
export PATH="$PATH:/usr/share/git/git-jump"

# Default programs
export EDITOR="nvim"

# Clean up ~
export XINITRC="$XDG_CONFIG_HOME/x11/xinitrc"
export ANDROID_HOME="$XDG_DATA_HOME/android"
export GOPATH="$XDG_DATA_HOME/go"
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export GRADLE_USER_HOME="$XDG_DATA_HOME/gradle"
export DOCKER_CONFIG="$XDG_CONFIG_HOME/docker"
export NVM_DIR="$XDG_CONFIG_HOME/nvm"
export NSS_DEFAULT_DB_DIR="$XDG_DATA_HOME/ki/nssdb"
export ADB_KEYS_PATH="$XDG_DATA_HOME/android"

# go proxy
export GOPROXY=https://mirror-go.runflare.com

# use git to fetch
export CARGO_NET_GIT_FETCH_WITH_CLI=true

# password store
export PASSWORD_STORE_DIR="${XDG_DATA_HOME}/pass"
export PASSWORD_STORE_CLIP_TIME="120"
export PASSWORD_STORE_GENERATED_LENGTH="16"

# nnn
export NNN_FIFO="/tmp/nnn.fifo"
export NNN_PLUG="p:preview-tui;d:dragdrop;f:fzcd"
export NNN_PREVIEWIMGPROG="chafa --format kitty"
export NNN_ICONLOOKUP="1"
export NNN_OPENER="open"
export NNN_OPTS="Cez"

# bemenu
export BEMENU_OPTS="--fn JetBrainsMono Nerd Font 11px --tb #EBBCBA --tf #191724 --fb #191724 --ff #9CCFD8 --nb #191724 --nf #E0DEF4 --hb #EBBCBA --hf #191724 --ab #191724 --af #E0DEF4 --bdr #EBBCBA --hp 10px --cw 1px --ignorecase"

# Less options
export LESS="-x4Rg"
export SYSTEMD_LESS="$LESS"

# Fzf
export FZF_DEFAULT_OPTS="--layout=reverse --height=10% --no-separator --color=hl+:blue,hl:blue,fg+:#E0DEF4,bg+:#26233A,pointer:white,spinner:blue,info:green,prompt:cyan"

# GUI theming
export QT_QPA_PLATFORMTHEME="gtk3"
export ADW_DISABLE_PORTAL=1

# Use neovim for man pages
export MANPAGER='nvim +Man!'

# ssh agent
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"

# privaite variables
[[ -f "$HOME/.zshenv_priv" ]] && source "$HOME/.zshenv_priv"
