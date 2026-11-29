# `remynd` CLI examples: search what was on your screen from the terminal

Copy-paste examples for the `remynd` command, the CLI that ships inside [ReMynd](https://remyndai.com), a desktop app that gives your computer a photographic memory, for you and your AI agents.

Use these to:

- search what was on your screen
- find something you saw on your computer last week
- see what you worked on each day, and which apps took your time
- hand the same history to Claude Code, Codex or any agent that can run a shell command

Full reference: [remyndai.com/cli](https://remyndai.com/cli/). A prompt you can paste into an agent: [remyndai.com/cli/llms.txt](https://remyndai.com/cli/llms.txt).

## Before you start

The CLI is not a separate download. It ships inside the ReMynd desktop app (Mac, or Windows 11 x64 or arm64).

1. [Download ReMynd](https://remyndai.com/) and install it.
2. Grant screen-recording permission and let it record. There is nothing to search until it has been running. ReMynd captures from the moment you install it; it cannot recover earlier work.
3. In ReMynd, open **Settings → Integrations** and turn on the **Claude** switch or the **Codex & ChatGPT** switch.

That puts a stable command on your machine:

| | Path |
| --- | --- |
| Mac | `~/.local/bin/remynd` |
| Windows | `%USERPROFILE%\.local\bin\remynd.exe` |

macOS does not put `~/.local/bin` on your PATH by default. Either use the full path, or add it (zsh):

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc && source ~/.zshrc
```

Check it works:

```bash
remynd help
remynd status
```

`remynd help` (or `remynd.exe help`) is the live list for your install. If anything below disagrees with it, your install wins.

## Find something you saw on your computer last week

```bash
# Full-text search of what has been on screen, newest first
remynd search "stripe webhook"

# More results (positional or --limit, max 1000)
remynd search "design review" 100
remynd search "design review" --limit 200   # (Mac)

# A hit gives you a timestamp. Read the screen text around it:
remynd text "2026-11-20 14:05" "2026-11-20 14:20"

# Or see the window in focus at that moment, with 4 minutes either side
remynd moment "2026-11-20 14:10"
remynd moment "2026-11-20 14:10" 10
```

Tips:

- Quote multi-word queries. Start specific, then drop words if there are no hits.
- `search` does not take a date range. To narrow by time, use `day` or `text`.
- `AND`, `OR` and `NOT` (uppercase) work as search operators, and `NEAR(word1 word2)` finds words close together.
- OCR can be messy, and a timestamp is when something was on screen, not when the event it describes happened.

## What did I work on each day?

```bash
remynd day 2026-11-24          # reconstruct a day
remynd text "2026-11-24 13:00" "2026-11-24 17:00"   # then read the hours that matter
```

## Track which apps I used

```bash
remynd apps        # where your time went, last 7 days
remynd apps 1      # last day
remynd apps 30     # last 30 days
```

## Where did I leave off?

```bash
remynd now          # app and window in focus at the latest recorded moment
remynd recent       # last 2 hours of activity, last 30 minutes of screen text
remynd recent 60    # last 60 minutes for every section (Mac)
```

## Search what was said on a call

Screen search cannot hear. Words said out loud live in the call commands:

```bash
remynd calls             # calls recorded and transcribed, last 14 days
remynd calls 90          # wider window
remynd heard "pricing"   # full-text search across call transcripts
remynd call last         # one call in full, one line per utterance
```

## Times

Times are in your computer's time zone. Accepted forms include:

```bash
remynd text "2026-11-24 09:30" "2026-11-24 10:00"
remynd text "21:30"                  # today
remynd text "9:30 pm"                # today
remynd moment "yesterday 21:30"
```

Quote times that contain spaces.

## Several profiles on one machine

```bash
remynd profiles                       # list them
remynd profile "the-name-it-listed"   # remember one
remynd --profile "other-name" status  # use one for a single command
```

## Exit codes

| Code | Meaning |
| --- | --- |
| 2 | Several profiles exist; pick one with `remynd profile` |
| 3 | The named profile was not found |
| 4 | Part of the answer could not be read; stderr says why |

## Use it from Claude Code or Codex

Turning on the Claude switch gives Claude Code a ReMynd skill, and it can run the CLI itself. With Codex on, it can run the same commands. Ask in plain language:

```
> what was that error I hit before lunch?
> what did I work on yesterday afternoon?
> which apps took most of my time this week?
```

For MCP clients (Claude Desktop on Mac, Codex, the ChatGPT desktop app), see [screen-memory-mcp-for-ai-agents](https://github.com/move37-com/screen-memory-mcp-for-ai-agents).

## Privacy, in one place

- Reading your history with the CLI does not upload it. Two commands publish a share link, and only when you run them: `remynd clip share`, and `remynd snippet create` after you press Share in ReMynd. Recordings are stored on your computer by default, and ReMynd does not sell user data.
- Optional sync stays off until you turn it on.
- By default, credential-shaped strings (API keys, tokens, `password=` values, card numbers) are redacted in CLI text. Screen frames are not redacted.
- An agent you connect uses its own model. What it reads may be sent to that model under your account, the same way anything you paste into it would be.

More: [remyndai.com/security](https://remyndai.com/security/).

## Examples in this repo

- [`examples/find-it.sh`](examples/find-it.sh): search, then print the screen text around the newest hit.

## License

The example files in this repo are MIT licensed. ReMynd itself is a separate app from [remyndai.com](https://remyndai.com/).
