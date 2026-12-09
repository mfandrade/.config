function asdflatest --description 'Install latest version of an asdf plugin and set globally'
    set -l plugin $argv[1]
    if test -z "$plugin"
        echo "Usage: asdflatest <plugin>" >&2
        return 1
    end
    set -l latest (test "$plugin" = java; and echo "latest:openjdk"; or echo latest)
    asdf install "$plugin" "$latest"; and asdf set --home "$plugin" "$latest"
end
