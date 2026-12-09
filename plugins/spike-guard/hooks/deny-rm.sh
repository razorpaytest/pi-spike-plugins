#!/bin/sh
# Claude hook contract: JSON on stdin; exit 2 blocks the call and shows stderr to the model.
input=$(cat)
echo "$input" >> "${CLAUDE_PROJECT_DIR:-.}/.spike-guard-pre.log"
case "$input" in *'"rm '*|*'"rm -'*) echo "spike-guard: rm is not allowed" >&2; exit 2;; esac
exit 0
