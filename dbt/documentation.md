| Instrucción | Explicación |
|---|---|
| FROM | Imagen base Python 3.12 sobre Debian Bookworm reducido; independiente de Python Windows. |
| WORKDIR | Directorio de trabajo dentro del contenedor. |
| COPY | Copia el requirements del contexto de construcción a la imagen. |
| RUN | Instala dependencias durante el build; `--no-cache-dir` evita guardar caché de pip; `-r` lee el archivo. |
| ENTRYPOINT | Ejecutable principal del contenedor; los argumentos de Compose se pasan a dbt. |

Dockerfile = receta; imagen = software empaquetado; contenedor = instancia ejecutable. No copiamos modelos porque utilizaremos un bind mount para editarlos sin reconstruir la imagen.-

`name` identifica el proyecto; `version` es su versión propia, no la versión de dbt. `config-version: 2` identifica el formato YAML, no dbt v2. `profile` debe coincidir con la clave del futuro `profiles.yml`. `model-paths` es relativo al proyecto; `models` configura la carpeta staging y `+materialized: view` indica que sus modelos serán vistas.

| Propiedad | Significado |
|---|---|
| `data_engineering_lab` | Debe coincidir con `profile` de dbt_project.yml. |
| `target: dev` | Selecciona el entorno predeterminado. |
| `outputs` | Colección de configuraciones posibles (dev, qa, prod, etc.). |
| `type` | Adaptador postgres. |
| `host`, `port` | Dirección interna de PostgreSQL en Docker. |
| `user`, `password`, `dbname` | Valores recuperados del entorno, sin escribir secretos directamente. |
| `schema` | Esquema predeterminado de destino, `stage`. No limita los esquemas que se pueden leer. |
| `threads` | Hasta dos nodos independientes pueden ejecutarse simultáneamente; las dependencias se respetan. |