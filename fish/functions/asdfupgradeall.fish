function asdfupgradeall --description 'Upgrade all asdf plugins except pinned runtimes'
    argparse p/purge -- $argv
    or return

    set -l purge false
    if set -q _flag_purge
        echo "Also purging old versions"
        set purge true
    end

    for p in (asdf plugin list | grep -Ev '^(lua|java|neovim|php)$')
        asdflatest $p
        if test "$purge" = true
            for v in (asdf list $p | grep -v '\*' | string trim)
                asdf uninstall $p $v
            end
        end
    end
end
