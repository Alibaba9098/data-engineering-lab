# comandos importantes
1.  hacer un .tar de una imagen que ya esta en la computadora:

```bash
    docker save -o <nombre_del_archivo>.tar <nombre_de_la_imagen>

```

2.  Cargar la imagen desde un archivo .tar:

```bash
    docker load -i <nombre_del_archivo>.tar
```
# Diferencia entre cargas

- **FULL:** El archivo contiene el estado completo que debe reemplazar 
a las tablas; podemos vaciar y volver a insertar
- **APPEND:** Se reciben registros adicionales; no borran los existentes, pero se debe definir qué hacer con
duplicados si llega de nuevo el mismo archivo
- **INCREMENTAL:** También considera modificaciones de ventas existentes