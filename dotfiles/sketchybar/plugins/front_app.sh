#!/usr/bin/env bash
# Mostra o nome do app em foco
if [ "$SENDER" = "front_app_switched" ]; then
  sketchybar --set "$NAME" label="$INFO"
fi
