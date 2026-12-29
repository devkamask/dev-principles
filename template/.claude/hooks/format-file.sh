#!/usr/bin/env bash
# Usage: format-file.sh <file>
# Run by the Claude Code PostToolUse hook after every Edit/Write (see .claude/settings.json).
# Picks a formatter by file type. A tool that is not installed is skipped.
# Exit 2 + stderr when errors remain, so the agent sees and fixes them.
f=$1
root=$(cd "$(dirname "$0")/../.." && pwd) || exit 0

[ -f "$f" ] || exit 0
case "$f" in
"$root"/.claude/skills/*) exit 0 ;; # skills, most of them third-party
"$root"/*) ;;
*) exit 0 ;; # outside the project
esac

errors=""
# run <command...>: collect the output of a failed command, skip a missing one
run() {
    local out
    command -v "$1" >/dev/null 2>&1 || return 0
    out=$("$@" 2>&1) || errors+="$out"$'\n'
}

# One branch per file type of the project, for example:
# *.ext) run formatter --write "$f" ;;
case "$f" in
*) ;; # {{formatters of the project, above this line}}
esac

if [ -n "$errors" ]; then
    printf '%s' "$errors" >&2
    exit 2
fi
