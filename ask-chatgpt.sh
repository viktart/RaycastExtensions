#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Ask ChatGPT
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 👾
# @raycast.packageName AI
# @raycast.argument1 { "type": "text", "placeholder": "Prompt" }

# Documentation:
# @raycast.description Open a new ChatGPT chat in Firefox with the prompt
# @raycast.author viktart
# @raycast.authorURL https://viktart.com

# The prompt goes in the URL, so nothing is typed into the browser
# and the clipboard is left alone.
query=$(osascript -l JavaScript -e 'function run(argv) { return encodeURIComponent(argv[0]) }' "$1")
open -a Firefox "https://chatgpt.com/?q=${query}"
