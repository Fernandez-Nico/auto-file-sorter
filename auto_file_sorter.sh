#!/bin/bash

# ========================================================
# Organizador Automático de Archivos - ASIR
# Descripción: Clasifica archivos de una carpeta según su extensión
# ========================================================

# Colores para la terminal
VERDE="\e[32m"
ROJO="\e[31m"
AMARILLO="\e[33m"
AZUL="\e[34m"
FIN="\e[0m"

# Directorio a organizar (por defecto la carpeta Descargas del usuario actual o la ruta pasada por parámetro)
DIRECTORIO="${1:-$HOME/Descargas}"

if [ ! -d "$DIRECTORIO" ]; then
    echo -e "${ROJO}[!] Error: El directorio '$DIRECTORIO' no existe.${FIN}"
    exit 1
fi

echo -e "${AZUL}=================================================${FIN}"
echo -e "${AZUL}    ORGANIZADOR AUTOMÁTICO DE ARCHIVOS EN LINUX  ${FIN}"
echo -e "${AZUL}=================================================${FIN}"
echo -e "Directorio objetivo: ${AMARILLO}$DIRECTORIO${FIN}\n"

# Definir carpetas de destino y sus extensiones asociadas
# Puedes añadir o modificar categorías según tus necesidades
declare -A CATEGORIAS=(
    ["Documentos"]="pdf doc docx txt odt xls xlsx ppt pptx"
    ["Imagenes"]="jpg jpeg png gif svg webp bmp"
    ["Videos"]="mp4 mkv avi mov flv webm"
    ["Audio"]="mp3 wav flac aac ogg"
    ["Comprimidos"]="zip tar gz rar 7z bz2"
    ["Scripts"]="sh py pl rb conf"
)

# Crear las carpetas de categoría si no existen y mover los ficheros
cd "$DIRECTORIO" || exit 1

for categoria in "${!CATEGORIAS[@]}"; do
    # Nota: Usamos una forma limpia de recorrer las extensiones de cada categoría
    for ext in ${CATEGORIAS[$categoria]}; do
        # Buscar archivos con esa extensión (asegurando que sean ficheros y no directorios)
        for archivo in *.$ext; do
            if [ -f "$archivo" ]; then
                # Crear la carpeta de categoría si no existe
                if [ ! -d "$categoria" ]; then
                    mkdir -p "$categoria"
                    echo -e "${VERDE}[+] Creada carpeta de destino: $categoria${FIN}"
                fi
                
                # Mover el archivo evitando sobrescribir si ya existe uno con el mismo nombre
                if [ -e "$categoria/$archivo" ]; then
                    echo -e "${AMARILLO}[!] El archivo '$archivo' ya existe en $categoria. Omitiendo...${FIN}"
                else
                    mv "$archivo" "$categoria/"
                    echo -e "  -> Movido: ${AMARILLO}$archivo${FIN} ---> ${AZUL}$categoria/${FIN}"
                fi
            fi
        done
    done
done

echo -e "\n${AZUL}=================================================${FIN}"
echo -e "${VERDE}¡Organización de archivos completada con éxito!${FIN}"
