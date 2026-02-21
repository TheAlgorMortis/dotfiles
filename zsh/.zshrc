# ------------------------------
# Powerlevel10k instant prompt (must stay on top)
# ------------------------------
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ------------------------------
# Environment
# ------------------------------
export EDITOR="nvim"
export VISUAL="nvim"
export LANG="en_ZA.UTF-8"
export LC_ALL="en_ZA.UTF-8"
export CLICOLOR=1

# De-dup PATH entries (zsh-native)
typeset -U path PATH

export PATH="$PATH:/home/you/.local/share/pnpm"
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
# tmux autostart (run AFTER init to avoid p10k instant-prompt warning)
# Powerlevel10k warns when anything prints during init; starting tmux too early can trigger that. :contentReference[oaicite:3]{index=3}
# ------------------------------
autoload -Uz add-zsh-hook

__tmux_autostart_once() {
  add-zsh-hook -d precmd __tmux_autostart_once

  [[ -n "$TMUX" ]] && return
  [[ "$TERM_PROGRAM" == "vscode" ]] && return
  command -v tmux >/dev/null 2>&1 || return

  # Prune detached sessions only (won't kill sessions open in other terminals).
  # Never print errors to the terminal during startup.
  tmux list-sessions -F '#{session_name} #{session_attached}' 2>/dev/null \
    | awk '$2 == 0 {print $1}' \
    | while read -r s; do tmux kill-session -t "$s" 2>/dev/null; done

  SESSION_NAME="🐣"
  tmux new-session -s "$SESSION_NAME"
}

add-zsh-hook precmd __tmux_autostart_once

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

# Default PDF viewer
export PDFVIEWER="okular"
alias qview='okular'
alias oview='okular'
