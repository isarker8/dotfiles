#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc

# Setting default programs
export EDITOR="vim"
export VISUAL="vim"
export BROWSER="librewolf"
if [[ -n ${WAYLAND_DISPLAY:-} ]]; then
    export TERM=foot
    export TERMINAL=foot
elif [[ -n ${DISPLAY:-} ]]; then
    export TERM=alacritty
    export TERMINAL=alacritty
fi


export PATH="$PATH:/home/isarker/.local/bin"
export QT_QPA_PLATFORMTHEME="qt5ct"
