#!/usr/bin/env bash
# Install fish dotfiles to home directory
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing fish configuration..."

# Backup existing files
backup_file() {
  local file="$1"
  if [[ -f "${HOME}/${file}" ]] && [[ ! -L "${HOME}/${file}" ]]; then
    echo "  Backing up existing ${file} to ${file}.bak"
    cp "${HOME}/${file}" "${HOME}/${file}.bak"
  fi
}

# Copy config file (creating destination directories as needed)
install_file() {
  local src="$1"
  local dest="$2"
  mkdir -p "$(dirname "${HOME}/${dest}")"
  backup_file "$dest"
  echo "  Installing ${dest}"
  cp "${SCRIPT_DIR}/${src}" "${HOME}/${dest}"
  chmod 644 "${HOME}/${dest}"
}

install_file "config.fish" ".config/fish/config.fish"
install_file "fish_exports" ".fish_exports"
install_file "fish_aliases" ".fish_aliases"

echo ""
echo "Fish configuration installed successfully!"
echo ""
echo "Note: Sensitive exports (API tokens, etc.) should go in ~/.fish_exports_hidden"
echo "Run 'source ~/.config/fish/config.fish' to apply changes."
