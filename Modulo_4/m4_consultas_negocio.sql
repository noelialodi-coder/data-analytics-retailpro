SELECT
id_venta,
cantidad,
precio_unitario,
cantidad*precio_unitario AS total_facturado
FROM ventas; 
SELECT
SUM(cantidad*precio_unitario) AS total_facturado
FROM ventas;
SELECt
COUNT(*)AS cantidad_pedidos
FROM ventas;
-- CONSULTA 1: RESUMEN MENSUAL
SELECT
MONTH(fecha_venta) AS mes,
SUM(cantidad*precio_unitario) AS total_facturado,
COUNT(*) AS cantidad_pedidos,
SUM(cantidad*precio_unitario) / COUNT(*) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);
-- CONSULTA 2 RANKING DE PRODUCTOS
SELECT 
id_producto,
SUM(cantidad) AS unidades_vendidas,
SUM(cantidad*precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER By total_facturado DESC
LIMIT 5;
-- CONSULTA 3: CLIENTES RECURRENTES
SELECT
id_CLIENTE,
COUNT(*) AS cantidad_pedidos,
SUM(cantidad*precio_unitario) AS total_gestado
FROM ventas GROUP BY id_cliente
HAVING COUNT(*) > 1; 
-- CONSULTA 4: PRODUCTOS POR ENCIMA O DEBAJO DEL PROMEDIO
WITH facturacion_productos AS (
SELECT
id_producto,
SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
)
SELECT
id_producto,
total_facturado,
CASE
WHEN total_facturado > (
SELECT AVG(total_facturado)
FROM facturacion_productos
) THEN 'Por encima'
ELSE 'Por debajo'
END AS comparacion_promedio
FROM facturacion_productos
ORDER BY total_facturado DESC;
-- HALLAZGOS DE NEGOCIO
-- 1. En marxo de 2024 s eregistraron 10 ventas, con una facturación total de $6444 y un ticket promedio de $644,40.
-- 2. El producto 1 generó $3600, equivalente al 55,9% de la fcturación.
-- 3. Los cinco clientes realizaron dos compras cada uno, por lo qeu todos son recurrentes. 
