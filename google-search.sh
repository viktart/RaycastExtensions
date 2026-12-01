#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Search Google
# @raycast.mode silent

# Optional parameters:
# @raycast.icon ./icons/google.png
# @raycast.packageName Web
# @raycast.argument1 { "type": "text", "placeholder": "Search Google..." }

# Documentation:
# @raycast.description Search Google in a new Safari tab
# @raycast.author viktart
# @raycast.authorURL https://viktart.com

query=$(osascript -l JavaScript -e 'function run(argv) { return encodeURIComponent(argv[0]) }' "$1")
open -a Safari "https://www.google.com/search?q=${query}"
