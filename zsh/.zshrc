# Disable VTE alternate scroll so wheel input uses terminal scrollback
# instead of sending Up/Down keys to apps like tmux and Codex.
if [[ -o interactive ]]; then
  printf '\e[?1007l'
fi

# ------------------------------
# Powerlevel10k instant prompt (must stay on top)
# ------------------------------
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ------------------------------
# Environment
# ------------------------------
export LANG="en_ZA.UTF-8"
export LC_ALL="en_ZA.UTF-8"
export CLICOLOR=1

# De-dup PATH entries (zsh-native)
typeset -U path PATH

path=("$HOME/.local/bin" $path)
export PATH="$PATH:$HOME/.local/share/pnpm"
# ------------------------------
# Oh My Zsh
# ------------------------------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
  git
  tmux
  zsh-autosuggestions
  zsh-syntax-highlighting
)

[[ -s "$ZSH/oh-my-zsh.sh" ]] && source "$ZSH/oh-my-zsh.sh"

# ------------------------------
# PNPM (guarded)
# ------------------------------
if [[ -d "$HOME/.local/share/pnpm" ]]; then
  export PNPM_HOME="$HOME/.local/share/pnpm"
  path=("$PNPM_HOME" $path)
fi

# ------------------------------
# Node / nvm (lazy-loaded)
# ------------------------------
export NVM_DIR="$HOME/.nvm"

__load_nvm() {
  unset -f nvm node npm npx 2>/dev/null
  [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
  [[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
}

nvm()  { __load_nvm; nvm  "$@"; }
node() { __load_nvm; node "$@"; }
npm()  { __load_nvm; npm  "$@"; }
npx()  { __load_nvm; npx  "$@"; }

# ------------------------------
# Python virtualenv (guarded)
# ------------------------------
[[ -f "$HOME/.venvs/global/bin/activate" ]] && source "$HOME/.venvs/global/bin/activate"

# ------------------------------
# Java (prefer JDK 17 if present)
# ------------------------------
if [[ -d "/usr/lib/jvm/java-17-openjdk-amd64" ]]; then
  export JAVA_HOME="/usr/lib/jvm/java-17-openjdk-amd64"
  path=("$JAVA_HOME/bin" $path)
fi

# ------------------------------
# Powerlevel10k config
# ------------------------------
[[ -f "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"

# ------------------------------
# ghcup env
# ------------------------------
[[ -f "$HOME/.ghcup/env" ]] && source "$HOME/.ghcup/env"

# ------------------------------
# tmux autostart (interactive shells only)
# ------------------------------
TMUX_DEFAULT_SESSION="${TMUX_DEFAULT_SESSION:-main}"
tmux_session_name="${TMUX_SESSION_NAME:-$TMUX_DEFAULT_SESSION}"

if [[ -o interactive ]] && [[ -z "$TMUX" ]] && [[ "$TERM_PROGRAM" != "vscode" ]] && command -v tmux >/dev/null 2>&1; then
  if tmux has-session -t "$tmux_session_name" 2>/dev/null; then
    exec tmux attach -t "$tmux_session_name"
  else
    exec tmux new-session -s "󰇥" zsh -l
  fi
fi

# ------------------------------
# Aliases
# ------------------------------
alias lsa='ls -A --color=auto'
alias ll='ls -lah'
alias g='git'
alias v='nvim'
alias vim='nvim'
alias vi='nvim'
alias nbim='nvim'
alias ta='tmux new-session'
alias gloo='git log --oneline --graph --decorate -n 20'
lview() {
  local tex="${1:-main.tex}"
  latexmk -cd -pdf -pvc -interaction=nonstopmode "$tex"
}
alias cj='codex "tell me a really funny joke. If I tell you to add it to the bank, Im talking about ~/jokes.txt."'
alias jokes='cat ~/jokes.txt'
alias resrc="source ~/.zshrc && tmux source-file ~/.tmux.conf"
alias lvz="cd ~/uni/honours_project/code/"
alias godot="/home/algor/Applications/Godot/godot"
alias burpview="chromium --proxy-server=\"http://127.0.0.1:8080\""
alias devlog="nvim ~/uni/honours_project/lvz1-spec/main.tex"
alias budget="jlab ~/budget.ipynb"

# Default PDF viewer
export PDFVIEWER="okular"
alias qview='okular'
alias oview='okular'
alias pview='okular'

# Default editor
export EDITOR="nvim"
export VISUAL="nvim"

# global-venv jupyter helpers
jlab() { /home/algor/.venvs/global/bin/python -m jupyter lab "$@"; }
jnb()  { /home/algor/.venvs/global/bin/python -m jupyter notebook "$@"; }

# Godot launcher
