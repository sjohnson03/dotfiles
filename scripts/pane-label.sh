#!/usr/bin/env bash
# Show running command, or directory name if shell is active
cmd="$1"
dir="$2"
pane_pid="$3"

case "$cmd" in
    fish|bash|zsh|sh|"")
        echo "${dir##*/}"
        ;;
    acli)
        # Find the acli PID (direct child of pane shell)
        acli_pid=$(ps -eo pid,ppid,command | awk -v ppid="$pane_pid" '$2 == ppid && $3 == "acli" {print $1; exit}')
        # Check if rovodev is a child of acli
        if [ -n "$acli_pid" ] && ps -eo pid,ppid,command | awk -v ppid="$acli_pid" '$2 == ppid' | grep -q "rovodev"; then
            echo "rovodev"
        else
            echo "acli"
        fi
        ;;
    *)
        echo "$cmd"
        ;;
esac
