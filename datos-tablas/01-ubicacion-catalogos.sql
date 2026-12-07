begin;

-- ============================================================
-- 01. MUNICIPIO (3)
-- ============================================================

INSERT INTO municipio
(id_municipio, nombre_municipio, departamento)
VALUES
(1, 'Manizales', 'Caldas'),
(2, 'Villamaria', 'Caldas'),
(3, 'Chinchina', 'Caldas');


-- ============================================================
-- 02. ZONA (5)
-- ============================================================

INSERT INTO zona
(id_zona, nombre, descripcion, id_municipio)
VALUES
(1, 'Centro', 'Zona central de Manizales', 1),
(2, 'La Enea', 'Zona agricola de Manizales', 1),
(3, 'Zona rural', 'Sector rural de Villamaria', 2),
(4, 'Zona cafetera', 'Sector productivo de Chinchina', 3),
(5, 'Veredas orientales', 'Zona rural de Villamaria', 2);

commit; 