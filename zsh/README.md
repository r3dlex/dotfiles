# Zsh Configuration

Modern Zsh shell configuration with completion, vi-mode, and plugin support.

## Files

| File | Description |
|------|-------------|
| `zshrc` | Main config: history, completion, prompt, vi-mode, plugin loading |
| `zshenv` | Loads hidden and machine-local exports for non-interactive zsh invocations |
| `zsh_aliases` | Aliases and shell functions (same features as bash version) |
| `zsh_exports` | Environment variables with zsh-idiomatic `path` array |
| `install.sh` | Copies configs to `$HOME` with dot-prefixed names |

## Installation

```bash
./install.sh
```

This copies files to `~/.zshrc`, `~/.zshenv`, `~/.zsh_aliases`, and `~/.zsh_exports`.

## Features

- Vi-mode key bindings (`jk` to enter normal mode)
- Case-insensitive tab completion with menu selection
- Shared history across sessions with deduplication
- Auto-cd, spelling correction, extended globbing
- Colored prompt with full path, user@host differentiation
- Support for zsh-autosuggestions and zsh-syntax-highlighting plugins

## Recommended Plugins

Install via Homebrew:

```bash
brew install zsh-autosuggestions zsh-syntax-highlighting
```

## Secrets

Three-tier layout: `~/.zsh_exports` (shared baseline), `~/.zsh_exports_hidden` (credentials / API keys, mode 600), `~/.zsh_exports_local` (machine-specific non-secret overrides). The hidden and local files are loaded automatically by `~/.zshenv` and `~/.zshrc` but are not tracked by git. Machine-specific aliases/functions go in `~/.zsh_aliases_local`.
