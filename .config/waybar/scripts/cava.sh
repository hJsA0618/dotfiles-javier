#!/bin/bash

# Archivo de configuración temporal
config_file="/tmp/polybar_cava_config"
echo "[general]
bars = 18
[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7" > "$config_file"

# Diccionario de barras
bar="▁▂▃▄▅▆▇█"
dict=""
for (( i=0; i<${#bar}; i++ )); do
    dict="${dict}s/$i/${bar:$i:1}/g;"
done

# Bucle de monitoreo
while true; do
    status=$(playerctl status 2>/dev/null)
    
    if [ "$status" = "Playing" ]; then
        # Leemos solo una línea de cava para mantener la fluidez
        # y enviamos el formato JSON que Waybar espera
        cava -p "$config_file" | sed -u "$dict" | while read -r line; do
            echo "{\"text\": \"$line\"}"
            # Salimos del bucle interno si la música se pausa
            if [ "$(playerctl status 2>/dev/null)" != "Playing" ]; then
                echo "{\"text\": \"\"}"
                break
            fi
        done
    else
        # Emitimos un texto vacío y dormimos para ahorrar batería
        echo "{\"text\": \"\"}"
        sleep 1
    fi
done
