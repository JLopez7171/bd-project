INSERT IGNORE INTO imputado (ci, nombre, apellido, alias, fecha_nacimiento, sexo, descripcion_fisica, antecedentes, peligrosidad, usuario_registro)
VALUES
('52345671', 'Diego', 'Martinez', 'El Rapido', '1988-12-05', 'M',
 '1.80 m, contextura atletica, cicatriz en ceja derecha', 'Hurto de vehiculo 2016', 'media', 1),

('53456782', 'Lucia', 'Benitez', 'Arania', '1990-04-18', 'F',
 '1.63 m, tatuaje de telarana en la mano izquierda', 'Extorsion 2022', 'alta', 2),

('54567893', 'Gabriel', 'Silva', 'El Zorro', '1983-09-30', 'M',
 '1.75 m, barba fina, ojos azules', 'Falsificacion de documentos 2017', 'baja', 3),

('55678904', 'Valentina', 'Acosta', 'La Voz', '1998-01-11', 'F',
 '1.69 m, cabello castano, voz muy particular', 'Participacion en banda criminal 2021', 'media', 4),

('56789015', 'Ricardo', 'Suarez', 'Martillo', '1975-07-22', 'M',
 '1.92 m, musculoso, multiples tatuajes', 'Homicidio culposo 2014', 'alta', 5);


INSERT IGNORE INTO prision (nombre, tipo, direccion, ciudad, capacidad, telefono, director, observaciones)
VALUES
('Unidad Penitenciaria Sur', 'penal', 'Camino Los Horneros 3450', 'Canelones', 1200, '2298-3344', 'Comisario Ernesto Pacheco', 'Cuenta con modulo de maxima seguridad'),

('Centro de Detencion Las Piedras', 'carcel', 'Av. Artigas 2015', 'Las Piedras', 850, '2366-5500', 'Inspector Ana Dominguez', 'Reclusos de mediana peligrosidad'),

('Comisaria 12da', 'comisaria', 'Bvar. Artigas 1901', 'Montevideo', 90, '2201-3322', 'Suboficial Ricardo Mendez', 'Alojamiento temporal para detenidos'),

('Centro de Rehabilitacion Este', 'centro de rehabilitacion', 'Ruta 8 Km 48', 'Minas', 400, '4442-1722', 'Mayor Paula Cabrera', 'Programas de reinsercion y talleres laborales'),


('Centro de Rehabilitación Este', 'centro de rehabilitacion', 'Ruta 8 Km 48', 'Minas', 400, '4442-1722', 'Mayor Paula Cabrera', 'Programas de reinserción y talleres laborales');

INSERT IGNORE INTO antecedente (id_imputado, tipo_delito, descripcion, fecha_delito, lugar, sentencia, estado_causa, agente_registro)
VALUES
(11, 'Hurto de vehiculo', 'Robo de automovil estacionado con herramientas especializadas', '2016-03-12', 'Montevideo', '2 anos de prision', 'cerrada', 1),

(7, 'Extorsion', 'Amenazas mediante comunicaciones digitales exigiendo dinero', '2022-08-21', 'Rivera', '6 anos de prision', 'en juicio', 2),

(8, 'Falsificacion', 'Produccion y venta de documentos falsos para migracion', '2017-05-03', 'Montevideo', '18 meses de prision', 'cerrada', 3),

(9, 'Asociacion para delinquir', 'Participacion en banda dedicada a robos organizados', '2021-09-14', 'San Jose', '3 anos de prision', 'cerrada', 4),

(10, 'Homicidio culposo', 'Accidente de transito con resultado fatal', '2014-02-28', 'Florida', '5 anos de prision efectiva', 'cerrada', 5);


INSERT IGNORE INTO reclusion (id_imputado, id_prision, fecha_ingreso, fecha_salida, motivo, sentencia, estado, agente_registro, observaciones)
VALUES
(11, 1, '2016-04-01', '2018-04-01', 'condena', '2 anos por hurto de vehiculo', 'liberado', 1, 'Participo en talleres de mecanica'),

(7, 2, '2022-09-01', NULL, 'prision preventiva', 'Pendiente de sentencia', 'activo', 2, 'Bajo vigilancia especial por intento de fuga'),

(8, 4, '2017-06-10', '2018-12-10', 'condena', '18 meses por falsificacion', 'liberado', 3, 'Buen comportamiento, sin incidentes'),

(9, 3, '2021-10-02', '2024-10-02', 'condena', '3 anos por asociacion delictiva', 'liberado', 4, 'Se integro a programa educativo'),

(10, 1, '2014-03-15', '2019-03-15', 'condena', '5 anos por homicidio culposo', 'liberado', 5, 'Buena conducta, cumplio condena completa');

