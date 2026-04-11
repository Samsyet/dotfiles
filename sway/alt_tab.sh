#!/usr/bin/env bash

choice=$(
swaymsg -t get_tree |
jq -r '
recurse(.nodes[]?, .floating_nodes[]?) |
select(.type=="workspace") as $ws |
$ws.nodes[]?, $ws.floating_nodes[]? |
select(.name!=null) |
"\($ws.name) | \(.name) | \(.id)"
' | wofi --dmenu
)

id=$(echo "$choice" | awk -F'|' '{print $3}' | tr -d ' ')

[ -n "$id" ] && swaymsg "[con_id=$id]" focus
