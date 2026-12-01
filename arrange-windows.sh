#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Arrange Windows
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🪟
# @raycast.packageName System

# Documentation:
# @raycast.description Restore the window layout with Display Maid
# @raycast.author viktart
# @raycast.authorURL https://viktart.com

# Sends ⌃⌥⇧⌘F12 (key code 111 = F12), the global shortcut set in
# Display Maid (Mac App Store) for restoring a window layout.
# Needs Accessibility permission for Raycast.
osascript -e 'tell application "System Events" to key code 111 using {command down, option down, control down, shift down}'
