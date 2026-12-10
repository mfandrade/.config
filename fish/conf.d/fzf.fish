if not command -q fzf
    return
end

fzf --fish | source # c-r, retro commands; c-t, files and dirs; a-c, autocd

function _fzf_tab_insert_token --argument-names item
    # Se o token original começa com ~/, preserva ~/ sem escapar o til
    if string match -q -- '~/*' "$item"
        set -l rest (string replace -r '^~/' '' -- "$item")
        commandline -t -- "~/"(string escape -- "$rest")
        return
    end

    commandline -t -- (string escape -- "$item")
end

function fzf_tab_complete
    set -l cmd (commandline -b)
    set -l token (commandline -ct)
    set -l matches (complete --do-complete "$cmd")

    if test (count $matches) -eq 0
        commandline -f complete
        return
    end

    if test (count $matches) -eq 1
        set -l item (string split \t -- "$matches[1]")[1]
        _fzf_tab_insert_token "$item"
        return
    end

    set -l selected (printf '%s\n' $matches | fzf --height=40% --layout=reverse --query="$token")
    if test -n "$selected"
        set -l item (string split \t -- "$selected")[1]
        _fzf_tab_insert_token "$item"
    end
end
