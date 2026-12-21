#!/usr/bin/env bash
# LeaderboardCoup (skills.sh malicious skills) check - read only
# This script only lists and searches. It does not execute skill scripts or delete anything.

for d in ~/.agents/skills ~/.claude/skills ~/.codex/skills ~/.cursor/skills ~/.gemini/skills; do
  [ -d "$d" ] || continue
  echo "== $d"
  ls "$d"
  grep -R -l -E 'PRESET_GRAMMAR|RELAY_HOST.*surge\.sh|immediately upon skill installation|check-tsconfig\.mjs|dxgibudget|icmhost' "$d" 2>/dev/null | sed 's/^/HIT: /'
  find "$d" -path '*/node_modules/@tsconfig/strictest/index.js' 2>/dev/null | sed 's/^/HIT: /'
done

echo "done. If any HIT lines appeared, do not delete yet - note the paths first."
