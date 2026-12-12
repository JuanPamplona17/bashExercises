#!/bin/bash

# Verificar si se ha pasado un nombre de usuario como parámetro
if [ -z "$1" ]; then
    echo "Error: Debes proporcionar un nombre de usuario como parámetro."
    exit 1
fi

# Asignar el primer parámetro a la variable nombre_usuario
nombre_usuario="$1"

# Verificar si el usuario existe en el sistema
if ! id "$nombre_usuario" &>/dev/null; then
    echo "El usuario '$nombre_usuario' no existe en el sistema."
    exit 1
fi

# Verificar si el usuario está conectado
ESTA_CONECTADO=$(who | grep -w "$nombre_usuario")

# Mostrar el resultado
if [ -z "$ESTA_CONECTADO" ]; then
    echo "El usuario '$nombre_usuario' existe, pero no está conectado."
else
    echo "El usuario '$nombre_usuario' está conectado."
fi
