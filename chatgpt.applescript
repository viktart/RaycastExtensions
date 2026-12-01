#!/usr/bin/osascript

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title chatgpt
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 👾
# @raycast.argument1 { "type": "text", "placeholder": "Placeholder" }

# Documentation:
# @raycast.description Open in Firefox and enter prompt
# @raycast.author viktart
# @raycast.authorURL https://viktart.com

on run argv
    if (count of argv) < 1 then
        return "No argument provided"
    end if
    set theMessage to item 1 of argv

    -- copy to clipboard
    set the clipboard to theMessage

    tell application "Firefox"
        activate
        -- open location "https://chat.openai.com?model=gpt-4"
        open location "https://chat.openai.com"
    end tell

    delay 2 -- Wait for the page to load; adjust the delay as needed

    tell application "System Events"
        tell process "Firefox"
            -- keystroke "tab" using {command down} -- This may need to be adjusted based on the actual focus behavior
            -- delay 1 -- Small delay to ensure the focus has moved
            keystroke theMessage -- The message you want to send
            keystroke return -- To send the message
        end tell
    end tell
end run

