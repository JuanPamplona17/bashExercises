#!/bin/bash

# Solicitar al usuario que ingrese uno o más parámetros separados por comas
echo "Por favor, introduce uno o más parámetros separados por comas:"
read input

# Verificar si se ingresó algo
if [ -z "$input" ]; then
  echo "Error: No has introducido ningún parámetro. Vuelve a intentarlo."
else
  # Convertir la entrada en un array separando por comas
  IFS=',' read -r -a inputs <<< "$input"
  
  # Crear una cadena con los elementos separados por ", "
  output=$(IFS=', '; echo "${inputs[*]}")
  
  # Mostrar el saludo con "Hola," seguido de los parámetros ingresados
  echo "Hola, $output!"
fi
