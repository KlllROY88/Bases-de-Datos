begin;

-- ============================================================
-- 03. PRODUCTOR (15)
-- ============================================================

INSERT INTO productor
(id_productor, tipo_documento, numero_documento, nombre,
 telefono, correo, direccion, fecha_registro, estado, id_zona)
VALUES
(1, 'CC', '100100001', 'Finca El Roble',
 '3101000001', 'roble@ejemplo.com', 'Vereda El Rosario', CURRENT_DATE-600, 'Activo', 1),

(2, 'CC', '100100002', 'Huerta La Esperanza',
 '3101000002', 'esperanza@ejemplo.com', 'Sector La Linda', CURRENT_DATE-550, 'Activo', 1),

(3, 'CC', '100100003', 'Cultivos San Miguel',
 '3101000003', 'sanmiguel@ejemplo.com', 'Vereda Alto Bonito', CURRENT_DATE-500, 'Activo', 1),

(4, 'CC', '100100004', 'Agroecologica La Colina',
 '3101000004', 'colina@ejemplo.com', 'Sector La Enea', CURRENT_DATE-480, 'Activo', 2),

(5, 'CC', '100100005', 'Finca Los Naranjos',
 '3101000005', 'naranjos@ejemplo.com', 'Vereda El Aguila', CURRENT_DATE-450, 'Activo', 2),

(6, 'CC', '100100006', 'Hortalizas El Bosque',
 '3101000006', 'bosque@ejemplo.com', 'Sector La Florida', CURRENT_DATE-420, 'Activo', 2),

(7, 'CC', '100100007', 'Frutos del Valle',
 '3101000007', 'frutos@ejemplo.com', 'Vereda Llanitos', CURRENT_DATE-400, 'Activo', 3),

(8, 'NIT', '901100008-1', 'Asociacion Sembrando Vida',
 '3101000008', 'sembrando@ejemplo.com', 'Vereda La Floresta', CURRENT_DATE-380, 'Activo', 3),

(9, 'CC', '100100009', 'Granja La Primavera',
 '3101000009', 'primavera@ejemplo.com', 'Sector Gallinazo', CURRENT_DATE-350, 'Activo', 3),

(10, 'CC', '100100010', 'Finca El Porvenir',
 '3101000010', 'porvenir@ejemplo.com', 'Vereda El Tablazo', CURRENT_DATE-320, 'Activo', 4),

(11, 'CC', '100100011', 'Cafe Montana Verde',
 '3101000011', 'montana@ejemplo.com', 'Sector Guayabal', CURRENT_DATE-300, 'Activo', 4),

(12, 'CC', '100100012', 'Mieles del Campo',
 '3101000012', 'mieles@ejemplo.com', 'Vereda La Quiebra', CURRENT_DATE-280, 'Activo', 4),

(13, 'NIT', '901100013-1', 'Conservas La Abuela',
 '3101000013', 'conservas@ejemplo.com', 'Vereda El Trebol', CURRENT_DATE-250, 'Activo', 5),

(14, 'NIT', '901100014-8', 'Lacteos La Pradera',
 '3101000014', 'pradera@ejemplo.com', 'Sector La Pradera', CURRENT_DATE-220, 'Activo', 5),

(15, 'NIT', '901100015-5', 'Alimentos Raiz',
 '3101000015', 'raiz@ejemplo.com', 'Vereda Alto del Naranjo', CURRENT_DATE-200, 'Activo', 5);


-- ============================================================
-- 04. CLIENTE (16)
-- Los clientes 13, 14, 15 y 16 no tendran pedidos.
-- ============================================================

INSERT INTO cliente
(id_cliente, tipo_documento, numero_documento, nombre, apellidos,
 telefono, correo, direccion, fecha_registro, estado)
VALUES
(1, 'CC', '200100001', 'Andres', 'Gomez',
 '3202000001', 'andres@ejemplo.com', 'Manizales Centro', CURRENT_DATE-300, 'Activo'),

(2, 'CC', '200100002', 'Laura', 'Martinez',
 '3202000002', 'laura@ejemplo.com', 'La Enea', CURRENT_DATE-280, 'Activo'),

(3, 'CC', '200100003', 'Carlos', 'Ramirez',
 '3202000003', 'carlos@ejemplo.com', 'Palermo', CURRENT_DATE-260, 'Activo'),

(4, 'CC', '200100004', 'Sofia', 'Hernandez',
 '3202000004', 'sofia@ejemplo.com', 'Villamaria', CURRENT_DATE-240, 'Activo'),

(5, 'CC', '200100005', 'Daniel', 'Lopez',
 '3202000005', 'daniel@ejemplo.com', 'Manizales', CURRENT_DATE-220, 'Activo'),

(6, 'CC', '200100006', 'Valentina', 'Castro',
 '3202000006', 'valentina@ejemplo.com', 'La Enea', CURRENT_DATE-200, 'Activo'),

(7, 'CC', '200100007', 'Mateo', 'Torres',
 '3202000007', 'mateo@ejemplo.com', 'Chinchina', CURRENT_DATE-180, 'Activo'),

(8, 'CC', '200100008', 'Camila', 'Rojas',
 '3202000008', 'camila@ejemplo.com', 'Villamaria', CURRENT_DATE-160, 'Activo'),

(9, 'CC', '200100009', 'Sebastian', 'Vargas',
 '3202000009', 'sebastian@ejemplo.com', 'Manizales', CURRENT_DATE-140, 'Activo'),

(10, 'CC', '200100010', 'Mariana', 'Diaz',
 '3202000010', 'mariana@ejemplo.com', 'Chinchina', CURRENT_DATE-120, 'Activo'),

(11, 'CC', '200100011', 'Julian', 'Morales',
 '3202000011', 'julian@ejemplo.com', 'Villamaria', CURRENT_DATE-100, 'Activo'),

(12, 'CC', '200100012', 'Isabella', 'Restrepo',
 '3202000012', 'isabella@ejemplo.com', 'Manizales', CURRENT_DATE-90, 'Activo'),

(13, 'CC', '200100013', 'Nicolas', 'Mejia',
 '3202000013', 'nicolas@ejemplo.com', 'Manizales', CURRENT_DATE-80, 'Activo'),

(14, 'CC', '200100014', 'Gabriela', 'Ospina',
 '3202000014', 'gabriela@ejemplo.com', 'Villamaria', CURRENT_DATE-70, 'Activo'),

(15, 'CC', '200100015', 'Samuel', 'Cardona',
 '3202000015', 'samuel@ejemplo.com', 'Chinchina', CURRENT_DATE-60, 'Activo'),

(16, 'CC', '200100016', 'Lucia', 'Arango',
 '3202000016', 'lucia@ejemplo.com', 'Manizales', CURRENT_DATE-50, 'Activo');


commit; 