# Enable Powerlevel10k instant prompt – must be first thing
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ─── Custom completion dump location (XDG compliant + fast) ──────
export ZSH_COMPDUMP="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump"
autoload -Uz compinit
compinit -C -d "$ZSH_COMPDUMP"

# Tell Oh My Zsh: "Do NOT run your own compinit / compfix"
export ZSH_DISABLE_COMPFIX=true

# ─── Config sourcing ─────────────────────────────────────────────
ZDOTDIR="${ZDOTDIR:-$HOME/.config/zsh}"

[ -f "$ZDOTDIR/aliasrc"       ] && source "$ZDOTDIR/aliasrc"
[ -f "$ZDOTDIR/functions.zsh" ] && source "$ZDOTDIR/functions.zsh"

# ─── Oh My Zsh ───────────────────────────────────────────────────
export ZSH="$HOME/.config/zsh/ohmyzsh"
export ZSH_CUSTOM="$HOME/.config/zsh/custom"

ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
  git
  zsh-autosuggestions
  zsh-history-substring-search
  zsh-syntax-highlighting
  zsh-vi-mode
  z
)

source "$ZSH/oh-my-zsh.sh"

# ─── History ─────────────────────────────────────────────────────
HISTFILE="$ZDOTDIR/.zsh_history"
export HISTSIZE=100000
export SAVEHIST=10000

setopt EXTENDED_HISTORY INC_APPEND_HISTORY SHARE_HISTORY \
       HIST_IGNORE_ALL_DUPS HIST_FIND_NO_DUPS HIST_EXPIRE_DUPS_FIRST \
       HIST_SAVE_NO_DUPS HIST_REDUCE_BLANKS HIST_VERIFY HIST_IGNORE_SPACE

# ─── Powerlevel10k ───────────────────────────────────────────────
[[ -f "$ZDOTDIR/.p10k.zsh" ]] && source "$ZDOTDIR/.p10k.zsh"

# ─── PATH – cleaned & deduplicated ───────────────────────────────
typeset -U PATH path

path=(
  "$HOME/.local/bin"
  "$HOME/.config/go/bin"
  "/opt/nvim"
  "/usr/local/go/bin"
  $path
)

export PATH
