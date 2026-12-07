begin;
-- ============================================================
-- 05. CATEGORIA (5)
-- ============================================================

INSERT INTO categoria
(id_categoria, nombre, descripcion, estado)
VALUES
(1, 'Frutas', 'Frutas frescas de produccion local', 'Activa'),
(2, 'Verduras', 'Hortalizas y verduras frescas', 'Activa'),
(3, 'Cereales y legumbres', 'Granos y legumbres naturales', 'Activa'),
(4, 'Procesados artesanales', 'Alimentos elaborados artesanalmente', 'Activa'),
(5, 'Productos naturales', 'Productos naturales y derivados', 'Activa');

-- ============================================================
-- 06. UNIDAD_MEDIDA (5)
-- ============================================================

INSERT INTO unidad_medida
(id_unidad, nombre, abreviatura, tipo_magnitud)
VALUES
(1, 'Kilogramo', 'kg', 'Masa'),
(2, 'Gramo', 'g', 'Masa'),
(3, 'Litro', 'L', 'Volumen'),
(4, 'Unidad', 'und', 'Conteo'),
(5, 'Frasco', 'frasco', 'Presentacion');


-- ============================================================
-- 07. PRODUCTO (30)
-- ============================================================

INSERT INTO producto
(id_producto, nombre, descripcion, estado, id_categoria, id_unidad)
VALUES
(1, 'Tomate chonto', 'Tomate fresco de cultivo local', 'Activo', 2, 1),
(2, 'Zanahoria', 'Zanahoria fresca', 'Activo', 2, 1),
(3, 'Lechuga crespa', 'Lechuga de hoja verde', 'Activo', 2, 4),
(4, 'Mango tommy', 'Mango fresco madurado naturalmente', 'Activo', 1, 1),
(5, 'Banano', 'Banano de produccion local', 'Activo', 1, 1),
(6, 'Aguacate hass', 'Aguacate fresco', 'Activo', 1, 1),
(7, 'Fresa', 'Fresa fresca de cultivo local', 'Activo', 1, 1),
(8, 'Papa criolla', 'Papa criolla seleccionada', 'Activo', 2, 1),
(9, 'Cebolla larga', 'Cebolla larga fresca', 'Activo', 2, 1),
(10, 'Cilantro', 'Cilantro fresco en manojo', 'Activo', 2, 4),
(11, 'Arroz integral', 'Arroz integral natural', 'Activo', 3, 1),
(12, 'Frijol cargamanto', 'Frijol de produccion local', 'Activo', 3, 1),
(13, 'Maiz tierno', 'Maiz fresco seleccionado', 'Activo', 3, 1),
(14, 'Naranja valencia', 'Naranja dulce', 'Activo', 1, 1),
(15, 'Limon tahiti', 'Limon fresco', 'Activo', 1, 1),
(16, 'Mermelada de mora', 'Mermelada artesanal de mora', 'Activo', 4, 5),
(17, 'Miel artesanal', 'Miel natural de abejas', 'Activo', 5, 5),
(18, 'Yogur natural artesanal', 'Yogur de elaboracion artesanal', 'Activo', 5, 3),
(19, 'Queso campesino', 'Queso artesanal', 'Activo', 5, 1),
(20, 'Harina de platano', 'Harina natural de platano', 'Activo', 4, 2),
(21, 'Cafe tostado', 'Cafe tostado de origen local', 'Activo', 5, 2),
(22, 'Panela pulverizada', 'Panela natural pulverizada', 'Activo', 4, 2),
(23, 'Granola artesanal', 'Mezcla artesanal de cereales', 'Activo', 5, 2),
(24, 'Arequipe artesanal', 'Arequipe de elaboracion tradicional', 'Activo', 5, 5),
(25, 'Salsa de tomate natural', 'Salsa artesanal de tomate', 'Activo', 4, 5),
(26, 'Chips de platano', 'Chips artesanales de platano', 'Activo', 4, 2),
(27, 'Galletas integrales', 'Galletas de cereales integrales', 'Activo', 4, 2),
(28, 'Conserva de guayaba', 'Conserva artesanal de guayaba', 'Activo', 4, 5),
(29, 'Chocolate artesanal', 'Chocolate de produccion local', 'Activo', 5, 2),
(30, 'Te de hierbas', 'Mezcla de hierbas naturales', 'Inactivo', 5, 2);


-- ============================================================
-- 08. PRODUCTO_FRESCO (15)
-- ============================================================

INSERT INTO producto_fresco
(id_producto, tiempo_conservacion, condiciones_almacenamiento)
VALUES
(1, 10, 'Refrigeracion entre 8 y 12 grados'),
(2, 25, 'Lugar fresco y seco'),
(3, 7, 'Refrigeracion y humedad controlada'),
(4, 8, 'Lugar fresco y ventilado'),
(5, 7, 'Temperatura ambiente'),
(6, 12, 'Refrigeracion moderada'),
(7, 5, 'Refrigeracion entre 2 y 5 grados'),
(8, 30, 'Lugar fresco y oscuro'),
(9, 15, 'Lugar fresco y ventilado'),
(10, 5, 'Refrigeracion'),
(11, 180, 'Lugar seco y protegido de humedad'),
(12, 180, 'Lugar seco y ventilado'),
(13, 10, 'Refrigeracion'),
(14, 20, 'Lugar fresco y ventilado'),
(15, 25, 'Lugar fresco y ventilado');


-- ============================================================
-- 09. PRODUCTO_PROCESADO (15)
-- ============================================================

INSERT INTO producto_procesado
(id_producto, tipo_proceso)
VALUES
(16, 'Coccion y concentracion'),
(17, 'Extraccion y filtrado'),
(18, 'Fermentacion lactica'),
(19, 'Coagulacion y prensado'),
(20, 'Deshidratacion y molienda'),
(21, 'Tostion y molienda'),
(22, 'Evaporacion y pulverizacion'),
(23, 'Mezcla y horneado'),
(24, 'Coccion y concentracion'),
(25, 'Coccion y pasteurizacion'),
(26, 'Fritura y deshidratacion'),
(27, 'Horneado'),
(28, 'Coccion y conservacion'),
(29, 'Tostion y refinado'),
(30, 'Secado y mezcla');
commit; 