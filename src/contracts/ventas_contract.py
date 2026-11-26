"""
Contrato estructural de la fuente ventas.csv

Politica del contrato:

El contrato sera estricto:

- Falta una columna -> Error
- Aparece una columna desconocida -> Error
- Hay un encabezado duplicado -> Error

Los siguentes casos pueden pasar:

- fecha invalida -> ABC
- cantidad negativa
- NULL

Por que son problemas de contenido, no de estructura
"""

REQUIRED_COLUMNS = [
    "venta_id",
    "linea_id",
    "fecha",
    "cliente_id",
    "producto_id",
    "sucursal_id",
    "cantidad",
    "precio_unitario",
    "descuento_pct",
]

# El contrato define "que esperamos", mientras que el extrator define "como leemos el csv"