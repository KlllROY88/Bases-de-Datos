begin;

-- ============================================================
-- VALIDACION DE REGISTROS
-- ============================================================

SELECT 'municipio' AS tabla, COUNT(*) AS registros FROM municipio
UNION ALL
SELECT 'zona', COUNT(*) FROM zona
UNION ALL
SELECT 'productor', COUNT(*) FROM productor
UNION ALL
SELECT 'cliente', COUNT(*) FROM cliente
UNION ALL
SELECT 'categoria', COUNT(*) FROM categoria
UNION ALL
SELECT 'unidad_medida', COUNT(*) FROM unidad_medida
UNION ALL
SELECT 'producto', COUNT(*) FROM producto
UNION ALL
SELECT 'producto_fresco', COUNT(*) FROM producto_fresco
UNION ALL
SELECT 'producto_procesado', COUNT(*) FROM producto_procesado
UNION ALL
SELECT 'oferta', COUNT(*) FROM oferta
UNION ALL
SELECT 'lote', COUNT(*) FROM lote
UNION ALL
SELECT 'tipo_certificacion', COUNT(*) FROM tipo_certificacion
UNION ALL
SELECT 'entidad_certificadora', COUNT(*) FROM entidad_certificadora
UNION ALL
SELECT 'certificacion', COUNT(*) FROM certificacion
UNION ALL
SELECT 'pedido', COUNT(*) FROM pedido
UNION ALL
SELECT 'detalle_pedido', COUNT(*) FROM detalle_pedido
UNION ALL
SELECT 'envio', COUNT(*) FROM envio
ORDER BY tabla;


-- TOTAL GENERAL: DEBE SER 299

SELECT
    SUM(registros) AS total_registros
FROM (
    SELECT COUNT(*) AS registros FROM municipio
    UNION ALL SELECT COUNT(*) FROM zona
    UNION ALL SELECT COUNT(*) FROM productor
    UNION ALL SELECT COUNT(*) FROM cliente
    UNION ALL SELECT COUNT(*) FROM categoria
    UNION ALL SELECT COUNT(*) FROM unidad_medida
    UNION ALL SELECT COUNT(*) FROM producto
    UNION ALL SELECT COUNT(*) FROM producto_fresco
    UNION ALL SELECT COUNT(*) FROM producto_procesado
    UNION ALL SELECT COUNT(*) FROM oferta
    UNION ALL SELECT COUNT(*) FROM lote
    UNION ALL SELECT COUNT(*) FROM tipo_certificacion
    UNION ALL SELECT COUNT(*) FROM entidad_certificadora
    UNION ALL SELECT COUNT(*) FROM certificacion
    UNION ALL SELECT COUNT(*) FROM pedido
    UNION ALL SELECT COUNT(*) FROM detalle_pedido
    UNION ALL SELECT COUNT(*) FROM envio
) AS resumen;

commit; 