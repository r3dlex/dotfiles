# Fish Configuration

Fish shell configuration mirroring the shared bash/zsh setup.

## Files

| File | Description |
|------|-------------|
| `config.fish` | Main config: loads the three export tiers and interactive aliases/prompt |
| `fish_exports` | Shared environment variables (same names/values as bash/zsh baselines) |
| `fish_aliases` | Aliases, abbreviations, and shell functions (git, workspace, extraction, AI launchers) |
| `install.sh` | Copies configs to `$HOME` (`~/.config/fish/config.fish`, `~/.fish_exports`, `~/.fish_aliases`) |

## Installation

```bash
./install.sh
```

This installs:

- `~/.config/fish/config.fish`
- `~/.fish_exports`
- `~/.fish_aliases`

Existing files are backed up with a `.bak` suffix.

## Three-tier environment layout

Fish sources the same layered files as bash and zsh (same variable names and
values, native fish syntax):

1. `~/.fish_exports` — shared baseline (tracked in `r3dlex/dotfiles`)
2. `~/.fish_exports_hidden` — credentials / API keys, mode `600`, gitignored
3. `~/.fish_exports_local` — machine-specific non-secret values, gitignored

Machine-specific aliases and functions go in `~/.fish_aliases_local`
(gitignored); the shared baseline lives in `~/.fish_aliases`.

## Prompt

The prompt displays `[timestamp] user@host full/path` with green username for
normal users, red for root, yellow hostname, and blue working directory; a
non-zero exit status is shown in the right prompt.

## Secrets

Store sensitive environment variables in `~/.fish_exports_hidden`
(`chmod 600 ~/.fish_exports_hidden`). It is loaded automatically but is not
tracked by git.
