#!/bin/bash

# Función de ayuda
function ayuda() {
    cat << DESCRIPCION_AYUDA

DESCRIPCIÓN
    Este script saluda al usuario que se introduce por consola y verifica si está conectado al sistema.
    Si el usuario no está conectado, se emite una alerta.
    
DESCRIPCION_AYUDA
}

# Pedir al usuario el nombre
echo "Introduce el nombre de usuario:"
read nombre_usuario

# Verificar si se introdujo un nombre de usuario
if [ -z "$nombre_usuario" ]; then
    echo "Error: Debes introducir un nombre de usuario."
    ayuda
    exit 1
fi

# Llamar al script de verificación de usuario conectado, pasando el nombre como parámetro
./07usuarioconectado.sh "$nombre_usuario"

# Verificar el código de retorno del script de verificación
if [ $? -ne 0 ]; then
    echo "Alerta: El usuario '$nombre_usuario' no está conectado."
    ayuda
    exit 2
fi

# Si el usuario está conectado, saludarlo
echo "Hola, $nombre_usuario!"

exit 0
