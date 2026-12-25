mkdir -p \
    '/Volumes/TMP/Gemini/Library/Application Support/Antigravity' \
    '/Volumes/TMP/Gemini/Library/Caches/com.google.antigravity' \
    '/Volumes/TMP/Gemini/Library/Logs/Antigravity'

function lnGemini() {
    if ! isRAMDisk /Volumes/TMP; then
        echo "Error: /Volumes/TMP is not a RAM Disk." >&2
        return 1
    fi

    function _lnGemini() {
        local target="$1"
        local link="$2"

        if [[ -L "$link" ]]; then
            if [[ "$(readlink "$link")" != "$target" ]]; then
                echo "Warning: Symbolic link points to an unexpected target: $link -> $(readlink "$link")" >&2
                return 1
            fi

            return 0
        fi

        if [[ -e "$link" ]]; then
            echo "Warning: This file/directory already exists and is not a symbolic link: $link" >&2
            return 1
        fi

        ln -s "$target" "$link"
    }

    _lnGemini '/Volumes/TMP/Gemini/Library/Application Support/Antigravity' "$HOME/Library/Application Support/Antigravity"
    _lnGemini '/Volumes/TMP/Gemini/Library/Caches/com.google.antigravity' "$HOME/Library/Caches/com.google.antigravity"
    _lnGemini '/Volumes/TMP/Gemini/Library/Logs/Antigravity' "$HOME/Library/Logs/Antigravity"

    unfunction _lnGemini
}
