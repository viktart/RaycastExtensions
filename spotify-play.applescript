#!/usr/bin/osascript

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Spotify Play
# @raycast.mode silent

# Optional parameters:
# @raycast.icon ▶️
# @raycast.packageName Spotify

# Documentation:
# @raycast.description Start Spotify playback (launches Spotify if needed)
# @raycast.author viktart
# @raycast.authorURL https://viktart.com

tell application "Spotify" to play
