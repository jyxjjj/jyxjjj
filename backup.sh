#!/bin/zsh -i -l

set -e

BASE_DIR=$HOME/www/UserConfigs

rsync $HOME/.zshrc $BASE_DIR/.zshrc
rsync --delete $HOME/zshrc.d/ $BASE_DIR/zshrc.d/

rsync --delete $HOME/.codex/rules/ $BASE_DIR/.codex/rules/
rsync --delete $HOME/.codex/pets/ $BASE_DIR/.codex/pets/
rsync --delete --exclude='/.system/' $HOME/.codex/skills/ $BASE_DIR/.codex/skills/
rsync $HOME/.codex/AGENTS.md $BASE_DIR/.codex/AGENTS.md

rsync $HOME/.gnupg/gpg-agent.conf $BASE_DIR/.gnupg/gpg-agent.conf
rsync $HOME/.gnupg/gpg.conf $BASE_DIR/.gnupg/gpg.conf
rsync $HOME/.gnupg/dirmngr.conf $BASE_DIR/.gnupg/dirmngr.conf

rsync $HOME/.ssh/config $BASE_DIR/.ssh/config

rsync $HOME/.gitconfig $BASE_DIR/.gitconfig

rsync $HOME/.markdownlint.json $BASE_DIR/.markdownlint.json

rsync $HOME/www/nvm/default-packages $BASE_DIR/nvm/default-packages

rsync $HOME/.npmrc $BASE_DIR/.npmrc

rsync $HOME/www/JetBrains/*.app.vmoptions $BASE_DIR/JetBrains

osascript -l JavaScript - "$HOME/Library/Preferences/com.apple.Terminal.plist" "$BASE_DIR/HKCU/Library/Preferences/com.apple.Terminal.plist" <<'JXA'
ObjC.import('Foundation')

function run([source, target]) {
    const plist = $.NSMutableDictionary.dictionaryWithContentsOfFile(source)
    plist.removeObjectsForKeys(
        $(
            [
                'NSOSPLastRootDirectory',
                'LastTerminalStartTime',
                'TTSettingsSnapshotSent',
                'NSWindow Frame TTAppPreferences',
                'NSWindow Frame TTInspector',
                'NSWindow Frame TTWindow',
                'NSWindow Frame TTWindow DESMG',
                'NSWindow Frame TTWindow Novel',
                'NSWindowTabbingShoudShowTabBarKey-TTWindow-TTWindowController-TTWindowController-VT-FS',
                'TTAppPreferences Selected Tab',
                'TTInspector Selected Pane',
                'NSWindow Frame NSColorPanel',
                'NSWindow Frame NSFontPanel',
                'NSWindow Frame NSNavPanelAutosaveName',
                'NSWindow Frame New Command Panel',
                'NSNavPanelExpandedSizeForOpenMode',
                'NSNavPanelExpandedSizeForSaveMode',
                'NSNavPanelExpandedStateForSaveMode',
                'NSSplitView Subview Frames NSColorPanelSplitView',
                'NSColorPanelMode',
                'NSColorPickerPageableNameListDefaults',
                'NSColorPickerPreferredRGBEntryMode',
                'NSColorPickerSlidersDefaults',
                'NSFontPanelAttributes',
                'NSToolbar Configuration com.apple.NSColorPanel'
            ]
        )
    )

    const xml = $.NSPropertyListSerialization.dataWithPropertyListFormatOptionsError(plist, $.NSPropertyListXMLFormat_v1_0, 0, null)
    if (!xml.isEqualToData($.NSData.dataWithContentsOfFile(target))) {
        if (!xml.writeToFileAtomically(target, true)) {
            throw Error('Failed to write ' + target)
        }
    }
}
JXA

rsync --delete $HOME/Library/Services/ $BASE_DIR/HKCU/Library/Services/

rsync /Library/LaunchDaemons/com.desmg.zshrc_Apple_Terminal_Remover.plist $BASE_DIR/HKLM/Library/LaunchDaemons/com.desmg.zshrc_Apple_Terminal_Remover.plist

"$BASE_DIR/copyright.sh"

if [[ $TERM_PROGRAM == "Apple_Terminal" ]]; then
    code $BASE_DIR/
fi

git a

githubdesktop .
