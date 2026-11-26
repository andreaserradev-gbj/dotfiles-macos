# Homebrew back in front of /usr/bin for login shells.
#
# .zshenv already runs `brew shellenv`, but login shells (every new terminal
# on macOS) then read /etc/zprofile, whose path_helper rebuilds PATH from
# /etc/paths first: /usr/bin ends up ahead of /opt/homebrew/bin, and git,
# python3, jq and openssl resolve to Apple's copies. ~/.zprofile is read after
# /etc/zprofile, so running shellenv again here restores the order.
if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
fi

# That leaves brew's dirs in PATH twice. -U dedupes the current value (first
# occurrence wins) and later array assignments, but not `export PATH=...`
# strings, which is how shellenv and path_helper write it; so it goes after.
typeset -U path
