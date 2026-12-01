#!/usr/bin/osascript

# @raycast.schemaVersion 1
# @raycast.title google
# @raycast.icon ./google.png
# @raycast.mode silent
# @raycast.packageName Safari
# @raycast.argument1 { "type": "text", "placeholder": "Search Google..." }

on run argv
    set query to item 1 of argv
    set searchURL to "https://www.google.com/search?q=" & query

    tell application "Safari"
        activate
        
        if (count of windows) = 0 then
            make new document with properties {URL:searchURL}
        else
            tell front window
                set newTab to make new tab with properties {URL:searchURL}
                set current tab to newTab
            end tell
        end if
    end tell
end run
