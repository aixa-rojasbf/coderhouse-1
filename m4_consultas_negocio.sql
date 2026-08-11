-- CLAUSULA USE
USE Ventas_Tech_DB;

-- CONSULTA 1 - RESUMEN EJECUTIVO MENSUAL

SELECT
MONTH(fecha_venta) AS mes,
SUM(cantidad * precio_unitario) AS total_facturado,
COUNT(*) AS cantidad_pedidos,
AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;

-- CONSULTA 2 - RANKING DE PRODUCTOS

SELECT TOP 5
id_producto,
SUM(cantidad) AS unidades_vendidas,
SUM(cantidad * precio_unitario) AS total_generado
FROM ventas
GROUP BY id_producto
ORDER BY total_generado DESC;

--CONSULTA 3 - CLIENTES RECURRENTES 

SELECT
id_cliente,
COUNT(*) as cantidad_pedidos,
SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY cantidad_pedidos DESC;

--CONSULTA 4 - MESES POR ENCIMA/POR DEBAJO DEL PROMEDIO

WITH facturacion_mensual AS (
SELECT
MONTH(fecha_venta) AS mes,
SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY MONTH(fecha_venta)
),
promedio_mensual AS (
SELECT
AVG(total_facturado) AS promedio_general
FROM facturacion_mensual
)
SELECT
fm.mes,
fm.total_facturado,
CASE
WHEN fm.total_facturado >= pm.promedio_general
THEN 'Por encima'
ELSE 'Por debajo'
END AS comparacion_promedio
FROM facturacion_mensual fm
CROSS JOIN promedio_mensual pm
ORDER BY fm.mes;

--HALLAZGOS
--1. El producto con id 1 fue el que más facturación generó, con el total de $3600.00
--2. El mes 3 registró la mayor facturación del período, alcanzando un total de $6444.00
--3. El cliente con id 1 fue uno de los clientes recurrentes con mayor cantidad de pedidos, realizando 2 pedidos con un total $2640.00