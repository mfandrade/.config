function _expand_to_tilde
    set -l alt '\.$'
    set -l token (commandline --current-token)

    if string match -rq -- "$alt" "$token"
        set -l prefix (string replace -r -- "$alt" '~' "$token")
        commandline --current-token --replace "$prefix"
        commandline -f repaint
    else
        commandline -i ','
    end
end
