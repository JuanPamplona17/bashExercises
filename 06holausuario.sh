#!/bin/bash

# Función de ayuda
function ayuda() {
    cat << DESCRIPCION_AYUDA

DESCRIPCIÓN
    Este script muestra un saludo con los nombres que se introduzcan como parámetros. 
    Si se proporcionan varios nombres, se separan por comas. También verifica si los usuarios están conectados al sistema.

    Ejemplo de salida: "Hola, Juan, Carlos, Maria!"

DESCRIPCION_AYUDA
}

# Verificar si no se han introducido parámetros
if [ $# -le 0 ]; then
    echo "Error: Hay que introducir al menos un parámetro."
    ayuda
    exit 1
fi

MENSAJE="Hola"
PRIMERO=1

# Recorrer los parámetros y verificar si cada usuario está conectado
while [ -n "$1" ]; do
    # Comprobar si el usuario está conectado
    ESTA_CONECTADO=$(who | grep -w "$1")

    if [ -z "$ESTA_CONECTADO" ]; then
        echo "El usuario $1 no está conectado."
        ayuda
        exit 2
    fi

    # Construir el mensaje con los usuarios conectados
    if [ $PRIMERO -eq 1 ]; then
        MENSAJE="$MENSAJE, $1"
        PRIMERO=0
    else
        MENSAJE="$MENSAJE, $1"
    fi

    # Pasar al siguiente parámetro
    shift
done

# Mostrar la salida por pantalla
echo "$MENSAJE!"

exit 0
