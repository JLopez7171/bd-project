INSERT INTO imputado (ci, nombre, apellido, alias, fecha_nacimiento, sexo, descripcion_fisica, antecedentes, peligrosidad, usuario_registro)
VALUES
('45123456', 'Carlos', 'Perez', 'El Toro', '1985-03-14', 'M', '1.85 m, tatuaje de dragon en brazo derecho', 'Robo agravado 2015', 'alta', 1),
('48234567', 'Maria', 'Lopez', 'La Gata', '1992-06-21', 'F', '1.68 m, cabello negro, ojos verdes', 'Fraude financiero 2020', 'media', 2),
('49345678', 'Juan', 'Gomez', 'El Flaco', '1978-11-03', 'M', '1.90 m, delgado, cicatriz en mejilla izquierda', 'Trafico de armas 2018', 'alta', 3),
('50456789', 'Sofia', 'Rodriguez', 'La Sombra', '1995-02-09', 'F', '1.70 m, cabello rojo, varios piercings', 'Robo menor 2021', 'baja', 4),
('51567890', 'Pedro', 'Fernandez', 'El Zurdo', '1980-09-27', 'M', '1.78 m, zurdo, barba cerrada', 'Lesiones personales 2019', 'media', 5),
('52678901', 'Luis', 'Martinez', 'El Rayo', '1987-04-15', 'M', '1.82 m, fuerte, cicatriz en el cuello', 'Robo de vehiculo 2017', 'media', 1),
('53789012', 'Angela', 'Suarez', 'La Viuda', '1991-08-22', 'F', '1.70 m, cabello rubio, ojos marrones', 'Extorsion 2019', 'alta', 1),
('54890123', 'Ricardo', 'Alonso', 'El Viejo', '1972-01-30', 'M', '1.75 m, canoso, cojea al caminar', 'Homicidio 2008', 'alta', 1),
('55901234', 'Valeria', 'Silva', 'La Dama', '1999-12-03', 'F', '1.65 m, delgada, ojos claros', 'Estafa 2022', 'baja', 2),
('57012345', 'Felipe', 'Duran', 'El Toro 2', '1983-09-27', 'M', '1.90 m, musculoso, tatuajes en ambos brazos', 'Peleas clandestinas 2016', 'media', 2),
('58123456', 'Claudia', 'Rios', 'Clau', '1994-07-19', 'F', '1.60 m, cabello ondulado, lunar en la mejilla', 'Hurto 2020', 'baja', 2),
('59234567', 'Oscar', 'Vazquez', 'El Gordo', '1979-11-11', 'M', '1.95 m, sobrepeso, voz ronca', 'Contrabando 2015', 'media', 3),
('50345678', 'Daniela', 'Pereyra', 'La Negra', '1988-03-02', 'F', '1.72 m, cabello negro, mirada intensa', 'Secuestro 2014', 'alta', 3),
('51456789', 'Gustavo', 'Mora', 'El Zorro', '1981-05-09', 'M', '1.80 m, veloz, cicatriz en mano derecha', 'Allanamiento 2013', 'media', 3),
('52567890', 'Rocio', 'Benitez', 'La Coneja', '1997-10-25', 'F', '1.55 m, muy agil, cabello corto', 'Fuga de custodia 2021', 'alta', 4),
('53678901', 'Adrian', 'Ramos', 'El Lento', '1975-06-14', 'M', '1.83 m, caminar pausado', 'Trafico ilegal 2010', 'alta', 4),
('54789012', 'Nadia', 'Franco', 'La Princesa', '2000-01-11', 'F', '1.63 m, joven, ojos verdes', 'Robo a comercio 2022', 'baja', 4),
('55890123', 'Marcos', 'Olivera', 'El Corto', '1993-02-28', 'M', '1.68 m, cabello corto, barba rala', 'Venta de drogas 2018', 'media', 5),
('56901234', 'Romina', 'Aguilar', 'Roma', '1990-09-15', 'F', '1.64 m, cabello castano, tatuaje en tobillo', 'Fraude documental 2017', 'baja', 5),
('57012346', 'Ezequiel', 'Pardo', 'El Lobo', '1986-03-16', 'M', '1.88 m, mirada fuerte', 'Asalto violento 2012', 'alta', 5),
('58123457', 'Lara', 'Herrera', 'Lari', '1995-04-05', 'F', '1.62 m, cabello largo', 'Hackeo 2021', 'media', 1),
('59234568', 'Hector', 'Acosta', 'El Brujo', '1984-08-09', 'M', '1.70 m, tatuajes esotericos', 'Estafa masiva 2016', 'media', 1),
('50345679', 'Elena', 'Soto', 'La Rata', '1993-03-21', 'F', '1.58 m, muy delgada', 'Robo 2019', 'baja', 2),
('51456780', 'Tomas', 'Vega', 'Tomy', '1998-07-10', 'M', '1.76 m, joven, delgado', 'Vandalismo 2020', 'baja', 3),
('52567891', 'Luciana', 'Campos', 'Lucy', '1991-12-19', 'F', '1.61 m, cabello rojizo', 'Encubrimiento 2015', 'media', 4);


INSERT INTO prision (nombre, tipo, direccion, ciudad, capacidad, telefono, director, observaciones)
VALUES
('Penal de Libertad', 'penal', 'Ruta 1 Km 52, Libertad', 'San Jose', 2500, '2345-6789', 'Comisario Jorge Medina', 'Maxima seguridad'),
('Carcel Central de Montevideo', 'carcel', 'Av. de las Leyes 1234', 'Montevideo', 1800, '2333-1122', 'Inspector Laura Cabrera', 'Reclusos de mediana peligrosidad'),
('Comisaria 5ta', 'comisaria', 'Calle Rivera 2201', 'Montevideo', 150, '2204-7788', 'Sargento Miguel Duarte', 'Reclusos temporales o preventivos'),
('Centro de Rehabilitacion Norte', 'centro de rehabilitacion', 'Av. Artigas 450', 'Paysandu', 300, '4722-1122', 'Capitan Andres Rodriguez', 'Enfocado en reinsercion social');



INSERT INTO antecedente (id_imputado, tipo_delito, descripcion, fecha_delito, lugar, sentencia, estado_causa, agente_registro)
VALUES
(1, 'Robo agravado', 'Asalto a mano armada en local comercial', '2015-07-22', 'Montevideo', '8 anos de prision', 'cerrada', 1),
(2, 'Fraude financiero', 'Estafa bancaria mediante suplantacion de identidad', '2020-02-10', 'Canelones', '5 anos de prision', 'cerrada', 2),
(3, 'Trafico de armas', 'Venta ilegal de armamento', '2018-09-15', 'Salto', '10 anos de prision', 'cerrada', 3),
(4, 'Robo menor', 'Hurto de cartera', '2021-11-02', 'Montevideo', '1 ano de libertad vigilada', 'cerrada', 4),
(5, 'Lesiones personales', 'Agresion con arma blanca', '2019-04-13', 'Maldonado', '3 anos de prision', 'cerrada', 5),
(6, 'Robo de vehiculo', 'Sustrajo un auto estacionado', '2017-02-15', 'Montevideo', '3 anos de prision', 'cerrada', 1),
(7, 'Extorsion', 'Amenazo a comerciante', '2019-09-11', 'San Jose', '5 anos de prision', 'cerrada', 1),
(8, 'Homicidio', 'Ataque premeditado', '2008-04-21', 'Rivera', '15 anos de prision', 'cerrada', 1),
(9, 'Estafa', 'Engano mediante venta falsa', '2022-06-10', 'Maldonado', '1 ano de prision', 'abierta', 2),
(10, 'Peleas clandestinas', 'Participacion e incentivo', '2016-12-03', 'Canelones', '2 anos de prision', 'cerrada', 2),
(11, 'Hurto', 'Robo de cartera', '2020-04-19', 'Montevideo', '8 meses de prision', 'cerrada', 2),
(12, 'Contrabando', 'Ingreso ilegal de mercaderia', '2015-10-05', 'Colonia', '4 anos de prision', 'cerrada', 3),
(13, 'Secuestro', 'Retuvo persona 12 horas', '2014-07-14', 'Artigas', '12 anos de prision', 'cerrada', 3),
(14, 'Allanamiento', 'Ingreso sin autorizacion', '2013-03-22', 'Soriano', '2 anos de prision', 'cerrada', 3),
(15, 'Fuga', 'Escapo de comisaria', '2021-02-17', 'Paysandu', '3 anos de prision', 'abierta', 4),
(16, 'Trafico ilegal', 'Movimiento ilegal de mercaderia', '2010-09-30', 'Salto', '8 anos de prision', 'cerrada', 4),
(17, 'Robo a comercio', 'Sustraccion de mercaderia', '2022-08-13', 'Rocha', '6 meses de prision', 'cerrada', 4),
(18, 'Venta de drogas', 'Distribucion de sustancias', '2018-05-16', 'Tacuarembo', '3 anos de prision', 'cerrada', 5),
(19, 'Fraude documental', 'Documentos falsificados', '2017-11-02', 'Florida', '2 anos de prision', 'cerrada', 5),
(20, 'Asalto violento', 'Robo con agresion fisica', '2012-01-29', 'Lavalleja', '10 anos de prision', 'cerrada', 5),
(21, 'Hackeo', 'Ingreso no autorizado a sistema', '2021-10-18', 'Montevideo', '1 ano de prision', 'abierta', 1),
(22, 'Estafa masiva', 'Fraude a multiples personas', '2016-03-12', 'San Jose', '4 anos de prision', 'cerrada', 1),
(23, 'Robo', 'Hurto de pertenencias', '2019-07-21', 'Canelones', '1 ano de prision', 'cerrada', 2),
(24, 'Vandalismo', 'Danio a propiedad publica', '2020-09-02', 'Montevideo', '6 meses de prision', 'cerrada', 3),
(25, 'Encubrimiento', 'Oculto informacion clave', '2015-01-19', 'Paysandu', '1 ano de prision', 'cerrada', 4);


INSERT INTO reclusion (id_imputado, id_prision, fecha_ingreso, fecha_salida, motivo, sentencia, estado, agente_registro, observaciones)
VALUES
(1, 1, '2015-08-01', '2023-08-01', 'condena', '8 anos por robo agravado', 'liberado', 1, 'Cumplio condena sin incidentes'),
(2, 2, '2020-03-01', NULL, 'condena', '5 anos por fraude financiero', 'activo', 2, 'Buena conducta'),
(3, 1, '2018-10-01', NULL, 'condena', '10 anos por trafico de armas', 'activo', 3, 'Alta peligrosidad, vigilancia permanente'),
(4, 3, '2021-11-10', '2022-11-10', 'prision preventiva', 'Causa cerrada con libertad condicional', 'liberado', 4, 'Coopero con la investigacion'),
(5, 2, '2019-05-01', '2021-05-01', 'condena', '3 anos por lesiones personales', 'liberado', 5, 'Participa en programa de reinsercion'),
(6, 2, '2017-03-01', NULL, 'condena', '3 anos', 'activo', 1, 'Buena conducta'),
(7, 1, '2019-10-01', NULL, 'condena', '5 anos', 'activo', 1, 'Aislamiento ocasional'),
(8, 1, '2008-05-12', NULL, 'condena', '15 anos', 'activo', 1, 'Vigilancia extrema'),
(9, 2, '2022-07-01', NULL, 'condena', '1 ano', 'activo', 2, 'Colabora con tareas'),
(10, 3, '2016-12-20', '2018-12-20', 'condena', '2 anos', 'liberado', 2, 'Sin incidentes'),
(11, 3, '2020-05-01', '2020-12-01', 'condena', '8 meses', 'liberado', 2, 'Conducta regular'),
(12, 1, '2015-11-10', '2019-11-10', 'condena', '4 anos', 'liberado', 3, 'Cumplio condena'),
(13, 1, '2014-08-05', NULL, 'condena', '12 anos', 'activo', 3, 'Requiere supervision'),
(14, 2, '2013-04-01', '2015-04-01', 'condena', '2 anos', 'liberado', 3, 'Conducta estable'),
(15, 3, '2021-03-01', NULL, 'condena', '3 anos', 'activo', 4, 'Intento fuga'),
(16, 1, '2010-10-15', '2018-10-15', 'condena', '8 anos', 'liberado', 4, 'Sin conflictos'),
(17, 3, '2022-09-01', NULL, 'condena', '6 meses', 'activo', 4, 'Buena conducta'),
(18, 2, '2018-06-01', '2021-06-01', 'condena', '3 anos', 'liberado', 5, 'Participa en talleres'),
(19, 2, '2017-12-01', '2019-12-01', 'condena', '2 anos', 'liberado', 5, 'Estuvo en aislamiento'),
(20, 1, '2012-02-01', NULL, 'condena', '10 anos', 'activo', 5, 'Peligrosidad alta'),
(21, 3, '2021-11-01', NULL, 'condena', '1 ano', 'activo', 1, 'Requiere seguimiento'),
(22, 2, '2016-04-10', '2020-04-10', 'condena', '4 anos', 'liberado', 1, 'Buen progreso'),
(23, 3, '2019-08-01', '2020-08-01', 'condena', '1 ano', 'liberado', 2, 'Cumplio sin inconvenientes'),
(24, 3, '2020-10-01', '2021-04-01', 'condena', '6 meses', 'liberado', 3, 'Sin incidentes'),
(25, 1, '2015-02-10', '2016-02-10', 'condena', '1 ano', 'liberado', 4, 'Afronto condena');
