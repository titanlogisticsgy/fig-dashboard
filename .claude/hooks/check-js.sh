#!/bin/bash
# PostToolUse hook: syntax-check any .js file Claude edits or writes.
# This repo has no build step or tests, so this is the only automatic
# guard against shipping a dashboard that dies on load.
file=$(jq -r '.tool_input.file_path // empty' 2>/dev/null)
if [[ "$file" == *.js && -f "$file" ]]; then
  if ! err=$(node --check "$file" 2>&1); then
    echo "Syntax error in $file:" >&2
    echo "$err" >&2
    exit 2
  fi
fi
exit 0
