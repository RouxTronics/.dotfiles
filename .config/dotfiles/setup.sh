#!/usr/bin/env bash
set -e

DOTFILES_DIR="$HOME/.dotfiles"
CONFIG_DIR="$HOME/.config"

echo "[*] Setting up dotfiles environment..."

# --- Git alias -------------------------------------------------
if ! grep -q "alias dotfiles=" "$HOME/.zshrc" 2>/dev/null; then
  echo "alias dotfiles='/usr/bin/git --git-dir=$DOTFILES_DIR --work-tree=$HOME'" >> "$HOME/.zshrc"
fi

if ! grep -q "alias dotfiles=" "$HOME/.bashrc" 2>/dev/null; then
  echo "alias dotfiles='/usr/bin/git --git-dir=$DOTFILES_DIR --work-tree=$HOME'" >> "$HOME/.bashrc"
fi

# --- Git config ------------------------------------------------
/usr/bin/git --git-dir="$DOTFILES_DIR" --work-tree="$HOME" \
  config --local status.showUntrackedFiles no

/usr/bin/git --git-dir="$DOTFILES_DIR" --work-tree="$HOME" \
  config core.excludesFile "$CONFIG_DIR/dotfiles/ignore"

# --- Ensure directories ---------------------------------------
mkdir -p \
  "$CONFIG_DIR/zsh" \
  "$CONFIG_DIR/bash" \
  "$CONFIG_DIR/fish" \
  "$CONFIG_DIR/nvim" \
  "$CONFIG_DIR/wezterm" \
  "$CONFIG_DIR/tmux" \
  "$CONFIG_DIR/dotfiles"

echo "[+] Dotfiles setup complete"
