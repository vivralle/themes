#!/bin/bash
WIDTH=15
SEP="   •   "
title=""
offset=0
tick=0

while true; do
  if [ $((tick % 4)) -eq 0 ]; then
    new=$(playerctl metadata --format '{{title}}' 2>/dev/null)
    if [ "$new" != "$title" ]; then
      title="$new"
      offset=0
    fi
  fi
  tick=$((tick + 1))

  if [ ${#title} -le $WIDTH ]; then
    echo "$title"
  else
    padded="$title$SEP"
    doubled="$padded$padded"
    echo "${doubled:$offset:$WIDTH}"
    offset=$(( (offset + 1) % ${#padded} ))
  fi
  sleep 0.25
done
