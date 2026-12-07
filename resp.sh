#!/bin/bash

CARPETA=${1:-prueba}
DESTINO=${2:-respaldos}

if [ ! -d "$CARPETA" ]; then
    echo "Error: '$CARPETA' no existe." >&2
    exit 1
fi

echo "Procesando petición de respaldo de $CARPETA"

FECHA_Y_HORA=`date "+%d-%m-%y_%H-%M-%S"`
NOMBRE_ARCHIVO="respaldo_$FECHA_Y_HORA.tgz"
CARPETA_DESTINO=$DESTINO
CARPETA_RESPALDAR=$CARPETA

# Creamos el directorio para los respaldos por si no existe
mkdir -p "$CARPETA_DESTINO"
tar cfvz "$CARPETA_DESTINO/$NOMBRE_ARCHIVO" "$CARPETA_RESPALDAR"
