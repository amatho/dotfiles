if status is-login
    test "$(uname -s)" = "Darwin"; and /opt/homebrew/bin/brew shellenv | source

    test -e ~/.cargo/env.fish; and source ~/.cargo/env.fish

    functions -q autostart-compositor; and autostart-compositor
end

if status is-interactive
    mise activate fish | source

    set fish_greeting
    set -x EDITOR "nvim"
    set -x K9S_CONFIG_DIR "$HOME/.config/k9s"

    if test "$TERM_PROGRAM" = "ghostty"; and not set -q HC_TERMINAL_ID
        tmux new -A -s main
    end

    zoxide init fish | source
    starship init fish | source

    set --global fish_key_bindings fish_vi_key_bindings

    source $__fish_config_dir/aliases.fish
    source $__fish_config_dir/theme.fish
else
    mise activate fish --shims | source
end
