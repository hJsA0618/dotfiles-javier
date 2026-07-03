#!/bin/bash

# Tus temas disponibles en ~/.icons
# Cartoonish-Bold, Hatsune-Miku, KayokoCursor, Papirus, etc.
CURSOR_A="Cartoonish-Bold"
CURSOR_B="KayokoCursor"

CONFIG_FILE="$HOME/.config/gtk-3.0/settings.ini"

# Obtener el cursor actual del archivo
current_cursor=$(grep "gtk-cursor-theme-name" "$CONFIG_FILE" | cut -d'=' -f2)

# Lógica de intercambio
if [ "$current_cursor" == "$CURSOR_A" ]; then
    new_cursor="$CURSOR_B"
else
    new_cursor="$CURSOR_A"
fi

# Aplicar el cambio en el archivo de configuración
sed -i "s/gtk-cursor-theme-name=.*/gtk-cursor-theme-name=$new_cursor/" "$CONFIG_FILE"

# Aplicar a la interfaz de GNOME/GTK para aplicaciones modernas
gsettings set org.gnome.desktop.interface cursor-theme "$new_cursor"

# Notificación
notify-send "Cursor cambiado" "Ahora usas: $new_cursor"