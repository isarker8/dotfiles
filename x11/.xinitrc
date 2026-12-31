export XDG_SESSION_TYPE=x11
export CM_LAUNCHER=rofi

if [ -z "${DBUS_SESSION_BUS_ADDRESS}" ] && command -v dbus-launch >/dev/null 2>&1; then
    eval "$(dbus-launch --sh-syntax --exit-with-session)"
fi

dbus-update-activation-environment \
    DISPLAY \
    XAUTHORITY \
    XDG_CURRENT_DESKTOP \
    XDG_SESSION_TYPE \
    XDG_RUNTIME_DIR

pipewire &
wireplumber &
pipewire-pulse &
xrandr -s 1920x1080 &
xbindkeys &
setxkbmap -option caps:escape &
xset r rate 200 35 &
clipmenud &
dwmblocks &
dunst-reload.sh &
gammastep-private &
prayer-times-private &
wal -R &
xrdb -merge ~/.Xresources &
picom -b &

exec oxwm
