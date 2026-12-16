#!/bin/bash
# Exits and prints new state files (QUESTION / READY_FOR_REVIEW / PR_OPENED) not yet in .seen
cd "$(dirname "$0")"; touch .seen
while :; do
  new=$(find . -mindepth 2 -maxdepth 2 \( -name 'QUESTION-*.md' -o -name 'READY_FOR_REVIEW-*.md' -o -name 'PR_OPENED.md' \) | sed 's|^\./||' | sort | grep -vxFf .seen)
  if [ -n "$new" ]; then sleep 5; echo "$new"; echo "$new" >> .seen; exit 0; fi
  sleep 20
done
