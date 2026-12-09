function ctrlc --description 'Copy text file contents to system clipboard'
    set -l file $argv[1]

    if test -z "$file" -o ! -f "$file"
        echo "File not found" >&2
        return 2
    end

    if not test -s "$file"
        echo "File is empty" >&2
        return 1
    end

    if file -bL --mime "$file" | grep -q 'charset=binary'
        echo "Binary file detected" >&2
        return 1
    end

    if type -q fish_clipboard_copy
        fish_clipboard_copy <"$file"
    else
        echo "Function fish_clipboard_copy is not available" >&2
        return 3
    end
end

