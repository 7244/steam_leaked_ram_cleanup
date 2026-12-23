#!/bin/sh

clean() {
  for f; do
    find "$f" -exec fuser -s {} \; -print 2>/dev/null | grep -q . || rm -rf "$f"
  done
}

uid=$(id -u)

clean "/dev/shm/u${uid}-Shm_"*
clean "/dev/shm/u${uid}-Valve"*
clean /tmp/.com.valvesoftware.Steam.*
clean /tmp/steam*
clean /tmp/gameoverlay_ui.txt /tmp/gameoverlay_ui.previous.txt
