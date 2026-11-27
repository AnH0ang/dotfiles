function serve --description "Serve a directory over HTTP"
    if test (count $argv) -ne 1
        echo "Usage: serve <directory>" >&2
        return 1
    end

    if not test -d "$argv[1]"
        echo "Directory not found: $argv[1]" >&2
        return 1
    end

    python3 -m http.server 8000 --bind 127.0.0.1 --directory "$argv[1]"
end
