function bak --description 'Create a .bak copy of files or directories'
    for file in $argv
        if test -e "$file"
            set -l target (string trim -r -c / "$file").bak
            cp -ivR "$file" "$target"
        else
            echo "File '$file' does not exist" >&2
            return 1
        end
    end
end
