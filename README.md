# bash-automation-scripts

Scripts en Bash para automatizar tareas comunes en Linux.

## respaldo.sh

Crea un respaldo comprimido (`.tgz`) de una carpeta y guarda la fecha y hora
de creación en el nombre del archivo.

### Uso (archivo respaldo.sh)

```bash
./respaldo.sh
```

La carpeta respaldos se crea desde el mismo script para guardar cada respaldo con este comando, es decir, si hay destino y carpeta a respaldar. El respaldo se guarda con el nombre
`respaldo_DD-MM-AA_HH-MM-SS.tgz`.

### Ejemplo

```bash
./respaldo.sh
```

Salida:

```
carpeta/
carpeta/archivo.txt
carpeta/archivo.txt
```

Aquí no es necesario pasar el nombre de la carpeta ya que desde el script le decimos cual es, por lo que tampoco hay errores, porque todo está desde el mismo script.


## resp.sh

### Uso (archivo resp.sh)

```bash
./resp.sh [carpeta] [destino]
```

| Argumento | Descripción                         | Valor por defecto |
|-----------|-------------------------------------|-------------------|
| carpeta   | Carpeta que se quiere respaldar     | prueba            |
| destino   | Carpeta donde se guardan los respaldos | respaldos      |

El destino se crea si no existe. El respaldo se guarda con el nombre
`respaldo_DD-MM-AA_HH-MM-SS.tgz`.

### Ejemplo

```bash
./resp.sh mis-documentos
```

Salida:

```
Procesando petición de respaldo de mis-documentos
mis-documentos/
mis-documentos/archivo.txt
```

### Si la carpeta no existe

```bash
./resp.sh sin-carpeta
```

```
Error: 'sin-carpeta' no existe.
```

El script termina con código de error y no crea ningún archivo.

### Requisitos

- Bash y `tar`
- Permiso de ejecución: `chmod +x respaldo.sh`
- Permiso de ejecución: `chmod +x resp.sh`


[^1]: README created by Miriam Zamora Morales