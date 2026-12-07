begin;
-- ============================================================
-- 15. PEDIDO (18)
--
-- Los pedidos 1 a 10 requieren domicilio.
-- Los pedidos 11 a 18 son de recogida.
-- El pedido 5 esta cancelado y no tiene detalles.
-- ============================================================

INSERT INTO pedido
(id_pedido, fecha_pedido, estado, tipo_entrega,
 observaciones, motivo_cancelacion, id_cliente)
VALUES

(1, ((CURRENT_DATE-40)::TIMESTAMP + TIME '09:15') AT TIME ZONE 'America/Bogota',
 'Completado', 'Domicilio', 'Pedido entregado correctamente', NULL, 1),

(2, ((CURRENT_DATE-35)::TIMESTAMP + TIME '11:30') AT TIME ZONE 'America/Bogota',
 'Completado', 'Domicilio', 'Entrega satisfactoria', NULL, 1),

(3, ((CURRENT_DATE-10)::TIMESTAMP + TIME '10:00') AT TIME ZONE 'America/Bogota',
 'En preparación', 'Domicilio', 'Pedido en preparacion', NULL, 2),

(4, ((CURRENT_DATE-3)::TIMESTAMP + TIME '14:20') AT TIME ZONE 'America/Bogota',
 'Confirmado', 'Domicilio', 'Pendiente de despacho', NULL, 3),

(5, ((CURRENT_DATE-25)::TIMESTAMP + TIME '08:40') AT TIME ZONE 'America/Bogota',
 'Cancelado', 'Domicilio', 'Pedido cancelado por el cliente',
 'El cliente solicito cancelar la compra', 4),

(6, ((CURRENT_DATE-20)::TIMESTAMP + TIME '12:00') AT TIME ZONE 'America/Bogota',
 'Completado', 'Domicilio', 'Entrega completada', NULL, 4),

(7, ((CURRENT_DATE-5)::TIMESTAMP + TIME '15:10') AT TIME ZONE 'America/Bogota',
 'En preparación', 'Domicilio', 'Productos en preparacion', NULL, 5),

(8, ((CURRENT_DATE-1)::TIMESTAMP + TIME '09:30') AT TIME ZONE 'America/Bogota',
 'Pendiente', 'Domicilio', 'Pedido reciente', NULL, 6),

(9, ((CURRENT_DATE-15)::TIMESTAMP + TIME '13:00') AT TIME ZONE 'America/Bogota',
 'Completado', 'Domicilio', 'Entrega completada', NULL, 7),

(10, ((CURRENT_DATE-12)::TIMESTAMP + TIME '16:00') AT TIME ZONE 'America/Bogota',
 'Completado', 'Domicilio', 'Entrega completada', NULL, 8),

(11, ((CURRENT_DATE-8)::TIMESTAMP + TIME '10:00') AT TIME ZONE 'America/Bogota',
 'Completado', 'Recogida', 'Recogida en punto autorizado', NULL, 9),

(12, ((CURRENT_DATE-2)::TIMESTAMP + TIME '11:00') AT TIME ZONE 'America/Bogota',
 'Confirmado', 'Recogida', 'Pendiente de recogida', NULL, 10),

(13, ((CURRENT_DATE-6)::TIMESTAMP + TIME '09:00') AT TIME ZONE 'America/Bogota',
 'Pendiente', 'Recogida', 'Pedido pendiente de preparacion', NULL, 11),

(14, ((CURRENT_DATE-22)::TIMESTAMP + TIME '14:00') AT TIME ZONE 'America/Bogota',
 'Completado', 'Recogida', 'Recogida realizada', NULL, 12),

(15, ((CURRENT_DATE-4)::TIMESTAMP + TIME '12:30') AT TIME ZONE 'America/Bogota',
 'Pendiente', 'Recogida', 'Pedido pendiente', NULL, 1),

(16, ((CURRENT_DATE-50)::TIMESTAMP + TIME '08:30') AT TIME ZONE 'America/Bogota',
 'Completado', 'Recogida', 'Compra completada', NULL, 2),

(17, ((CURRENT_DATE-9)::TIMESTAMP + TIME '15:30') AT TIME ZONE 'America/Bogota',
 'Confirmado', 'Recogida', 'Pendiente de preparacion', NULL, 3),

(18, ((CURRENT_DATE-18)::TIMESTAMP + TIME '10:30') AT TIME ZONE 'America/Bogota',
 'Completado', 'Recogida', 'Recogida completada', NULL, 4);


-- ============================================================
-- 16. DETALLE_PEDIDO (40)
--
-- El precio unitario se obtiene de la oferta correspondiente
-- al lote y queda almacenado como precio historico.
--
-- El cliente 1 compra a los productores 1, 2 y 3
-- pertenecientes a la zona 1.
--
-- Los productos 10, 20 y 27 a 30 nunca se venden.
-- ============================================================

INSERT INTO detalle_pedido
(id_pedido, id_lote, cantidad, precio_unitario)

SELECT
    v.id_pedido,
    v.id_lote,
    v.cantidad,
    o.precio

FROM (
    VALUES

    -- Pedido 1: cliente 1 compra a productores 1, 2 y 3.

    (1, 1, 20),
    (1, 2, 12),
    (1, 3, 8),

    -- Pedido 2.

    (2, 4, 12),
    (2, 5, 10),

    -- Pedido 3.

    (3, 6, 10),
    (3, 7, 6),

    -- Pedido 4.

    (4, 8, 9),
    (4, 9, 4),
    (4, 11, 12),

    -- Pedido 6.

    (6, 12, 8),
    (6, 13, 10),

    -- Pedido 7.

    (7, 14, 6),
    (7, 15, 11),
    (7, 16, 4),

    -- Pedido 8.

    (8, 17, 8),
    (8, 18, 3),

    -- Pedido 9.

    (9, 19, 10),
    (9, 21, 5),
    (9, 22, 8),

    -- Pedido 10.

    (10, 23, 7),
    (10, 24, 6),

    -- Pedido 11.

    (11, 25, 8),
    (11, 26, 5),

    -- Pedido 12.

    (12, 31, 18),
    (12, 32, 11),
    (12, 33, 7),

    -- Pedido 13.

    (13, 34, 10),
    (13, 35, 9),

    -- Pedido 14.

    (14, 36, 16),
    (14, 37, 10),

    -- Pedido 15.

    (15, 38, 9),
    (15, 39, 8),

    -- Pedido 16.

    (16, 40, 8),
    (16, 41, 15),

    -- Pedido 17.

    (17, 42, 9),
    (17, 43, 5),

    -- Pedido 18.

    (18, 44, 8),
    (18, 45, 7),
    (18, 46, 14)

) AS v(id_pedido, id_lote, cantidad)

INNER JOIN lote l
    ON l.id_lote = v.id_lote

INNER JOIN oferta o
    ON o.id_oferta = l.id_oferta;


-- ============================================================
-- ACTUALIZAR EXISTENCIAS SEGUN LOS PEDIDOS REGISTRADOS
-- ============================================================

WITH ventas AS (
    SELECT
        dp.id_lote,
        SUM(dp.cantidad) AS cantidad_vendida
    FROM detalle_pedido dp
    INNER JOIN pedido p
        ON p.id_pedido = dp.id_pedido
    WHERE p.estado <> 'Cancelado'
    GROUP BY dp.id_lote
)

UPDATE lote l

SET
    cantidad_disponible = GREATEST(
        l.cantidad_inicial - ventas.cantidad_vendida,
        0
    ),

    estado = CASE
        WHEN GREATEST(
            l.cantidad_inicial - ventas.cantidad_vendida,
            0
        ) = 0
        THEN 'Agotado'
        ELSE l.estado
    END

FROM ventas

WHERE l.id_lote = ventas.id_lote;
commit; 