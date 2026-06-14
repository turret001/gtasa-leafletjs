#!/usr/bin/env bash
#
# notify-telegram.sh — send a message to a Telegram chat via a bot.
#
# Usage:
#   ./scripts/notify-telegram.sh "your message here"
#
# Requirements (configure in your environment, NOT in this file):
#   - TELEGRAM_BOT_TOKEN : bot token from @BotFather, provided as an env secret.
#   - api.telegram.org   : must be on the environment's network egress allowlist.
#
# Optional:
#   - TELEGRAM_CHAT_ID   : numeric chat ID to message. Falls back to the default
#                          below if unset. A chat ID is not a secret.
#
# The token is read from the environment and is never stored in this file.

set -euo pipefail

DEFAULT_CHAT_ID="5865481990"
CHAT_ID="${TELEGRAM_CHAT_ID:-$DEFAULT_CHAT_ID}"

if [[ -z "${TELEGRAM_BOT_TOKEN:-}" ]]; then
  echo "error: TELEGRAM_BOT_TOKEN is not set in the environment." >&2
  echo "       Add it as an env secret and allowlist api.telegram.org." >&2
  exit 1
fi

if [[ $# -lt 1 || -z "$1" ]]; then
  echo "usage: $0 \"message text\"" >&2
  exit 2
fi

curl -fsS --max-time 15 \
  "https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/sendMessage" \
  --data-urlencode "chat_id=${CHAT_ID}" \
  --data-urlencode "text=$1" \
  >/dev/null

echo "sent."
