-- Consulta 1: Vista base del proyecto (INNER JOIN)
-- Propósito: reunir la información de cada venta con los datos del cliente,
-- el producto y su categoría para facilitar el análisis comercial.
SELECT
    v.fecha_venta,
    v.id_cliente,
    c.nombre,
    c.ciudad,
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

-- Hallazgo: se obtienen 10 registros, uno por cada venta cargada.
-- El área comercial puede analizar las ventas por ubicación del cliente
-- y por categoría de producto.


-- Consulta 2: Clientes sin ventas (LEFT JOIN)
-- Propósito: identificar clientes registrados que todavía no realizaron
-- compras, para detectar oportunidades de seguimiento.
SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes AS c
LEFT JOIN ventas AS v
    ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;

-- Hallazgo: se obtienen 0 registros; los 5 clientes tienen al menos una
-- compra. CRM no tiene clientes sin compras para contactar en esta muestra,
-- aunque puede continuar trabajando en retención y recompra.


-- Consulta 3: Productos sin ventas (LEFT JOIN)
-- Propósito: encontrar productos del catálogo que no registran ventas,
-- para detectar artículos que podrían requerir revisión.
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

-- Hallazgo: se obtienen 0 registros; los 6 productos del catálogo registran
-- al menos una venta. El área de Producto no tiene artículos sin movimiento
-- en esta muestra. Para identificar productos con pocas ventas habría que
-- analizar también las cantidades vendidas.


-- Consulta 4: Facturación por tramo de fechas con UNION ALL
-- Propósito: comparar la facturación de dos tramos definidos por fecha,
-- combinando las ventas con UNION ALL.
SELECT
    canal,
    SUM(total) AS total_facturado
FROM (
    SELECT
        v.fecha_venta,
        v.cantidad * v.precio_unitario AS total,
        'Antes del 10/03/2024' AS canal
    FROM ventas AS v
    WHERE v.fecha_venta < '2024-03-10'

    UNION ALL

    SELECT
        v.fecha_venta,
        v.cantidad * v.precio_unitario AS total,
        'Desde el 10/03/2024' AS canal
    FROM ventas AS v
    WHERE v.fecha_venta >= '2024-03-10'
) AS consolidado
GROUP BY canal;

-- Hallazgo: se obtienen 2 registros agrupados. Antes del 10 de marzo hubo
-- 4 ventas por un total de $3.230; desde el 10 de marzo hubo 6 ventas por
-- un total de $3.214. El área comercial puede comparar la facturación entre
-- ambos tramos.
