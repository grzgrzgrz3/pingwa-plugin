# pingwa — Claude Code plugin

**WhatsApp alerts and questions from any tool or agent, to you and your team.**
This plugin pings your WhatsApp when Claude Code finishes a task or needs you. No app,
no dashboard — a `pw_...` key and you're done.

- **When Claude needs you** (permission prompt / waiting) → WhatsApp ping. On by default.
- **When Claude finishes a turn** → WhatsApp ping. Opt-in (`PINGWA_NOTIFY_ON_STOP=1`).
- **Two-way** (optional): add the [pingwa MCP server](https://pingwa.dev/llms.txt)
  so Claude can `ask` you a question and get your reply — free text or a tap. With a
  team, `to: "team"` reaches everyone who joined and `ack` adds an "On it" button.

## Install

```
/plugin marketplace add grzgrzgrz3/pingwa-plugin
/plugin install pingwa@pingwa-plugin
```

Then run `/pingwa:setup` and follow the steps (get a key by sending "join plugin" on
WhatsApp, export `PINGWA_KEY`, test with `uvx pingwa send "hi"`).

## How it works

The plugin ships two hooks (`hooks/hooks.json`) that call the `uvx pingwa` CLI:

| Hook | Fires | Gate |
|---|---|---|
| `Notification` | Claude needs you (permission/idle) | `PINGWA_KEY` set; off with `PINGWA_NOTIFY_ON_PROMPT=0` |
| `Stop` | End of every Claude turn | opt-in: `PINGWA_NOTIFY_ON_STOP=1` |

Requirements: `uv`/`uvx` on PATH and `PINGWA_KEY` in the environment. Hooks never
fail your session — any error exits 0.

## Privacy

Messages go **only** to the phone that owns the key. Message text, keys and phone
numbers are never logged by pingwa; see https://pingwa.dev/privacy.
