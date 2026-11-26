#
# ~/.bash_profile
#

if [ $(tty) == "/dev/tty1" ]; then
    exec uwsm start hyprland.desktop
fi

[[ -f ~/.bashrc ]] && . ~/.bashrc
