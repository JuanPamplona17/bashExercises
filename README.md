# Ejercicios de Bash

Colección de scripts introductorios en **Bash** orientados al manejo de entrada estándar, parámetros posicionales, funciones de ayuda y verificación de usuarios en el sistema.

## Archivos

- `01holamundo.sh`: imprime `"Hola Mundo!"` por pantalla.
- `02holaparametros.sh`: solicita el nombre por consola con `read` y saluda al usuario.
- `03holaalmenos1parametro.sh`: lee un nombre por consola y muestra un error si la entrada está vacía.
- `04holaparametrosseparados.sh`: lee parámetros separados por comas y los muestra formateados en un saludo.
- `05holaconayuda.sh`: recibe nombres como argumentos de línea de comandos; incluye función `ayuda` si no se pasan parámetros.
- `06holausuario.sh`: recibe nombres de usuario como argumentos y comprueba con `who` si cada uno está conectado al sistema.
- `07usuarioconectado.sh`: verifica si un usuario pasado como argumento existe (`id`) y si está conectado (`who`).
- `09holausuario.sh`: solicita un nombre de usuario por consola e invoca `./07usuarioconectado.sh` para comprobar si está conectado antes de saludarlo.

## Requisitos

- Entorno Unix/Linux con `bash` y utilidades estándar (`who`, `id`, `grep`).

## Cómo ejecutar

Dar permisos de ejecución si es necesario y correr desde esta carpeta (importante para `09holausuario.sh`, que llama a `./07usuarioconectado.sh`):

```bash
chmod +x *.sh
./01holamundo.sh
./05holaconayuda.sh Juan Carlos Maria
./07usuarioconectado.sh "$USER"
```
