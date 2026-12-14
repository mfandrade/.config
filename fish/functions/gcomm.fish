function gcomm
    if test (count $argv) -eq 0
        echo "Usage: gcomm <mensagem do commit>" >&2
        return 1
    end
    git commit -m "$argv"
end
