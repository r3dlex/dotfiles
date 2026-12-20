# ~/.config/fish/config.fish: executed by fish at startup
#
# Shared fish initialization for the fleet, deployed from r3dlex/dotfiles.
# Mirrors the bash/zsh three-tier layout so every shell sees the same
# environment variables:
#   ~/.fish_exports         shared baseline (tracked in r3dlex/dotfiles)
#   ~/.fish_exports_hidden  credentials / API keys, mode 600, never tracked
#   ~/.fish_exports_local   machine-specific non-secret values
# Aliases and functions layer on top from ~/.fish_aliases and
# ~/.fish_aliases_local.

# ── History ──────────────────────────────────────────────
set -g fish_history fish
set -g fish_greeting

# ── Load Exports (three tiers, most specific wins) ───────
for tier in "$HOME/.fish_exports" "$HOME/.fish_exports_hidden" "$HOME/.fish_exports_local"
    if test -f "$tier"
        source "$tier"
    end
end

# ── Interactive configuration ────────────────────────────
if status is-interactive
    # ── Load Aliases (shared baseline, then machine-local) ──
    for tier in "$HOME/.fish_aliases" "$HOME/.fish_aliases_local"
        if test -f "$tier"
            source "$tier"
        end
    end

    # ── Prompt ───────────────────────────────────────────
    # Colored prompt: [timestamp] user@host full/path
    # Green for user, red for root, yellow host, blue path
    function fish_prompt
        set -l last_status $status
        set -l user_color green
        if test (id -u) -eq 0
            set user_color red
        end
        set -l now (date +%H:%M:%S)
        set -l user (whoami)
        set -l host (prompt_hostname)
        set -l cwd (string replace -r "^$HOME" "~" -- $PWD)

        set_color white
        echo -n "[$now] "
        set_color $user_color
        echo -n "$user"
        set_color white
        echo -n "@"
        set_color yellow
        echo -n "$host"
        set_color white
        echo -n " "
        set_color blue
        echo -n "$cwd"
        set_color normal
        echo

        if test $last_status -eq 0
            echo -n "\$ "
        else
            echo -n "[$last_status] \$ "
        end
    end

    # ── Right prompt: exit status on failure (matches zsh RPROMPT) ──
    function fish_right_prompt
        set -l last_status $status
        if test $last_status -ne 0
            set_color red
            echo -n "[$last_status]"
            set_color normal
        end
    end
end
