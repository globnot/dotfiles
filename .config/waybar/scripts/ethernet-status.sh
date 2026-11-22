#!/bin/bash
# Icône ethernet (port physique ou adaptateur USB-C, nom d'interface
# imprévisible donc filtré par type plutôt que par nom) pour le module
# custom/ethernet de Waybar. Même principe que bluetooth-status.sh.
iface=$(nmcli -t -f DEVICE,TYPE,STATE device | awk -F: '$2=="ethernet" && $3=="connected" {print $1; exit}')

if [ -n "$iface" ]; then
    ip=$(nmcli -t -f IP4.ADDRESS device show "$iface" | cut -d: -f2 | cut -d/ -f1)
    printf '{"text": "", "tooltip": "Ethernet (%s) : %s", "class": "connected"}\n' "$iface" "$ip"
else
    printf '{"text": "", "tooltip": "Ethernet débranché", "class": "disabled"}\n'
fi
