#!/usr/bin/bash
# Seed the minimal Hyprland config into each real user's home once.
# Copies only when the destination is missing, so user edits survive.
# New users get the config via /etc/skel instead.
set -euo pipefail

getent passwd | awk -F: '$3 >= 1000 && $7 !~ /(nologin|false)$/{print $1":"$6}' |
while IFS=: read -r user home; do
    dest="$home/.config/hypr/hyprland.conf"
    if [ ! -e "$dest" ]; then
        install -D -m 0644 -o "$user" -g "$(id -gn "$user")" \
            /etc/skel/.config/hypr/hyprland.conf "$dest"
        echo "hyprland-seed: installed config for $user"
    fi
done
