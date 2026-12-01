#!/usr/bin/env bash
set -eou pipefail

trim() {
    local value=$1
    value=${value#"${value%%[![:space:]]*}"}
    value=${value%"${value##*[![:space:]]}"}
    printf '%s' "$value"
}

hyprctl activewindow | grep -E "initialTitle|initialClass" | while IFS=: read -r KEY VALUE; do
    notify-send "$(trim "$KEY")" "$(trim "$VALUE")" -a "Active Window Title"
done
