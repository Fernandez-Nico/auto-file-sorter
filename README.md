# auto-file-sorter
Script automatizado en Bash diseñado para entornos Linux que limpia, clasifica y organiza de forma inteligente los archivos sueltos de un directorio (como la carpeta de descargas o un volumen compartido) en subcategorías ordenadas según su extensión.


# 🗂️ Organizador Automático de Descargas en Bash

Script automatizado en Bash diseñado para entornos Linux (ASIR) que limpia, clasifica y organiza de forma inteligente los archivos sueltos de un directorio (como la carpeta de descargas o un volumen compartido) en subcategorías ordenadas según su extensión.

## 🚀 Características principales
- **Clasificación por categorías:** Agrupa automáticamente ficheros en carpetas específicas (`Documentos`, `Imagenes`, `Videos`, `Audio`, `Comprimidos`, `Scripts`).
- **Arrays asociativos en Bash:** Utiliza estructuras de datos avanzadas para mapear extensiones con sus respectivas carpetas de destino.
- **Protección de datos:** Comprueba la existencia previa de los archivos antes de moverlos para evitar sobrescribir ficheros con nombres idénticos.
- **Ruta personalizable:** Permite indicar por parámetro la ruta del directorio que se desea organizar, utilizando la carpeta de descargas del usuario por defecto.

## 🛠️ Tecnologías utilizadas
- **Bash Scripting** (Bucles anidados, arrays asociativos, comprobación de rutas y ficheros)
- **Comandos nativos de Linux** (`mkdir`, `mv`, `cd`)

## 📥 Clonar y ejecutar

Si quieres clonar este repositorio en tu máquina Linux para probarlo, ejecuta los siguientes comandos en tu terminal:

```bash
git clone https://github.com/Fernandez-Nico/auto-file-sorter.git
```

### 1. Cambia de directorio hacia la nueva carpeta
```Bash
cd Gestor-Interactivo-de-Usuarios
```
### 2. Dar permisos de ejecución:

```Bash
chmod +x gestor_usuarios.sh
```

### 3. Ejecutarlo con permisos de administrador:

```Bash
sudo ./gestor_usuarios.sh
```

## Opcional: Indicar una ruta personalizada como parámetro
```Bash
./auto_file_sorter.sh /ruta/a/tu/carpeta
```
