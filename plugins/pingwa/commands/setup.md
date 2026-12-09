---
name: setup
description: Set up pingwa WhatsApp notifications — get an API key and wire the hooks
---

Help the user connect pingwa so Claude Code can ping their WhatsApp when it
finishes or needs them. Do this conversationally, one step at a time:

1. **Get an API key (once, from a phone).** Tell the user to open this link on the
   phone they want notified and send the prefilled "join plugin" message:
   `https://pingwa.dev/join/plugin` (it opens WhatsApp with the message filled in).
   pingwa replies on WhatsApp with a `pw_...` API key. An agent cannot do this
   step — the human taps it. If they already have a key, skip to step 2.

2. **Store the key.** Ask the user to add it to their shell environment so hooks and
   the CLI can read it (never paste the raw key into a file in the repo):
   ```sh
   export PINGWA_KEY=pw_...        # add to ~/.bashrc or ~/.zshrc
   ```

3. **Choose when to get pinged:**
   - **When Claude needs you** (permission prompts, waiting for input) — on by default
     once `PINGWA_KEY` is set. Disable with `PINGWA_NOTIFY_ON_PROMPT=0`.
   - **When Claude finishes a turn** — opt-in, because Stop fires on every turn. Set
     `PINGWA_NOTIFY_ON_STOP=1` for a long autonomous run only.

4. **Test it.** Run:
   ```sh
   uvx pingwa send "pingwa is wired into Claude Code ✅"
   ```
   Confirm the message arrived on WhatsApp. If `uvx` is missing, install `uv`
   (https://docs.astral.sh/uv/) — the CLI is `uvx pingwa`.

5. **Two-way (optional).** Mention they can also add the pingwa MCP server so Claude
   can ASK them questions and get the reply back (free text or buttons). Config is at
   `https://pingwa.dev/llms.txt` under "MCP tools".

Keep it short. If `$PINGWA_KEY` is already set in the environment, tell them setup is
done and just run the step-4 test.
