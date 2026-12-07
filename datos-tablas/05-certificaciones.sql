begin;

-- ============================================================
-- 12. TIPO_CERTIFICACION (4)
-- ============================================================

INSERT INTO tipo_certificacion
(id_tipo_certificacion, nombre, descripcion)
VALUES
(1, 'Produccion organica', 'Certificacion de produccion organica'),
(2, 'Buenas practicas agricolas', 'Certificacion BPA'),
(3, 'Comercio justo', 'Certificacion de comercio justo'),
(4, 'Certificacion ecologica', 'Certificacion de produccion ecologica');


-- ============================================================
-- 13. ENTIDAD_CERTIFICADORA (4)
-- ============================================================

INSERT INTO entidad_certificadora
(id_entidad_certificadora, nombre, identificacion,
 pais, telefono, correo, sitio_web)
VALUES
(1, 'Certificadora Organica de Caldas', '900100001-1',
 'Colombia', '6068000001', 'organica@ejemplo.com', 'https://ejemplo.com/organica'),

(2, 'Instituto de Buenas Practicas Agricolas', '900100002-8',
 'Colombia', '6068000002', 'bpa@ejemplo.com', 'https://ejemplo.com/bpa'),

(3, 'Asociacion de Comercio Justo', '900100003-5',
 'Colombia', '6068000003', 'comercio@ejemplo.com', 'https://ejemplo.com/comercio'),

(4, 'Organismo Ecologico Nacional', '900100004-2',
 'Colombia', '6068000004', 'ecologico@ejemplo.com', 'https://ejemplo.com/ecologico');


-- ============================================================
-- 14. CERTIFICACION (28)
--
-- Se generan:
-- - Certificaciones vigentes.
-- - Certificaciones proximas a vencer.
-- - Certificaciones vencidas.
-- - Certificaciones suspendidas y revocadas.
-- - Certificaciones de productores y productos.
--
-- La fecha de vencimiento se calcula respecto a CURRENT_DATE.
-- ============================================================

INSERT INTO certificacion
(id_certificacion, codigo_certificado, fecha_expedicion,
 fecha_vencimiento, estado, id_tipo_certificacion,
 id_entidad_certificadora, id_productor, id_producto)

SELECT
    n,
    'CERT-' || LPAD(n::TEXT, 3, '0'),

    CURRENT_DATE - (400 + n),

    CASE
        WHEN n % 4 = 1 THEN CURRENT_DATE + 15
        WHEN n % 4 = 2 THEN CURRENT_DATE - 30
        WHEN n % 4 = 3 THEN CURRENT_DATE + 120
        ELSE NULL
    END,

    CASE
        WHEN n IN (7, 14, 21) THEN 'Suspendida'
        WHEN n IN (8, 16, 24) THEN 'Revocada'
        WHEN n % 4 = 2 THEN 'Vencida'
        ELSE 'Vigente'
    END,

    ((n - 1) % 4) + 1,
    ((n - 1) % 4) + 1,

    CASE
        WHEN n % 3 = 0 OR n IN (17, 25)
        THEN NULL
        ELSE ((n - 1) % 15) + 1
    END,

    CASE
        WHEN n % 3 = 0 OR n IN (17, 25)
        THEN ((n - 1) % 30) + 1
        ELSE NULL
    END

FROM generate_series(1, 28) AS serie(n);

commit; 