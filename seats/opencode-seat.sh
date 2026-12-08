#!/usr/bin/env bash
# Launch OpenCode for one BAND seat with that seat's permission profile.
# BAND spawn command: opencode-seat.sh <planner|builder|reviewer>  (we add "acp")
here="$(cd "$(dirname "$0")/.." && pwd)"
export NO_PROXY=127.0.0.1,localhost no_proxy=127.0.0.1,localhost
# a seat must never hang on a foreground server: cap every shell command at 90 s
export OPENCODE_EXPERIMENTAL_BASH_DEFAULT_TIMEOUT_MS=90000
case "$1" in
  planner|builder|reviewer)
    export OPENCODE_CONFIG="$here/config/opencode.$1.json"; shift
    [ $# -eq 0 ] && set -- acp ;;
esac
exec opencode "$@"
