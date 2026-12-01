#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title win
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🪟

# Documentation:
# @raycast.description Rearrange windows
# @raycast.author viktart
# @raycast.authorURL https://raycast.com/viktart

osascript -e 'tell application "System Events"' \
          -e 'key code 111 using {command down, option down, control down, shift down}' \
          -e 'end tell'
