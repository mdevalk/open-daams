#!/bin/sh
# PreToolUse hook for `git push`: run the CI checks locally and block the push if they fail.
cd "$CLAUDE_PROJECT_DIR" || exit 0
out=$(npm run --silent ci:local 2>&1) && exit 0
printf '%s\n' "$out" | tail -n 60 | jq -Rs '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "deny", permissionDecisionReason: ("Local CI checks (npm run ci:local) failed; fix before pushing:\n" + .)}}'
