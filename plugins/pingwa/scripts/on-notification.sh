#!/usr/bin/env sh
# pingwa Notification hook: ping your WhatsApp when Claude Code needs you —
# a permission prompt, idle input, or "waiting for you". This is the moment you
# actually want a ping, so it fires whenever PINGWA_KEY is set. Disable it for a
# session with PINGWA_NOTIFY_ON_PROMPT=0 (or just unset PINGWA_KEY).
# Needs PINGWA_KEY (send "join" on WhatsApp to the pingwa number). Never fails: exits 0.
set -u
[ -n "${PINGWA_KEY:-}" ] || exit 0
[ "${PINGWA_NOTIFY_ON_PROMPT:-1}" = "0" ] && exit 0

msg=$(python3 -c 'import sys,json
try:
    d=json.load(sys.stdin)
except Exception:
    d={}
detail=d.get("message") or d.get("type") or "input needed"
print("Claude Code needs you: "+detail)' 2>/dev/null) || msg="Claude Code needs your input"

printf '%s' "$msg" | uvx pingwa send - >/dev/null 2>&1 || true
exit 0
