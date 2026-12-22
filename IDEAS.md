# Ideas for new script commands

Before building one, check whether Raycast already does it. Quicklinks, Window Management, Clipboard History, Snippets and the Store extensions cover a lot.

## AI & web

- [ ] **Ask AI (dropdown):** one command with a `dropdown` argument (Claude / ChatGPT / Perplexity) instead of one command per service.
- [ ] **Copy tab as Markdown link:** read the front Safari tab's title and URL, then copy `[title](url)`. Safari is easier than Firefox, which supports AppleScript poorly.
- [ ] **Summarise current page:** send the front tab's URL to Claude with a "summarise this" prompt.

## Spotify & media

- [ ] **Now playing:** an `inline` mode command with `@raycast.refreshTime 10s` that shows the current track in Raycast's root search.
- [ ] **Copy current track link:** `tell application "Spotify" to get spotify url of current track`, converted to an `open.spotify.com` link.
- [ ] **Volume up / down / set:** `tell application "Spotify" to set sound volume to …`.

## iOS development

- [ ] **Open deep link in Simulator:** `xcrun simctl openurl booted "$1"`.
- [ ] **Simulator dark mode toggle:** `xcrun simctl ui booted appearance dark|light`.
- [ ] **Simulator screenshot to Desktop:** `xcrun simctl io booted screenshot ~/Desktop/sim-$(date +%s).png`.
- [ ] **Clear DerivedData:** `rm -rf ~/Library/Developer/Xcode/DerivedData/*`, with `@raycast.needsConfirmation true`.
- [ ] **Open the current Finder folder in Xcode, VS Code or Terminal.**

## Developer utilities

- [ ] **Kill port:** `lsof -ti :"$1" | xargs kill` for stuck dev servers.
- [ ] **Force quit app:** `pkill -9 -ix "$1"` for a hung app, with `@raycast.needsConfirmation true` because unsaved work is lost. A script can't add a force quit option to Raycast's own quit command, so this would be a separate command. Check first whether Raycast or the Store's Kill Process extension is enough.
- [ ] **Clipboard transforms:** prettify JSON, URL-encode/decode, Base64 encode/decode, strip formatting.
- [ ] **Generators:** UUID, random password, or Unix timestamp, copied to the clipboard and shown with `compact` mode.
- [ ] **Show local and public IP:** `ipconfig getifaddr en0` + `curl -s https://ifconfig.me`.

## System toggles

- [ ] **Dark mode:** `tell application "System Events" to tell appearance preferences to set dark mode to not dark mode`.
- [ ] **Show hidden files in Finder:** `defaults write com.apple.finder AppleShowAllFiles -bool …; killall Finder`.
- [ ] **Hide desktop icons:** for screen sharing (`com.apple.finder CreateDesktop`).
- [ ] **Keep awake:** start or stop `caffeinate -d`.

## Notes & tasks

- [ ] **Quick capture to Obsidian:** append to today's daily note via an `obsidian://` link.
- [ ] **Quick add to Todoist:** natural-language task through the Todoist API (keep the token in the Keychain, not in the repo).
