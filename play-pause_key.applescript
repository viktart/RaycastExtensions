#!/usr/bin/osascript

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title play / pause
# @raycast.mode silent

# Optional parameters:
# @raycast.icon ??

# Documentation:
# @raycast.description press play/pause button

tell application "System Events"
    key code 16 using {command down, option down}
end tell

