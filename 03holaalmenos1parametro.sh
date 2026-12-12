#!/bin/bash

echo "Introduce tu nombre:"
read input

if [ -z "$input" ]; then
    echo "Error: no se ha introducido nada, vuelve a intertarlo."
else
    echo "Hola $input"
fi