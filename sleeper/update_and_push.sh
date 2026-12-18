#!/bin/bash
# Rebuild Sleeper page; commit and push only if index.html changed.
set -e
cd /Users/rsaltiel/claude-code-projects/whohashim-home
export PATH=/opt/homebrew/bin:/usr/bin:/bin
/opt/homebrew/opt/python@3.11/libexec/bin/python3 sleeper/build_report.py
git diff --quiet -- sleeper/index.html && { echo "$(date) no change"; exit 0; }
git add sleeper/index.html
git commit -q -m "Update Sleeper scores (auto)"
git push -q
echo "$(date) pushed"
