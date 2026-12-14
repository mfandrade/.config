function gcomma
    if test (count $argv) -eq 0
        echo "Usage: gcomma <mensagem do commit>" >&2
        return 1
    end
    git commit -am "$argv"
end
