# pingwa — Claude Code plugin marketplace

Ping your **WhatsApp** when Claude Code finishes a task or needs you — and reply
right from the chat. Runs on the official Meta Cloud API, so it never touches or
risks your personal WhatsApp account.

## Install

```
/plugin marketplace add grzgrzgrz3/pingwa-plugin
/plugin install pingwa@pingwa-plugin
```

Then run `/pingwa:setup`: send `join plugin` on WhatsApp to get a `pw_...` key, export
`PINGWA_KEY`, and you're done. Full plugin docs: [`plugins/pingwa/README.md`](plugins/pingwa/README.md).

## What you get

- **Notification hook** — Claude needs you (permission / idle) → WhatsApp ping (on by default).
- **Stop hook** — end of a Claude turn → WhatsApp ping (opt-in via `PINGWA_NOTIFY_ON_STOP=1`).
- **Two-way** (optional) — add the [pingwa MCP server](https://pingwa.dev/llms.txt) so
  Claude can `ask` you a question and get your reply (free text or a tap).

Hooks call the `uvx pingwa` CLI ([`pingwa` on PyPI](https://pypi.org/project/pingwa/),
MIT client, source at [pingwa-client](https://github.com/grzgrzgrz3/pingwa-client)).
Requirements: `uv`/`uvx` on PATH and `PINGWA_KEY` in the environment. Hooks never
fail your session — any error exits 0.

## Skill for OpenClaw

[`skills/whatsapp-approval`](skills/whatsapp-approval/SKILL.md) is a skill for OpenClaw
agents. It is one text file that uses `curl`.

- **Ask** — before the agent spends money, deletes or publishes something, you get a
  question with buttons on WhatsApp. No answer means not approved.
- **Notify** — you get one WhatsApp message when a job is done or fails.

To get a key, open [pingwa.dev/join/clawhub](https://pingwa.dev/join/clawhub) on your phone.
The setup steps are in the skill.

## Privacy

Messages go **only** to the phone that owns the key. Message text, keys and phone
numbers are never logged. See [pingwa.dev/privacy](https://pingwa.dev/privacy).

---

Service: [pingwa.dev](https://pingwa.dev) · maintained by Grzegorz Grzywacz.
