mkdir -p \
    /Volumes/TMP/Codex/tmp \
    /Volumes/TMP/Codex/TMPDIR \
    /Volumes/TMP/Codex/node_repl \
    /Volumes/TMP/Codex/shell_snapshots \
    /Volumes/TMP/Codex/attachments \
    /Volumes/TMP/Codex/generated_images \
    /Volumes/TMP/Codex/browser \
    /Volumes/TMP/Codex/cache \
    /Volumes/TMP/Codex/dictation-history \
    /Volumes/TMP/Codex/thread-writer-locks \
    /Volumes/TMP/Codex/tui-thread-reference-capabilities \
    /Volumes/TMP/Codex/packages \
    /Volumes/TMP/Codex/project-metadata-locks \
    /Volumes/TMP/Codex/code-review-plugin \
    /Volumes/TMP/Codex/app-server-daemon \
    /Volumes/TMP/Codex/app-server-control \
    /Volumes/TMP/Codex/automations \
    '/Volumes/TMP/Codex/Library/Logs/com.openai.codex' \
    '/Volumes/TMP/Codex/Library/Caches/Codex' \
    '/Volumes/TMP/Codex/Library/Caches/com.openai.codex' \
    '/Volumes/TMP/Codex/Library/Caches/com.openai.chat' \
    '/Volumes/TMP/Codex/Library/Caches/com.openai.sky.CUAService' \
    '/Volumes/TMP/Codex/Library/Caches/com.openai.sky.CUAService.cli' \
    '/Volumes/TMP/Codex/Library/Application Support/Codex'
mkdir -p -m 700 /Volumes/TMP/Codex/turn-diff-snapshots

function lnCodex() {
    if ! isRAMDisk /Volumes/TMP; then
        echo "Error: /Volumes/TMP is not a RAM Disk." >&2
        return 1
    fi

    function _lnCodex() {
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

    _lnCodex '/Volumes/TMP/Codex/Library/Application Support/Codex' "$HOME/Library/Application Support/Codex"
    _lnCodex '/Volumes/TMP/Codex/Library/Caches/Codex' "$HOME/Library/Caches/Codex"
    _lnCodex '/Volumes/TMP/Codex/Library/Caches/com.openai.codex' "$HOME/Library/Caches/com.openai.codex"
    _lnCodex '/Volumes/TMP/Codex/Library/Caches/com.openai.chat' "$HOME/Library/Caches/com.openai.chat"
    _lnCodex '/Volumes/TMP/Codex/Library/Caches/com.openai.sky.CUAService' "$HOME/Library/Caches/com.openai.sky.CUAService"
    _lnCodex '/Volumes/TMP/Codex/Library/Caches/com.openai.sky.CUAService.cli' "$HOME/Library/Caches/com.openai.sky.CUAService.cli"
    _lnCodex '/Volumes/TMP/Codex/Library/Logs/com.openai.codex' "$HOME/Library/Logs/com.openai.codex"

    _lnCodex '/Volumes/TMP/Codex/attachments' "$HOME/.codex/attachments"
    _lnCodex '/Volumes/TMP/Codex/browser' "$HOME/.codex/browser"
    _lnCodex '/Volumes/TMP/Codex/cache' "$HOME/.codex/cache"
    _lnCodex '/Volumes/TMP/Codex/dictation-history' "$HOME/.codex/dictation-history"
    _lnCodex '/Volumes/TMP/Codex/generated_images' "$HOME/.codex/generated_images"
    _lnCodex '/Volumes/TMP/Codex/node_repl' "$HOME/.codex/node_repl"
    _lnCodex '/Volumes/TMP/Codex/shell_snapshots' "$HOME/.codex/shell_snapshots"
    _lnCodex '/Volumes/TMP/Codex/tmp' "$HOME/.codex/tmp"
    _lnCodex '/Volumes/TMP/Codex/thread-writer-locks' "$HOME/.codex/thread-writer-locks"
    _lnCodex '/Volumes/TMP/Codex/turn-diff-snapshots' "$HOME/.codex/turn-diff-snapshots"
    _lnCodex '/Volumes/TMP/Codex/tui-thread-reference-capabilities' "$HOME/.codex/tui-thread-reference-capabilities"
    _lnCodex '/Volumes/TMP/Codex/packages' "$HOME/.codex/packages"
    _lnCodex '/Volumes/TMP/Codex/project-metadata-locks' "$HOME/.codex/project-metadata-locks"
    _lnCodex '/Volumes/TMP/Codex/code-review-plugin' "$HOME/.codex/code-review-plugin"
    _lnCodex '/Volumes/TMP/Codex/app-server-daemon' "$HOME/.codex/app-server-daemon"
    _lnCodex '/Volumes/TMP/Codex/app-server-control' "$HOME/.codex/app-server-control"
    _lnCodex '/Volumes/TMP/Codex/automations' "$HOME/.codex/automations"

    _lnCodex '/Volumes/TMP/Codex/goals_1.sqlite' "$HOME/.codex/goals_1.sqlite"
    _lnCodex '/Volumes/TMP/Codex/goals_1.sqlite-shm' "$HOME/.codex/goals_1.sqlite-shm"
    _lnCodex '/Volumes/TMP/Codex/goals_1.sqlite-wal' "$HOME/.codex/goals_1.sqlite-wal"

    _lnCodex '/Volumes/TMP/Codex/logs_2.sqlite' "$HOME/.codex/logs_2.sqlite"
    _lnCodex '/Volumes/TMP/Codex/logs_2.sqlite-shm' "$HOME/.codex/logs_2.sqlite-shm"
    _lnCodex '/Volumes/TMP/Codex/logs_2.sqlite-wal' "$HOME/.codex/logs_2.sqlite-wal"

    _lnCodex '/Volumes/TMP/Codex/memories_1.sqlite' "$HOME/.codex/memories_1.sqlite"
    _lnCodex '/Volumes/TMP/Codex/memories_1.sqlite-shm' "$HOME/.codex/memories_1.sqlite-shm"
    _lnCodex '/Volumes/TMP/Codex/memories_1.sqlite-wal' "$HOME/.codex/memories_1.sqlite-wal"

    _lnCodex '/Volumes/TMP/Codex/queue_1.sqlite' "$HOME/.codex/queue_1.sqlite"
    _lnCodex '/Volumes/TMP/Codex/queue_1.sqlite-shm' "$HOME/.codex/queue_1.sqlite-shm"
    _lnCodex '/Volumes/TMP/Codex/queue_1.sqlite-wal' "$HOME/.codex/queue_1.sqlite-wal"

    _lnCodex '/Volumes/TMP/Codex/thread_history_1.sqlite' "$HOME/.codex/thread_history_1.sqlite"
    _lnCodex '/Volumes/TMP/Codex/thread_history_1.sqlite-shm' "$HOME/.codex/thread_history_1.sqlite-shm"
    _lnCodex '/Volumes/TMP/Codex/thread_history_1.sqlite-wal' "$HOME/.codex/thread_history_1.sqlite-wal"

    _lnCodex '/Volumes/TMP/Codex/turn_metadata_1.sqlite' "$HOME/.codex/turn_metadata_1.sqlite"
    _lnCodex '/Volumes/TMP/Codex/turn_metadata_1.sqlite-shm' "$HOME/.codex/turn_metadata_1.sqlite-shm"
    _lnCodex '/Volumes/TMP/Codex/turn_metadata_1.sqlite-wal' "$HOME/.codex/turn_metadata_1.sqlite-wal"

    unfunction _lnCodex
}

function openCodex() {
    open -a "/Applications/ChatGPT.app" --env TMPDIR=/Volumes/TMP/Codex/TMPDIR
}
