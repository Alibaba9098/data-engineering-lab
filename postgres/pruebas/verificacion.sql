SELECT * FROM raw.ventas;

SELECT * FROM raw.ventas_problemas;

SELECT 'APTO' AS estado, COUNT(*) AS Total FROM raw.ventas
UNION
SELECT estado_calidad, COUNT(*) AS TOTAL
FROM raw.ventas_problemas
GROUP BY estado_calidad;

ALTER TABLE raw.ventas DROP CONSTRAINT uq_raw_ventas_clave;

TRUNCATE TABLE raw.ventas_problemas;
TRUNCATE TABLE raw.ventas;

ALTER TABLE raw.ventas
ADD CONSTRAINT uq_raw_ventas_clave
UNIQUE (venta_id, linea_id);

SELECT venta_id, linea_id, COUNT(*) AS repetidos
FROM raw.ventas
GROUP BY venta_id, linea_id
HAVING COUNT(*) > 1;




=====================================================================================




SELECT * FROM raw.ventas
WHERE venta_id = '1016' AND linea_id = '2';

SELECT * FROM raw.ventas_problemas;

INSERT INTO raw.ventas(
	source_row_number, estado_calidad, venta_id, linea_id, fecha, cliente_id, producto_id, sucursal_id, cantidad, precio_unitario, descuento_pct)
	VALUES (19, 'APTO',	'1016',	'2', '2026-09-08',	'1', '102',	'1', 2,	350.00,	0)
ON CONFLICT (venta_id, linea_id)
DO NOTHING;

ALTER TABLE raw.ventas_problemas
ADD COLUMN archivo_origen TEXT;

UPDATE raw.ventas_problemas
SET archivo_origen = 'ventas.csv'
WHERE archivo_origen IS NULL;

ALTER TABLE raw.ventas_problemas
ADD COLUMN hash_archivo CHAR(64);

UPDATE raw.ventas_problemas
SET hash_archivo = '5b4c753290accf7c8326f9e0e4b10e9e59db4faf1923a7c5b7af8c6b7a327c28'
WHERE archivo_origen = 'ventas.csv'
AND hash_archivo IS NULL;

ALTER TABLE raw.ventas_problemas
ALTER COLUMN hash_archivo SET NOT NULL;

ALTER TABLE raw.ventas_problemas
ADD CONSTRAINT uq_ventas_problemas_archivo_fila
UNIQUE (hash_archivo, source_row_number);

======================================================================================

SELECT venta_id, source_row_number,archivo_origen, hash_archivo, cantidad
FROM raw.ventas_problemas
WHERE venta_id = '3001';

DELETE FROM raw.ventas_problemas
WHERE venta_id ='3001'
AND archivo_origen IN ('ventas_prueba_problemas.csv','ventas_renombrado.csv')
RETURNING venta_id, cantidad, archivo_origen;

SELECT hash_archivo, source_row_number, COUNT(*) AS repeticiones
FROM raw.ventas_problemas
GROUP BY hash_archivo, source_row_number
HAVING COUNT(*) > 1;

SELECT COUNT(*) FROM
raw.ventas;

SELECT COUNT(*) FROM
raw.ventas_problemas;

SELECT * FROM
raw.ventas_problemas;


=========================================================

SELECT venta_id, linea_id, cantidad, precio_unitario, descuento_pct
FROM raw.ventas
WHERE venta_id IN ('2002', '2006')
ORDER BY venta_id, linea_id;

BEGIN

INSERT INTO raw.ventas (
    source_row_number, estado_calidad, venta_id, linea_id,
    fecha, cantidad, precio_unitario, descuento_pct
)
VALUES (1, 'APTO', '9999', '1', '2026-09-10', 2, 500.00, 0);

SELECT venta_id, linea_id, cantidad
FROM raw.ventas
WHERE venta_id = '9999';

INSERT INTO raw.ventas (
    source_row_number, estado_calidad, venta_id, linea_id,
    fecha, cantidad, precio_unitario, descuento_pct
)
VALUES (2, 'APTO', '9998', '1', 'fecha_invalida', 1, 300.00, 0);

ROLLBACK

SELECT venta_id, linea_id, cantidad
FROM raw.ventas
WHERE venta_id IN ('9999', '9998');


