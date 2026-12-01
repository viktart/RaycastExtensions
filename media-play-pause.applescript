#!/usr/bin/osascript

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Play / Pause
# @raycast.mode silent

# Optional parameters:
# @raycast.icon ⏯️
# @raycast.packageName Media

# Documentation:
# @raycast.description Press ⌘⌥Y, the global play/pause shortcut
# @raycast.author viktart
# @raycast.authorURL https://viktart.com

# Sends ⌘⌥Y (key code 16 = Y). Another app must have this bound to
# play/pause for it to do anything.
# Needs Accessibility permission for Raycast.
tell application "System Events"
    key code 16 using {command down, option down}
end tell
