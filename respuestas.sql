/*Ejercicio 1*/

SELECT
nombre_producto AS producto,
nombre_categoria AS categoria,
nombre_subcategoria AS subcategoria FROM producto p

INNER JOIN subcategoria s ON p.id_subcategoria = s.id_subcategoria
INNER JOIN categoria c ON s.id_categoria = c.id_categoria
ORDER BY p.fecha_registro DESC;

/*Ejercicio 2*/

SELECT
c.nombre_cliente AS cliente,
a.nombre_administrador AS administrador,
v.total,
v.fecha
FROM venta v
INNER JOIN cliente c ON v.id_cliente = c.id_cliente
INNER JOIN administrador a ON v.id_admin = a.id_admin
ORDER BY v.fecha DESC;


/*Ejercicio 3*/

SELECT
    p.nombre_producto AS producto,
    dv.cantidad,
    dv.precio_unitario,
    dv.subtotal

FROM detalle_venta dv

INNER JOIN producto p
ON dv.id_producto = p.id_producto

WHERE dv.id_venta = 1;

/*Ejercicio 4*/

SELECT
p.nombre_producto AS producto,
pr.nombre_proveedor AS proveedor,
pr.nit

FROM producto p

INNER JOIN proveedor pr
ON p.id_proveedor = pr.id_proveedor;

/*Ejercicio 5*/

SELECT
    c.nombre_categoria AS categoria,
    SUM(dv.subtotal) AS total_vendido

FROM detalle_venta dv

INNER JOIN producto p
ON dv.id_producto = p.id_producto

INNER JOIN subcategoria s
ON p.id_subcategoria = s.id_subcategoria

INNER JOIN categoria c
ON s.id_categoria = c.id_categoria

GROUP BY c.nombre_categoria;