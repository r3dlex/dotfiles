# Agents Guidelines

## Repository Overview

This is a personal dotfiles repository containing shell, editor, terminal multiplexer, and other tool configurations.

## Structure

```
dotfiles/
├── bash/          # Bash shell configuration
├── zsh/           # Zsh shell configuration
├── fish/          # Fish shell configuration
├── nvim/          # Neovim configuration (modern, lazy.nvim)
├── vim/           # Legacy Vim configuration (vim-plug)
├── tmux/          # Tmux terminal multiplexer
├── vimperator/    # Legacy Firefox Vimperator (archived)
├── lyx/           # LyX document processor templates
└── install.sh     # Global install script
```

## Conventions

- Shell configs follow the pattern: `{shell}_profile`/`config.fish`, `{shell}_aliases`, `{shell}_exports` (zsh also ships `zshenv` to load exports in non-interactive shells)
- Each directory contains its own `README.md` with setup instructions
- Install scripts copy configs to `$HOME` with appropriate dot-prefixed names
- No secrets, tokens, or credentials should be committed to this repository
- Editor configurations should support modern AI coding tools (Claude Code, Augment, Gemini CLI, OpenAI Codex)
- Neovim is the preferred editor; vim/ is kept for legacy compatibility

## Security

- Never commit API tokens, passwords, or secrets
- Use `*_exports_hidden` files (gitignored, mode 600) for sensitive environment variables: `~/.bash_exports_hidden`, `~/.zsh_exports_hidden`, `~/.fish_exports_hidden`
- Use `*_exports_local` / `*_aliases_local` (gitignored) for machine-specific non-secret overrides
- All sensitive data should be loaded from external, non-tracked files

## Shell Configurations

- Bash, zsh, and fish configs should provide the same colored prompt (full path, username, hostname), aliases/functions, and environment variables
- The canonical workspace paths are `~/Ws/Personal` and `~/Ws/Rib` (with `~/Ws` mapped to `~/ws` on case-sensitive Linux hosts)
- Install scripts handle copying to `$HOME` (fish under `~/.config/fish/config.fish`)
- Platform-specific configs are loaded conditionally (macOS vs Linux)
