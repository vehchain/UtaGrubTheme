#!/usr/bin/env bash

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

# Removing the partition names from os-prober entries
priv sed -i 's/onstr="$(gettext_printf "(on %s)" "${DEVICE}")"/onstr=""/g' /etc/grub.d/30_os-prober

# Use short name for os-prober entries ("Windows" instead of "Windows Boot Manager")
priv sed -i 's/LONGNAME="`echo ${OS} | cut -d '"'"':'"'"' -f 2 | tr '"'"'^'"'"' '"'"' '"'"'`"/LONGNAME="`echo ${OS} | cut -d '"'"':'"'"' -f 3 | tr '"'"'^'"'"' '"'"' '"'"'`"/g' /etc/grub.d/30_os-prober

# Move os-prober entries before Linux
priv mv /etc/grub.d/30_os-prober /etc/grub.d/05_os-prober

# Add icon to "Advanced options"
# Change "Advanced options for OS" to "OS Options"
priv sed -i 's/gettext_printf "Advanced options for %s" "\${OS}" | grub_quote)'"'"' /gettext_printf "Options for %s" "\${OS}" | cut -d '"'"' '"'"' -f1,2,3 | grub_quote)'"'"' --class advanced_options /g' /etc/grub.d/10_linux

# Add icon to "UEFI Firmware Settings"
priv sed -i 's/menuentry '"'"'$LABEL'"'"' \\\$menuentry_id_option/menuentry '"'"'$LABEL'"'"' --class uefi_firmware_settings \\\$menuentry_id_option/g' /etc/grub.d/30_uefi-firmware

priv grub-mkconfig -o /boot/grub/grub.cfg

echo -e "\e[32m\e[1mGRUB entries patched!\e[0m"
