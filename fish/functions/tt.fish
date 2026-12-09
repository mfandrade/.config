function tt --description 'Attach to tmux session or create one without nesting'
    if set -q TMUX
        return 0
    end

    if test (count $argv) -gt 0
        tmux new-session -A -s "$argv[1]"
        return $status
    end

    if tmux list-sessions >/dev/null 2>&1
        tmux attach
        return $status
    end

    tmux new-session
end
