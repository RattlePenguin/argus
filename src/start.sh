#!/bin/bash
set -e

Xvfb $DISPLAY -screen 0 $RESOLUTION &
sleep 1

fluxbox &
sleep 1

x11vnc -display $DISPLAY -forever -shared -nopw -rfbport 6768 &

wait
