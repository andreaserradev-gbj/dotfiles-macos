# Shell functions.

# fcd — cd into a directory picked with fzf, then list it.
fcd() {
    local dir
    dir=$(find . -type d -not -path '*/.*' | fzf) || return
    cd "$dir" && l
}

# fv — open a file picked with fzf.
fv() {
    local file
    file=$(find . -type f -not -path '*/.*' | fzf) || return
    nvim "$file"
}

# f — copy a picked file's path to the macOS clipboard.
f() {
    find . -type f -not -path '*/.*' | fzf | pbcopy
}

# fh — copy a picked history entry to the macOS clipboard.
fh() {
    history | fzf | pbcopy
}

# devdash — launch the dev-workflow plugin's dashboard TUI. The install path
# carries the plugin version, so it is read from Claude Code's plugin registry
# at call time instead of hardcoded. Extra args pass through (`--scan <dir>`).
devdash() {
    local registry="$HOME/.claude/plugins/installed_plugins.json" dir
    dir=$(jq -r '."plugins"."dev-workflow@dev-workflow"[0].installPath // empty' \
        "$registry" 2>/dev/null)
    if [[ -z $dir || ! -f $dir/skills/dev-dashboard-tui/scripts/launch.sh ]]; then
        print -u2 "devdash: dev-workflow plugin not found in $registry"
        return 1
    fi
    bash "$dir/skills/dev-dashboard-tui/scripts/launch.sh" "$@"
}

# load-nvmrc — switch Node to the version in .nvmrc while walking the tree.
# Installs the version on first sight. Without the chpwd hook in 90-final.zsh
# this does nothing, so it is called explicitly once at shell start too.
load-nvmrc() {
    command -v nvm >/dev/null 2>&1 || return
    local nvmrc_path node_version
    nvmrc_path=$(nvm_find_nvmrc)
    if [[ -n $nvmrc_path ]]; then
        node_version=$(nvm version "$(<"$nvmrc_path")")
        if [[ $node_version == 'N/A' ]]; then
            nvm install
        elif [[ $node_version != "$(nvm version)" ]]; then
            nvm use
        fi
    elif [[ $(nvm version) != "$(nvm version default)" ]]; then
        nvm use default >/dev/null
    fi
}
