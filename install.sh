#!/usr/bin/env bash
# Install all dotfiles
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "╔═══════════════════════════════════════╗"
echo "║       Dotfiles Installation           ║"
echo "╚═══════════════════════════════════════╝"
echo ""

# Detect shell
CURRENT_SHELL="$(basename "$SHELL")"
echo "Detected shell: ${CURRENT_SHELL}"
echo ""

# Install every shell configuration so the whole fleet is consistent
# regardless of which shell is currently active (Bash, Zsh, and Fish).
echo "── Installing Bash configuration ──"
bash "${SCRIPT_DIR}/bash/install.sh"
echo ""

echo "── Installing Zsh configuration ──"
bash "${SCRIPT_DIR}/zsh/install.sh"
echo ""

echo "── Installing Fish configuration ──"
bash "${SCRIPT_DIR}/fish/install.sh"
echo ""

# Always install these
echo "── Installing Neovim configuration ──"
bash "${SCRIPT_DIR}/nvim/install.sh"
echo ""

echo "── Installing Tmux configuration ──"
bash "${SCRIPT_DIR}/tmux/install.sh"
echo ""

echo "╔═══════════════════════════════════════╗"
echo "║     Installation Complete!            ║"
echo "╚═══════════════════════════════════════╝"
echo ""
echo "Restart your shell or run:"
case "$CURRENT_SHELL" in
  zsh) echo "  source ~/.zshrc" ;;
  fish) echo "  source ~/.config/fish/config.fish" ;;
  *) echo "  source ~/.bash_profile" ;;
esac
