#!/usr/bin/env bash
# find-it.sh: search your ReMynd screen history, then print the screen text
# around the newest hit.
#
# Usage: ./find-it.sh "words you remember" [minutes-either-side]
#
# Needs the remynd CLI (ReMynd desktop app, Settings > Integrations).
set -euo pipefail

REMYND="${REMYND:-$(command -v remynd || echo "$HOME/.local/bin/remynd")}"
query="${1:?usage: find-it.sh \"words you remember\" [minutes]}"
minutes="${2:-4}"

echo "## Search: $query"
hits="$("$REMYND" search "$query" 10)"
echo "$hits"

# Take the first timestamp that looks like YYYY-MM-DD HH:MM from the hits.
ts="$(printf '%s\n' "$hits" | grep -Eo '[0-9]{4}-[0-9]{2}-[0-9]{2}[ T][0-9]{2}:[0-9]{2}' | head -n 1 || true)"
if [[ -z "$ts" ]]; then
  echo "(no timestamp found in the results; try fewer or different words)"
  exit 0
fi

echo
echo "## Around $ts"
"$REMYND" moment "${ts/T/ }" "$minutes"
