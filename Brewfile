# Fundamental tooling for a macOS dev machine, installed by install.sh
# (`brew bundle --file Brewfile`). Deliberately no site-specific taps and no
# host-only CLIs: everything here is a tool you would install by hand anyway.
#
# This is also the ONLY tool list: scripts/preflight-macos.sh reads it to
# report what is missing. It checks for a command named like the formula;
# when they differ, say so in the comment with `# cmd: <command>`, or
# `# cmd: -` for a formula that installs nothing to run (sourced plugins).

# --- the symlink layer -------------------------------------------------------
brew "stow"

# --- base CLI ---------------------------------------------------------------
brew "git"
brew "git-delta" # cmd: delta — pager for git and lazygit
brew "gh"
brew "jq"
brew "ripgrep" # cmd: rg — nvim pickers + fzf
brew "fd"
brew "wget"
brew "btop" # resource monitor (memory, CPU, processes)
brew "poppler" # cmd: pdftoppm — PDF to image/text (pdftoppm, pdftotext); lets Claude Code read PDFs
brew "sops" # encrypted config files (KMS, age, PGP)

# --- shell ------------------------------------------------------------------
brew "starship"
brew "zsh-autosuggestions"     # cmd: - (sourced, no binary)
brew "zsh-syntax-highlighting" # cmd: - (sourced, no binary)
brew "fzf" # also installs bin/fzf-preview.sh, used by 60-fzf.zsh
brew "zoxide"
brew "eza"
brew "bat"
brew "fastfetch" # `cls` alias in 30-aliases.zsh

# --- node -------------------------------------------------------------------
# Homebrew's nvm is unsupported by upstream and only keeps installs across
# upgrades if NVM_DIR points at a stable dir; 10-environment.zsh sets
# NVM_DIR=~/.nvm for exactly that reason. (Alternative: fnm/mise, but nvm is
# what this config's .nvmrc hook expects.)
brew "nvm" # cmd: nvm — a shell function; preflight checks nvm.sh by path

# --- python -----------------------------------------------------------------
brew "uv" # also provides uvx
# Some projects pin their tooling to pyenv + poetry instead of uv. pyenv works
# without shell init here: the projects call ~/.pyenv/versions/<v>/bin/python.
brew "pyenv"
brew "poetry"

# --- containers -------------------------------------------------------------
# Colima runs the Docker engine in a Lima VM; the docker CLI is the client.
# Not stowed: ~/.docker/config.json (docker login and colima write to it).
# Create it once so the CLI finds the brew plugins and keeps logins in the
# keychain:
#   { "cliPluginsExtraDirs": ["/opt/homebrew/lib/docker/cli-plugins"],
#     "credsStore": "osxkeychain" }
# Start the VM: colima start --vm-type vz --vz-rosetta --cpu 4 --memory 4
# Keep --memory small: the vz VM never hands touched RAM back to macOS, so it
# drifts up to its cap; `colima stop` is the only way to reclaim it.
# Start at login: `brew services start colima`. Trap: launchd does not see the
# XDG_CONFIG_HOME set in 10-environment.zsh, so the service would use ~/.colima
# while the shell uses ~/.config/colima — two VMs. `mkdir ~/.colima` BEFORE the
# first `colima start` so both pick ~/.colima (it wins when it exists).
brew "colima"
brew "docker"
brew "docker-compose"
brew "docker-buildx"
brew "docker-credential-helper" # cmd: docker-credential-osxkeychain

# --- editor and terminal ----------------------------------------------------
brew "neovim" # cmd: nvim
brew "tree-sitter-cli" # cmd: tree-sitter — nvim-treesitter needs the CLI on 0.12+
brew "gcc"             # nvim-treesitter builds parsers at runtime
brew "lazygit"
brew "herdr"

# Formatters, resolved from PATH by conform.nvim.
brew "prettier"
brew "stylua"
brew "shfmt"
brew "shellcheck" # linter; CI runs it on every script

# LSP servers, resolved from PATH because nvim ships with Mason disabled
# (lua/plugins/lsp.lua). Every name here is a launcher nvim-lspconfig probes:
#   bashls -> bash-language-server, cssls/htmlls/jsonls ->
#   vscode-langservers-extracted, yamlls -> yaml-language-server,
#   lua_ls -> lua-language-server, marksman, vtsls (owns its own node).
brew "bash-language-server"
brew "vscode-langservers-extracted" # cmd: vscode-json-language-server
brew "yaml-language-server"
brew "lua-language-server"
brew "marksman"
brew "vtsls"

# --- media ------------------------------------------------------------------
# mpv also plays internet radio: `mpv <stream-url>`. pyradio (radio TUI) uses
# it; PyPI's pyradio is stale (0.5), so install from GitHub. Its pyproject
# omits the runtime deps (they live in requirements_pipx.txt), so pass them:
#   uv tool install --with rich --with requests --with dnspython \
#     --with psutil --with netifaces --with python-dateutil \
#     --with charset-normalizer \
#     git+https://github.com/coderholic/pyradio@<release-tag>
brew "mpv"

cask "ghostty"
# Herdr desktop app, beside brew "herdr" (the TUI): separate servers, no shared
# agents. Its server, herdr-core (`hc`), is not in Homebrew: the app's Setup or
# https://releases.herdr.dev/core/install.sh installs it into ~/.local/bin.
cask "herdr-app"
cask "visual-studio-code"
cask "font-jetbrains-mono-nerd-font"
# Elgato Facecam settings + firmware; the camera itself works without it (UVC).
# Installs a .pkg, so it needs sudo: run from an interactive terminal.
# The .pkg bundles DisplayLink Manager (not needed for the Facecam); every
# brew upgrade of this cask reinstalls it.
cask "elgato-camera-hub"
