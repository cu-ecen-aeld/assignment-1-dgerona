#!/bin/bash

# Verificar que se hayan pasado dos argumentos
if [ $# -ne 2 ]; then
    echo "Uso: $0 <directorio> <cadena_a_buscar>"
    exit 1
fi

filesdir=$1
searchstr=$2

# Verificar que filesdir sea un directorio válido
if [ ! -d "$filesdir" ]; then
    echo "Error: $filesdir no es un directorio válido."
    exit 1
fi

# Contar el número total de archivos en el directorio y subdirectorios
num_files=$(find "$filesdir" -type f | wc -l)

# Contar el número total de líneas que contienen la cadena
num_matches=$(grep -r "$searchstr" "$filesdir" 2>/dev/null | wc -l)

# Imprimir el resultado
echo "The number of files are $num_files and the number of matching lines are $num_matches"


