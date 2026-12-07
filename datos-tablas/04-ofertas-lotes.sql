begin;
-- ============================================================
-- 10. OFERTA (40)
-- Los estados Pendiente y Disponible permiten comprar.
-- Las ofertas antiguas conservan su historial.
-- ============================================================

INSERT INTO oferta
(id_oferta, precio, procedencia, fecha_inicio, fecha_fin,
 estado, id_productor, id_producto)
VALUES

-- Ofertas historicas pendientes: productor-producto 1 a 5.

(1, 4000, 'Finca El Roble', CURRENT_DATE-60, NULL, 'Pendiente', 1, 1),
(2, 3500, 'Huerta La Esperanza', CURRENT_DATE-60, NULL, 'Pendiente', 2, 2),
(3, 3000, 'Cultivos San Miguel', CURRENT_DATE-60, NULL, 'Pendiente', 3, 3),
(4, 4500, 'Agroecologica La Colina', CURRENT_DATE-60, NULL, 'Pendiente', 4, 4),
(5, 5000, 'Finca Los Naranjos', CURRENT_DATE-60, NULL, 'Pendiente', 5, 5),

-- Otras ofertas pendientes.

(6, 5200, 'Hortalizas El Bosque', CURRENT_DATE-30, NULL, 'Pendiente', 6, 6),
(7, 3800, 'Frutos del Valle', CURRENT_DATE-30, NULL, 'Pendiente', 7, 7),
(8, 2500, 'Asociacion Sembrando Vida', CURRENT_DATE-30, NULL, 'Pendiente', 8, 8),
(9, 3200, 'Granja La Primavera', CURRENT_DATE-30, NULL, 'Pendiente', 9, 9),

-- Oferta finalizada.

(10, 2800, 'Finca El Porvenir', CURRENT_DATE-90, CURRENT_DATE-5, 'No disponible', 10, 10),

-- Ofertas disponibles.

(11, 6000, 'Cafe Montana Verde', CURRENT_DATE-20, NULL, 'Disponible', 11, 11),
(12, 7000, 'Mieles del Campo', CURRENT_DATE-20, NULL, 'Disponible', 12, 12),
(13, 4500, 'Conservas La Abuela', CURRENT_DATE-20, NULL, 'Disponible', 13, 13),
(14, 4000, 'Lacteos La Pradera', CURRENT_DATE-20, NULL, 'Disponible', 14, 14),
(15, 3800, 'Alimentos Raiz', CURRENT_DATE-20, NULL, 'Disponible', 15, 15),
(16, 8500, 'Finca El Roble', CURRENT_DATE-20, NULL, 'Disponible', 1, 16),
(17, 12000, 'Huerta La Esperanza', CURRENT_DATE-20, NULL, 'Disponible', 2, 17),
(18, 6000, 'Cultivos San Miguel', CURRENT_DATE-20, NULL, 'Disponible', 3, 18),
(19, 14000, 'Agroecologica La Colina', CURRENT_DATE-20, NULL, 'Disponible', 4, 19),
(20, 9000, 'Finca Los Naranjos', CURRENT_DATE-20, NULL, 'Disponible', 5, 20),
(21, 18000, 'Hortalizas El Bosque', CURRENT_DATE-20, NULL, 'Disponible', 6, 21),
(22, 7000, 'Frutos del Valle', CURRENT_DATE-20, NULL, 'Disponible', 7, 22),
(23, 16000, 'Asociacion Sembrando Vida', CURRENT_DATE-20, NULL, 'Disponible', 8, 23),
(24, 11000, 'Granja La Primavera', CURRENT_DATE-20, NULL, 'Disponible', 9, 24),
(25, 8000, 'Finca El Porvenir', CURRENT_DATE-20, NULL, 'Disponible', 10, 25),
(26, 9500, 'Cafe Montana Verde', CURRENT_DATE-20, NULL, 'Disponible', 11, 26),

-- Ofertas finalizadas de productos no comercializados.

(27, 10000, 'Mieles del Campo', CURRENT_DATE-60, CURRENT_DATE-2, 'No disponible', 12, 27),
(28, 8500, 'Conservas La Abuela', CURRENT_DATE-60, CURRENT_DATE-2, 'No disponible', 13, 28),
(29, 14000, 'Lacteos La Pradera', CURRENT_DATE-60, CURRENT_DATE-2, 'No disponible', 14, 29),
(30, 7000, 'Alimentos Raiz', CURRENT_DATE-60, CURRENT_DATE-2, 'No disponible', 15, 30),

-- Nuevas ofertas disponibles de los primeros cinco productos.

(31, 4300, 'Finca El Roble', CURRENT_DATE-3, NULL, 'Disponible', 1, 1),
(32, 3700, 'Huerta La Esperanza', CURRENT_DATE-3, NULL, 'Disponible', 2, 2),
(33, 3300, 'Cultivos San Miguel', CURRENT_DATE-3, NULL, 'Disponible', 3, 3),
(34, 4700, 'Agroecologica La Colina', CURRENT_DATE-3, NULL, 'Disponible', 4, 4),
(35, 5200, 'Finca Los Naranjos', CURRENT_DATE-3, NULL, 'Disponible', 5, 5),

-- Ofertas alternativas pendientes de otros productores.

(36, 4100, 'Hortalizas El Bosque', CURRENT_DATE-7, NULL, 'Pendiente', 6, 1),
(37, 3600, 'Frutos del Valle', CURRENT_DATE-7, NULL, 'Pendiente', 7, 2),
(38, 3400, 'Asociacion Sembrando Vida', CURRENT_DATE-7, NULL, 'Pendiente', 8, 3),
(39, 4600, 'Granja La Primavera', CURRENT_DATE-7, NULL, 'Pendiente', 9, 4),
(40, 5100, 'Finca El Porvenir', CURRENT_DATE-7, NULL, 'Pendiente', 10, 5);


-- ============================================================
-- 11. LOTE (46)
--
-- Lotes 1 a 40: uno por cada oferta.
-- Lotes 41 a 45: lotes adicionales de ofertas 31 a 35.
-- Lote 46: lote adicional de oferta 1.
--
-- Frescos: fecha_cosecha.
-- Procesados: fecha_elaboracion y fecha_vencimiento.
-- ============================================================

WITH mapa AS (
    SELECT
        n AS id_lote,
        CASE
            WHEN n BETWEEN 41 AND 45 THEN n - 10
            WHEN n = 46 THEN 1
            ELSE n
        END AS id_oferta
    FROM generate_series(1, 46) AS serie(n)
)
INSERT INTO lote
(id_lote, codigo_lote, cantidad_inicial, cantidad_disponible,
 fecha_cosecha, fecha_elaboracion, fecha_vencimiento,
 fecha_registro, estado, id_oferta)

SELECT
    m.id_lote,
    'LOT-' || LPAD(m.id_lote::TEXT, 3, '0'),
    100,

    CASE
        WHEN m.id_lote IN (10, 20, 27, 28, 29, 30)
        THEN 0
        ELSE 100
    END,

    CASE
        WHEN p.id_producto <= 15
        THEN CURRENT_DATE - (m.id_lote % 20)
        ELSE NULL
    END,

    CASE
        WHEN p.id_producto > 15
        THEN CURRENT_DATE - (m.id_lote % 120)
        ELSE NULL
    END,

    CASE
        WHEN p.id_producto > 15
        THEN CURRENT_DATE + ((m.id_lote % 120) + 30)
        ELSE NULL
    END,

    CURRENT_DATE - (m.id_lote % 15),

    CASE
        WHEN m.id_lote IN (10, 27, 28, 29, 30)
        THEN 'Retirado'
        WHEN m.id_lote = 20
        THEN 'Agotado'
        ELSE 'Disponible'
    END,

    m.id_oferta

FROM mapa m
INNER JOIN oferta o
    ON o.id_oferta = m.id_oferta
INNER JOIN producto p
    ON p.id_producto = o.id_producto;

commit; 