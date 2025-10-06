#!/bin/bash

# Verificar que se pasaron los dos argumentos
if [ $# -ne 2 ]; then
    echo "Uso: $0 <ruta_completa_del_archivo> <texto_a_escribir>"
    exit 1
fi

writefile=$1
writestr=$2

# Crear el directorio si no existe
dirpath=$(dirname "$writefile")
mkdir -p "$dirpath"

# Crear el archivo y escribir el texto dentro
echo "$writestr" > "$writefile"

# Verificar si el archivo se creó correctamente
if [ $? -ne 0 ]; then
    echo "Error: no se pudo crear o escribir en el archivo $writefile"
    exit 1
fi

