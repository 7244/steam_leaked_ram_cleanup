#!/bin/sh

uid=$(id -u)

rm -f "/dev/shm/u${uid}-Shm_"*
rm -f "/dev/shm/u${uid}-Valve"*
rm -rf /tmp/.com.valvesoftware.Steam.*
rm -rf /tmp/steam*
rm -f /tmp/gameoverlay_ui.txt /tmp/gameoverlay_ui.previous.txt
