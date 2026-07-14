#!/usr/bin/env sh
# pingwa Stop hook: ping your WhatsApp when Claude Code finishes a turn.
#
# Opt-in: fires only when PINGWA_NOTIFY_ON_STOP is set (Stop fires on EVERY turn,
# so this would be noisy always-on). Set it for a long autonomous run, e.g.
#   PINGWA_NOTIFY_ON_STOP=1 PINGWA_KEY=pw_... claude ...
# Needs PINGWA_KEY (get one: send "join" on WhatsApp to the pingwa number).
# Never fails the turn: any error exits 0.
set -u
[ -n "${PINGWA_NOTIFY_ON_STOP:-}" ] || exit 0
[ -n "${PINGWA_KEY:-}" ] || exit 0

msg=$(python3 -c 'import sys,json
try:
    d=json.load(sys.stdin)
except Exception:
    d={}
cwd=d.get("cwd") or "?"
print("Claude Code finished a turn in "+cwd)' 2>/dev/null) || msg="Claude Code finished a turn"

printf '%s' "$msg" | uvx pingwa send - >/dev/null 2>&1 || true
exit 0
