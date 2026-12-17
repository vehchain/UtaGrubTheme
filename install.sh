#!/usr/bin/env bash

bgreen="\033[1;32m"
bred="\033[1;31m"
ucyan="\033[4;36m"
reset="\033[0m"

# Detect privilege escalation tool (prefer doas, fallback to sudo)
if [ "$(id -u)" -eq 0 ]; then
    priv() { "$@"; }
elif command -v doas >/dev/null 2>&1; then
    priv() { doas "$@"; }
elif command -v sudo >/dev/null 2>&1; then
    priv() { sudo "$@"; }
else
    echo "Error: neither doas nor sudo found." >&2
    exit 1
fi

SHPATH=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

priv mkdir -p /boot/grub/themes/uta
priv cp -r -f "$SHPATH/uta/." /boot/grub/themes/uta/
priv sed -i 's/^.*GRUB_THEME=.*/GRUB_THEME="\/boot\/grub\/themes\/uta\/theme.txt"/g' /etc/default/grub

# Change resolution
priv sed -i 's/^GRUB_GFXMODE=.*/GRUB_GFXMODE=1920x1080/g' /etc/default/grub

# Remember last boot entry
priv sed -i 's/^GRUB_DEFAULT=.*/GRUB_DEFAULT=saved/g' /etc/default/grub
priv sed -i 's/^#GRUB_SAVEDEFAULT=.*/GRUB_SAVEDEFAULT=true/g' /etc/default/grub

echo -e "${bgreen}GRUB theme installed!${reset}"
echo -e "Consider running${bred} \`patch_entries.sh\`${reset}. See the README for details on what it changes."
