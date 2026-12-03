export PATH="$HOME/.local/bin/:$PATH"
export MAKEFLAGS="-j$(nproc)"

export GDK_SCALE="1.25"
export AVALONIA_GLOBAL_SCALE_FACTOR="1.25"
export ELECTRON_OZONE_PLATFORM_HINT="auto"
export MOZ_ENABLE_WAYLAND="1"
export QT_QPA_PLATFORMTHEME="qt6"

if [[ $(tty) == "/dev/tty1" && -z $WAYLAND_DISPLAY ]]; then
    export XDG_SESSION_TYPE=wayland
    export XDG_SESSION_DESKTOP=sway
    export XDG_CURRENT_DESKTOP=sway
    export DISPLAY=:1
    export WLR_BACKENDS=drm,libinput
    exec dbus-run-session sway
elif [[ $(tty) == "/dev/tty2" && -z $WAYLAND_DISPLAY ]]; then
    exec dbus-run-session start-hyprland
    export AVALONIA_GLOBAL_SCALE_FACTOR="1.25"
elif [[ $(tty) == "/dev/tty3" && -z "$DISPLAY" ]]; then
    export XDG_SESSION_TYPE=wayland
    export XDG_SESSION_DESKTOP=sway
    export XDG_CURRENT_DESKTOP=sway
    export DISPLAY=:1
    export WLR_BACKENDS=drm,libinput
    exec dbus-run-session swayfx
fi

