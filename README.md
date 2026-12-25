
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

  

| Argumento | Descripción | Valor por defecto |

|-----------|-------------------------------------|-------------------|

| carpeta | Carpeta que se quiere respaldar | prueba |

| destino | Carpeta donde se guardan los respaldos | respaldos |

  

El destino se crea si no existe. El respaldo se guarda con el nombre

`respaldo_DD-MM-AA_HH-MM-SS.tgz`.

  

### Ejemplo

  

```bash

./resp.sh  mis-documentos

```

  

Salida:

  

```

Procesando petición de respaldo de mis-documentos

mis-documentos/

mis-documentos/archivo.txt

```

  

### Si la carpeta no existe

  

```bash

./resp.sh  sin-carpeta

```

  

```

Error: 'sin-carpeta' no existe.

```

  

El script termina con código de error y no crea ningún archivo.

  

### Archivo reportd.sh

Este archivo te permite crear un reporte de un disco que deseas saber el uso de memoria y espacio dentro del mismo, en este caso el disco se escribe dentro del script. 

```bash

./reportd.sh 

```

Puedes revisar la carpeta dónde está el script y verás el archivo de reporte con el nombre de: **disk_usage_report**


### Archivo puertos.sh

Este archivo te permite visualizar los puertos en uso, por si en caso de que requieras usar un puerto para algun otro servicio, así puedas saber cuál usar sin problema alguno.

```bash

./puertos2.sh
53
323
8000 Python3
37317

```

Puedes ver los puertos en uso y en algunos casos que servicio lo está usando para no entrar en conflictos con otros puertos.



### Archivos de Ciclos

Estos archivos adicionales son para demostrar el uso de ciclos en bash para poder iterar no solo una lista sino también archivos como logs en búsqueda de errores que tal vez pasaron por alto, estos no ejemplifico pero hay que saber cómo utilizarlos, puedes verlos desde el mismo archivo en el repo.




### Requisitos


- Bash y `tar`
- Permiso de ejecución: `chmod +x respaldo.sh`
- Permiso de ejecución: `chmod +x resp.sh`