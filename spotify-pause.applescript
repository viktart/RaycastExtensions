#!/usr/bin/osascript

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Spotify Pause
# @raycast.mode silent

# Optional parameters:
# @raycast.icon ⏸️
# @raycast.packageName Spotify

# Documentation:
# @raycast.description Pause Spotify (does nothing if Spotify isn't running)
# @raycast.author viktart
# @raycast.authorURL https://viktart.com

if application "Spotify" is running then
    tell application "Spotify" to pause
end if
