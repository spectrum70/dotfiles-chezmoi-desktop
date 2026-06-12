#!/bin/zsh

# Process
# 1 - zprofile create dbus session and creates unique DBUS_SESSION_BUS_ADDRESS
# 2 - wayfire uses this variable

killall -9 xdg-desktop-portal xdg-desktop-portal-wlr xdg-desktop-portal-gtk 2>/dev/null

# Fundamental, use dbus session created in zprofile
dbus-update-activation-environment --all

/usr/lib/xdg-desktop-portal-wlr &
sleep 1
/usr/lib/xdg-desktop-portal-gtk &
sleep 1
/usr/lib/xdg-desktop-portal -v -r &
