begin;
-- ============================================================
-- 17. ENVIO (10)
-- Los envios corresponden a los pedidos 1 a 10.
-- ============================================================

INSERT INTO envio
(id_envio, direccion_entrega, fecha_programada,
 fecha_efectiva, estado, transportadora,
 codigo_seguimiento, id_pedido, id_municipio)
VALUES

(1, 'Carrera 23 # 45-10',
 ((CURRENT_DATE-38)::TIMESTAMP + TIME '10:00') AT TIME ZONE 'America/Bogota',
 ((CURRENT_DATE-38)::TIMESTAMP + TIME '13:30') AT TIME ZONE 'America/Bogota',
 'Entregado', 'Mensajeria Caldas', 'ENV-001', 1, 1),

(2, 'Calle 12 # 20-15',
 ((CURRENT_DATE-33)::TIMESTAMP + TIME '10:00') AT TIME ZONE 'America/Bogota',
 ((CURRENT_DATE-33)::TIMESTAMP + TIME '14:10') AT TIME ZONE 'America/Bogota',
 'Entregado', 'Mensajeria Caldas', 'ENV-002', 2, 1),

(3, 'Carrera 8 # 15-20',
 ((CURRENT_DATE-8)::TIMESTAMP + TIME '10:00') AT TIME ZONE 'America/Bogota',
 NULL,
 'En tránsito', 'Envios del Eje', 'ENV-003', 3, 2),

(4, 'Calle 30 # 10-25',
 ((CURRENT_DATE-1)::TIMESTAMP + TIME '10:00') AT TIME ZONE 'America/Bogota',
 NULL,
 'Pendiente', 'Envios del Eje', 'ENV-004', 4, 1),

(5, 'Carrera 5 # 12-40',
 ((CURRENT_DATE-23)::TIMESTAMP + TIME '10:00') AT TIME ZONE 'America/Bogota',
 NULL,
 'Cancelado', 'Mensajeria Caldas', 'ENV-005', 5, 3),

(6, 'Calle 40 # 18-12',
 ((CURRENT_DATE-18)::TIMESTAMP + TIME '10:00') AT TIME ZONE 'America/Bogota',
 ((CURRENT_DATE-18)::TIMESTAMP + TIME '12:20') AT TIME ZONE 'America/Bogota',
 'Entregado', 'Mensajeria Caldas', 'ENV-006', 6, 2),

(7, 'Carrera 15 # 22-18',
 ((CURRENT_DATE-3)::TIMESTAMP + TIME '10:00') AT TIME ZONE 'America/Bogota',
 NULL,
 'En tránsito', 'Envios del Eje', 'ENV-007', 7, 1),

(8, 'Calle 18 # 14-30',
 ((CURRENT_DATE+1)::TIMESTAMP + TIME '10:00') AT TIME ZONE 'America/Bogota',
 NULL,
 'Pendiente', 'Mensajeria Caldas', 'ENV-008', 8, 1),

(9, 'Carrera 6 # 8-16',
 ((CURRENT_DATE-13)::TIMESTAMP + TIME '10:00') AT TIME ZONE 'America/Bogota',
 ((CURRENT_DATE-13)::TIMESTAMP + TIME '15:00') AT TIME ZONE 'America/Bogota',
 'Entregado', 'Envios del Eje', 'ENV-009', 9, 3),

(10, 'Calle 9 # 11-22',
 ((CURRENT_DATE-10)::TIMESTAMP + TIME '10:00') AT TIME ZONE 'America/Bogota',
 ((CURRENT_DATE-10)::TIMESTAMP + TIME '16:00') AT TIME ZONE 'America/Bogota',
 'Entregado', 'Mensajeria Caldas', 'ENV-010', 10, 2);


-- ============================================================
-- ACTUALIZAR SECUENCIAS IDENTITY
--
-- Como insertamos identificadores manualmente, debemos
-- sincronizar las secuencias para futuros INSERT automaticos.
-- ============================================================

SELECT setval(pg_get_serial_sequence('municipio','id_municipio'),
              (SELECT MAX(id_municipio) FROM municipio), true);

SELECT setval(pg_get_serial_sequence('zona','id_zona'),
              (SELECT MAX(id_zona) FROM zona), true);

SELECT setval(pg_get_serial_sequence('productor','id_productor'),
              (SELECT MAX(id_productor) FROM productor), true);

SELECT setval(pg_get_serial_sequence('cliente','id_cliente'),
              (SELECT MAX(id_cliente) FROM cliente), true);

SELECT setval(pg_get_serial_sequence('categoria','id_categoria'),
              (SELECT MAX(id_categoria) FROM categoria), true);

SELECT setval(pg_get_serial_sequence('unidad_medida','id_unidad'),
              (SELECT MAX(id_unidad) FROM unidad_medida), true);

SELECT setval(pg_get_serial_sequence('producto','id_producto'),
              (SELECT MAX(id_producto) FROM producto), true);

SELECT setval(pg_get_serial_sequence('oferta','id_oferta'),
              (SELECT MAX(id_oferta) FROM oferta), true);

SELECT setval(pg_get_serial_sequence('lote','id_lote'),
              (SELECT MAX(id_lote) FROM lote), true);

SELECT setval(pg_get_serial_sequence('tipo_certificacion','id_tipo_certificacion'),
              (SELECT MAX(id_tipo_certificacion) FROM tipo_certificacion), true);

SELECT setval(pg_get_serial_sequence('entidad_certificadora','id_entidad_certificadora'),
              (SELECT MAX(id_entidad_certificadora) FROM entidad_certificadora), true);

SELECT setval(pg_get_serial_sequence('certificacion','id_certificacion'),
              (SELECT MAX(id_certificacion) FROM certificacion), true);

SELECT setval(pg_get_serial_sequence('pedido','id_pedido'),
              (SELECT MAX(id_pedido) FROM pedido), true);

SELECT setval(pg_get_serial_sequence('envio','id_envio'),
              (SELECT MAX(id_envio) FROM envio), true);
commit; 