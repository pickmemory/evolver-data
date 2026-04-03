#!/bin/bash
# Evolver data auto sync script
cd ~/.local/share/evolver || exit 1

git add -A
if git diff --cached --quiet; then
  echo "[$(date)] No changes to commit."
  exit 0
fi

git commit -m "auto: evolution data sync $(date +%Y-%m-%d)"
git push origin main
echo "[$(date)] Synced."
