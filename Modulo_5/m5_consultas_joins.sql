-- MODULO 5: CONSULTA 1 - VISTA BASE DEL PROYECTO (INNER JOIN)
SELECT *
FROM ventas
INNER JOIN clientes
ON ventas.id_cliente = clientes.id_cliente;
SELECT 
ventas.id_venta,
ventas.fecha_venta,
clientes.nombre,
productos.nombre_producto,
ventas.cantidad,
ventas.precio_unitario,
ventas.cantidad * ventas.precio_unitario AS total_venta
FROM ventas
INNER JOIN clientes
ON ventas.id_cliente = clientes.id_cliente
INNER JOIN productos
ON ventas.id_producto = productos.id_producto;
SELECT
v.id_venta,
v.fecha_venta,
c.nombre AS cliente,
p.nombre_producto,
cat.nombre_categoria,
v.cantidad,
v.precio_unitario,
v.cantidad * v.precio_unitario AS total_venta
FROM ventas AS v
INNER JOIN clientes AS c
ON v.id_cliente = c.id_cliente
INNER JOIN productos AS p
ON v.id_producto = p.id_producto
INNER JOIN categorias AS cat
ON p.id_categoria = cat.id_categoria;
-- CONSULTA 2: CLIENTES SIN VENTAS (LEFT JOIN)
SELECT
c.nombre,
c.email,
c.fecha_registro
FROM clientes AS c
LEFT JOIN ventas AS v
ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;
-- HALLAZGO: NINGUNO DE LOS 5 CLINETES REGISTRADOS SE ENCUENTRA SIN COMPRAS.
-- CRM NO TIENE CLIENTES SIN VENTAS PARA COPNTACTAR.
-- CONSULTA 3: PRODUCTOS SIN VENTAS (LEFT JOIN)
SELECT
p.nombre_producto,
cat.nombre_categoria,
p.precio
FROM productos AS p
INNER JOIN categorias AS cat
ON p.id_categoria = cat.id_categoria
LEFT JOIN ventas AS v
ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL;
-- HALLAZGO: LOS 6 PRODUCTOS REGISTRARON VNETAS. 
-- EL AREA DE ORIDUCTOS NO TIENE ARTICULOS SIN MOVIMIENTO EN EL PERIODO ANALIZADO.
-- CONSULTA 4: CONSOLIDADO POR CANAL (UNION ALL)
SELECT
canal,
SUM(total) AS total_canal
FROM (
SELECT
cantidad * precio_unitario AS total,
'Primera mitad' AS canal
FROM ventas
WHERE fecha_venta BETWEEN '2024-03-05' AND '2024-03-10'
UNION ALL
SELECT
cantidad * precio_unitario AS total,
'Segunda mitad' AS canal
FROM ventas
WHERE fecha_venta BETWEEN '2024-03-11' AND '2024-03-15'
) AS consolidado
GROUP BY canal;
-- HALLAZGO: EWNTRE EL 5 Y EL 10 DE MARZO SE FACTURARON $3620 
-- MIENTRAS QUE ENTRE EL 11 Y EL 25 DE MARZO SE FACTURARON $2824. 
-- LA PRIMERA MITAD GENERO $796 MÁS. 