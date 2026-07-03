#!/bin/bash

CONFIG_FILE="$HOME/.config/sway/config"

# Usamos perl para leer pares de: [Comentario] seguido de [bindsym ... exec]
# Luego formateamos para Rofi
seleccion=$(perl -ne '
    if (/^#\s*(.*)/) { $desc = $1; }
    if (/^\s*bindsym\s+.*exec\s+(.*)/ && $desc) {
        print "$desc [$1]\n";
        $desc = "";
    }
' "$CONFIG_FILE" | rofi -dmenu -i -p "Ejecutar Atajo:" \
    -theme-str 'window {width: 600px;}' \
    -theme-str 'listview {lines: 15;}' \
    -theme-str 'element-text {font: "Sans 11";}')

# Si el usuario seleccionó algo
if [ -n "$seleccion" ]; then
    # Extraemos solo lo que está dentro de los corchetes
    comando=$(echo "$seleccion" | sed -n 's/.*\[\(.*\)\].*/\1/p')
    
    # Ejecutamos
    swaymsg exec "$comando"
fi