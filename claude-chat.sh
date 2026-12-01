#!/usr/bin/osascript
# @raycast.schemaVersion 1
# @raycast.title claude
# @raycast.mode silent
# @raycast.icon 🤖
# @raycast.argument1 { "type": "text", "placeholder": "Placeholder" }

# @raycast.description Open in Firefox and enter prompt
# @raycast.author viktart
# @raycast.authorURL https://viktart.com

on run argv
    if (count of argv) < 1 then
        return "No argument provided"
    end if

    set theMessage to item 1 of argv
    set the clipboard to theMessage

    tell application "Firefox"
        activate
        open location "https://claude.ai/new"
    end tell

    delay 2

    tell application "System Events"
        tell process "Firefox"
            keystroke theMessage
            keystroke return
        end tell
    end tell
end run