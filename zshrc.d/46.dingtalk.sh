mkdir -p \
    '/Volumes/TMP/DingTalk/Library/Containers/5ZSL2CJU2T.com.dingtalk.mac/Data/Library/Application Support/DingTalkMac/log'

function lnDingTalk() {
    if ! isRAMDisk /Volumes/TMP; then
        echo "Error: /Volumes/TMP is not a RAM Disk." >&2
        return 1
    fi

    function _lnDingTalk() {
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

    _lnDingTalk '/Volumes/TMP/DingTalk/Library/Containers/5ZSL2CJU2T.com.dingtalk.mac/Data/Library/Application Support/DingTalkMac/log' "$HOME/Library/Containers/5ZSL2CJU2T.com.dingtalk.mac/Data/Library/Application Support/DingTalkMac/log"

    unfunction _lnDingTalk
}
