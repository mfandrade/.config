function mkcd --description 'Create directory and cd into it'
    set -l folder $argv[1]

    if test -z "$folder"
        echo "Usage: mkcd <directory>" >&2
        return 1
    end

    if test -e "$folder"
        echo "Cannot create directory '$folder': File exists" >&2
        return 1
    end

    mkdir -p "$folder"; and cd "$folder"
end
