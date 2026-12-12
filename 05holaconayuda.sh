#!/bin/bash

# Función de ayuda
function ayuda() {
    cat << DESCRIPCION_AYUDA

DESCRIPCIÓN
    Este script muestra un saludo con los nombres que se introduzcan como parámetros. 
    Si se proporcionan varios nombres, se separan por comas.

    Ejemplo de salida: "Hola, Juan, Carlos, Maria!"

DESCRIPCION_AYUDA
}

# Verificar si se han introducido parámetros
if [ $# -eq 0 ]; then
    echo "Error: Hay que introducir al menos un nombre."
    ayuda
    exit 1
fi

# Inicializar el mensaje con "Hola,"
MENSAJE="Hola,"
PRIMERO=1

# Recorrer todos los parámetros y construir el mensaje
for nombre in "$@"; do
    if [ $PRIMERO -eq 1 ]; then
        MENSAJE="$MENSAJE $nombre"
        PRIMERO=0
    else
        MENSAJE="$MENSAJE, $nombre"
    fi
done

# Mostrar la salida por pantalla
echo "$MENSAJE!"

exit 0
