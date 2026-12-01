# Raycast Script Commands

Personal [Raycast script commands](https://github.com/raycast/script-commands) for macOS.

## Commands

| Command | File | What it does |
| --- | --- | --- |
| Ask Claude | `ask-claude.sh` | Opens a new Claude chat in Firefox with your prompt |
| Ask ChatGPT | `ask-chatgpt.sh` | Opens a new ChatGPT chat in Firefox with your prompt |
| Search Google | `google-search.sh` | Searches Google in a new Safari tab |
| Spotify Play | `spotify-play.applescript` | Starts Spotify playback |
| Spotify Pause | `spotify-pause.applescript` | Pauses Spotify, but only if it's already running |
| Play / Pause | `media-play-pause.applescript` | Presses ⌘⌥Y, the global play/pause shortcut |
| Arrange Windows | `arrange-windows.sh` | Restores the window layout with Display Maid by pressing ⌃⌥⇧⌘F12 |

## Setup

1. Clone this repo.
2. In Raycast, open **Settings → Extensions → Script Commands → Add Directories** and choose the cloned folder.
3. Make sure the scripts can be run: `chmod +x *.sh *.applescript`.

## Permissions

The first time you run each command, macOS will ask for permission:

- **Accessibility** (for Raycast): needed by *Play / Pause* and *Arrange Windows*, because they press keyboard shortcuts.
- **Automation** (for Raycast to control Spotify): needed by the Spotify commands.

## Notes

- The AI and Google commands put your text in the URL, so nothing is typed into the browser and your clipboard isn't touched.
- *Arrange Windows* needs Display Maid running, with ⌃⌥⇧⌘F12 set as its shortcut for restoring a layout.
- *Play / Pause* only presses ⌘⌥Y. Another app must have that shortcut bound to play/pause.

See [IDEAS.md](IDEAS.md) for commands that might be added later.
