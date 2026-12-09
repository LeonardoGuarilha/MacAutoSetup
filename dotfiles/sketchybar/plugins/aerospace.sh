#!/usr/bin/env bash
# Destaca o workspace do AeroSpace em foco.
# $1 = id do workspace deste item; $FOCUSED_WORKSPACE vem do evento
# aerospace_workspace_change (no startup buscamos direto no aerospace).

FOCUSED="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}"

if [ "$1" = "$FOCUSED" ]; then
  sketchybar --set "$NAME" background.drawing=on
else
  sketchybar --set "$NAME" background.drawing=off
fi
