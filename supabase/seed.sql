-- =====================================================================
-- FASS – Datos iniciales (población de la base de datos)
-- Requisito: haber creado en Authentication > Users los usuarios
--   lfernandez@fass.pe  y  fsalas@fass.pe  (contraseña: fass2026)
-- Generado a partir de src/data/datosPrueba.ts
-- =====================================================================
do $$
declare
  v_e1 uuid := (select id from auth.users where email = 'lfernandez@fass.pe');
  v_e2 uuid := (select id from auth.users where email = 'fsalas@fass.pe');
begin
  if v_e1 is null or v_e2 is null then
    raise exception 'Primero cree los usuarios lfernandez@fass.pe y fsalas@fass.pe en Authentication > Users';
  end if;

  -- Empleados (enlazados a Supabase Auth)
  insert into empleado (id_empleado, codigo_empleado, nombre_empleado, cargo, usuario) values
    (v_e1, 'EMP-001', 'Luis Fernández', 'Jefe de Almacén', 'lfernandez'),
    (v_e2, 'EMP-002', 'Fernando Salas', 'Gerente', 'fsalas');

  -- Categorías
  insert into categoria (id_categoria, codigo_categoria, nombre_categoria) values
    (1, 'CAT-INS', 'Materia prima e insumos'),
    (2, 'CAT-PIN', 'Herramientas de pintura'),
    (3, 'CAT-ACA', 'Herramientas de acabado');

  -- Ubicaciones del almacén
  insert into ubicacion (id_ubicacion, codigo_ubicacion, zona, estante, nivel, capacidad_maxima) values
    (1, 'A-01-1', 'Zona A – Insumos', '01', '1', 400),
    (2, 'A-01-2', 'Zona A – Insumos', '01', '2', 400),
    (3, 'A-02-1', 'Zona A – Insumos', '02', '1', 600),
    (4, 'B-01-1', 'Zona B – Producto terminado', '01', '1', 250),
    (5, 'B-01-2', 'Zona B – Producto terminado', '01', '2', 250),
    (6, 'B-02-1', 'Zona B – Producto terminado', '02', '1', 300),
    (7, 'C-01-1', 'Zona C – Despacho', '01', '1', 150);

  -- Motivos de ajuste
  insert into motivo_ajuste (id_motivo, codigo_motivo, nombre_motivo, requiere_comentario) values
    (1, 'MOT-01', 'Merma', false),
    (2, 'MOT-02', 'Producto dañado', true),
    (3, 'MOT-03', 'Vencimiento', false),
    (4, 'MOT-04', 'Consumo interno', false),
    (5, 'MOT-05', 'Ajuste de inventario inicial', false);

  -- Productos (insumos y productos terminados)
  insert into producto (id_producto, id_categoria, codigo_producto, nombre_producto, descripcion_producto, tipo_item, unidad_medida, stock_actual, saldo_valorizado, stock_seguridad, punto_reorden, stock_maximo, activo) values
    (1, 1, 'IN-012', 'Cerdas sintéticas', 'Filamento sintético para brochas', 'Insumo', 'kg', 8, 308, 5, 10, 60, true),
    (2, 1, 'IN-031', 'Mango plástico 3"', 'Mango de polipropileno para brocha de 3 pulgadas', 'Insumo', 'und', 40, 34, 30, 50, 400, true),
    (3, 1, 'IN-045', 'Polipropileno en pellets', 'Resina PP para inyección de mangos', 'Insumo', 'kg', 220, 1401.5, 50, 80, 500, true),
    (4, 1, 'IN-060', 'Felpa acrílica para rodillo', 'Felpa de 10 mm para rodillos de 9"', 'Insumo', 'm', 95, 1216, 15, 30, 200, true),
    (5, 1, 'IN-072', 'Virola metálica 3"', 'Virola de hojalata para brocha de 3"', 'Insumo', 'und', 350, 128.5, 60, 100, 800, true),
    (6, 2, 'PT-101', 'Rodillo de pintura 9"', 'Rodillo con felpa acrílica y mango plástico', 'Producto terminado', 'und', 120, 948, 20, 40, 300, true),
    (7, 3, 'PT-150', 'Lijador manual', 'Taco lijador plástico con prensa', 'Producto terminado', 'und', 64, 345.6, 10, 20, 150, true),
    (8, 3, 'PT-180', 'Fraguador plástico', 'Llana de goma para fraguar cerámicos', 'Producto terminado', 'und', 48, 196.8, 15, 25, 200, true),
    (9, 2, 'PT-205', 'Brocha 3"', 'Brocha de cerdas sintéticas 3"', 'Producto terminado', 'und', 15, 54, 10, 20, 250, true),
    (10, 2, 'PT-210', 'Brocha 4"', 'Brocha de cerdas sintéticas 4"', 'Producto terminado', 'und', 76, 326.8, 10, 20, 200, true);

  -- Lotes (FIFO)
  insert into lote (id_lote, id_producto, codigo_lote, fecha_recepcion, cantidad_inicial, saldo_disponible, costo_unitario) values
    (1, 1, 'IN-012-L01', '2026-09-02T09:00:00', 40, 8, 38.5),
    (2, 2, 'IN-031-L01', '2026-08-20T09:00:00', 300, 40, 0.85),
    (3, 3, 'IN-045-L01', '2026-09-10T09:00:00', 200, 70, 6.2),
    (4, 3, 'IN-045-L02', '2026-10-08T09:00:00', 150, 150, 6.45),
    (5, 4, 'IN-060-L01', '2026-09-25T09:00:00', 120, 95, 12.8),
    (6, 5, 'IN-072-L01', '2026-09-15T09:00:00', 500, 150, 0.35),
    (7, 5, 'IN-072-L02', '2026-10-12T09:00:00', 200, 200, 0.38),
    (8, 6, 'PT-101-L01', '2026-10-01T09:00:00', 180, 120, 7.9),
    (9, 7, 'PT-150-L01', '2026-09-28T09:00:00', 100, 64, 5.4),
    (10, 8, 'PT-180-L01', '2026-10-05T09:00:00', 90, 48, 4.1),
    (11, 9, 'PT-205-L01', '2026-09-18T09:00:00', 150, 15, 3.6),
    (12, 10, 'PT-210-L01', '2026-10-03T09:00:00', 120, 76, 4.3);

  -- Ubicación de cada lote
  insert into lote_ubicacion (id_lote, id_ubicacion, cantidad) values
    (1, 1, 8),
    (2, 2, 40),
    (3, 3, 70),
    (4, 3, 150),
    (5, 1, 95),
    (6, 2, 150),
    (7, 2, 200),
    (8, 4, 120),
    (9, 5, 64),
    (10, 6, 48),
    (11, 4, 15),
    (12, 5, 76);

  -- Movimientos históricos (entradas y salidas)
  insert into movimiento (id_movimiento, id_producto, id_empleado, id_ubicacion_origen, id_ubicacion_destino, tipo_movimiento, fecha_movimiento, cantidad_movimiento, costo_total, motivo_movimiento, documento_ingreso, mercancia_conforme, receptor) values
    (1, 1, v_e1, null, 1, 'Entrada', '2026-09-02T09:00:00', 40, 1540, 'Recepción de mercancía', 'GR-001-4101', true, null),
    (2, 1, v_e1, 1, null, 'Salida', '2026-09-08T15:00:00', 32, 1232, 'Despacho a producción', null, null, 'Área de producción'),
    (3, 2, v_e1, null, 2, 'Entrada', '2026-08-20T09:00:00', 300, 255, 'Recepción de mercancía', 'GR-001-4103', true, null),
    (4, 2, v_e1, 2, null, 'Salida', '2026-08-26T15:00:00', 260, 221, 'Despacho a producción', null, null, 'Área de producción'),
    (5, 3, v_e1, null, 3, 'Entrada', '2026-09-10T09:00:00', 200, 1240, 'Recepción de mercancía', 'GR-001-4105', true, null),
    (6, 3, v_e1, 3, null, 'Salida', '2026-09-16T15:00:00', 130, 806, 'Despacho a producción', null, null, 'Área de producción'),
    (7, 3, v_e1, null, 3, 'Entrada', '2026-10-08T09:00:00', 150, 967.5, 'Recepción de mercancía', 'GR-001-4107', true, null),
    (8, 4, v_e1, null, 1, 'Entrada', '2026-09-25T09:00:00', 120, 1536, 'Recepción de mercancía', 'GR-001-4108', true, null),
    (9, 4, v_e1, 1, null, 'Salida', '2026-10-01T15:00:00', 25, 320, 'Despacho a producción', null, null, 'Área de producción'),
    (10, 5, v_e1, null, 2, 'Entrada', '2026-09-15T09:00:00', 500, 175, 'Recepción de mercancía', 'GR-001-4110', true, null),
    (11, 5, v_e1, 2, null, 'Salida', '2026-09-21T15:00:00', 350, 122.5, 'Despacho a producción', null, null, 'Área de producción'),
    (12, 5, v_e1, null, 2, 'Entrada', '2026-10-12T09:00:00', 200, 76, 'Recepción de mercancía', 'GR-001-4112', true, null),
    (13, 6, v_e1, null, 4, 'Entrada', '2026-10-01T09:00:00', 180, 1422, 'Recepción de mercancía', 'GR-001-4113', true, null),
    (14, 6, v_e1, 4, null, 'Salida', '2026-10-07T15:00:00', 60, 474, 'Despacho a cliente', null, null, 'Área de ventas'),
    (15, 7, v_e1, null, 5, 'Entrada', '2026-09-28T09:00:00', 100, 540, 'Recepción de mercancía', 'GR-001-4115', true, null),
    (16, 7, v_e1, 5, null, 'Salida', '2026-10-04T15:00:00', 36, 194.4, 'Despacho a cliente', null, null, 'Área de ventas'),
    (17, 8, v_e1, null, 6, 'Entrada', '2026-10-05T09:00:00', 90, 369, 'Recepción de mercancía', 'GR-001-4117', true, null),
    (18, 8, v_e1, 6, null, 'Salida', '2026-10-11T15:00:00', 42, 172.2, 'Despacho a cliente', null, null, 'Área de ventas'),
    (19, 9, v_e1, null, 4, 'Entrada', '2026-09-18T09:00:00', 150, 540, 'Recepción de mercancía', 'GR-001-4119', true, null),
    (20, 9, v_e1, 4, null, 'Salida', '2026-09-24T15:00:00', 135, 486, 'Despacho a cliente', null, null, 'Área de ventas'),
    (21, 10, v_e1, null, 5, 'Entrada', '2026-10-03T09:00:00', 120, 516, 'Recepción de mercancía', 'GR-001-4121', true, null),
    (22, 10, v_e1, 5, null, 'Salida', '2026-10-09T15:00:00', 44, 189.2, 'Despacho a cliente', null, null, 'Área de ventas');

  -- Detalle de lotes por movimiento
  insert into movimiento_lote (id_movimiento, id_lote, cantidad, costo_unitario) values
    (1, 1, 40, 38.5),
    (2, 1, 32, 38.5),
    (3, 2, 300, 0.85),
    (4, 2, 260, 0.85),
    (5, 3, 200, 6.2),
    (6, 3, 130, 6.2),
    (7, 4, 150, 6.45),
    (8, 5, 120, 12.8),
    (9, 5, 25, 12.8),
    (10, 6, 500, 0.35),
    (11, 6, 350, 0.35),
    (12, 7, 200, 0.38),
    (13, 8, 180, 7.9),
    (14, 8, 60, 7.9),
    (15, 9, 100, 5.4),
    (16, 9, 36, 5.4),
    (17, 10, 90, 4.1),
    (18, 10, 42, 4.1),
    (19, 11, 150, 3.6),
    (20, 11, 135, 3.6),
    (21, 12, 120, 4.3),
    (22, 12, 44, 4.3);

  -- KARDEX
  insert into kardex (id_kardex, id_movimiento, id_producto, fecha_kardex, metodo_valorizacion, saldo_cantidad, saldo_valorizado) values
    (1, 1, 1, '2026-09-02T09:00:00', 'FIFO', 40, 1540),
    (2, 2, 1, '2026-09-08T15:00:00', 'FIFO', 8, 308),
    (3, 3, 2, '2026-08-20T09:00:00', 'FIFO', 300, 255),
    (4, 4, 2, '2026-08-26T15:00:00', 'FIFO', 40, 34),
    (5, 5, 3, '2026-09-10T09:00:00', 'FIFO', 200, 1240),
    (6, 6, 3, '2026-09-16T15:00:00', 'FIFO', 70, 434),
    (7, 7, 3, '2026-10-08T09:00:00', 'FIFO', 220, 1401.5),
    (8, 8, 4, '2026-09-25T09:00:00', 'FIFO', 120, 1536),
    (9, 9, 4, '2026-10-01T15:00:00', 'FIFO', 95, 1216),
    (10, 10, 5, '2026-09-15T09:00:00', 'FIFO', 500, 175),
    (11, 11, 5, '2026-09-21T15:00:00', 'FIFO', 150, 52.5),
    (12, 12, 5, '2026-10-12T09:00:00', 'FIFO', 350, 128.5),
    (13, 13, 6, '2026-10-01T09:00:00', 'FIFO', 180, 1422),
    (14, 14, 6, '2026-10-07T15:00:00', 'FIFO', 120, 948),
    (15, 15, 7, '2026-09-28T09:00:00', 'FIFO', 100, 540),
    (16, 16, 7, '2026-10-04T15:00:00', 'FIFO', 64, 345.6),
    (17, 17, 8, '2026-10-05T09:00:00', 'FIFO', 90, 369),
    (18, 18, 8, '2026-10-11T15:00:00', 'FIFO', 48, 196.8),
    (19, 19, 9, '2026-09-18T09:00:00', 'FIFO', 150, 540),
    (20, 20, 9, '2026-09-24T15:00:00', 'FIFO', 15, 54),
    (21, 21, 10, '2026-10-03T09:00:00', 'FIFO', 120, 516),
    (22, 22, 10, '2026-10-09T15:00:00', 'FIFO', 76, 326.8);

  -- Solicitudes de compra
  insert into solicitud_compra (id_solicitud, id_producto, id_empleado, codigo_solicitud, fecha_emision, cantidad_sugerida, cantidad_solicitada, estado_solicitud) values
    (1, 2, v_e1, 'SC-2026-0041', '2026-10-27T10:15:00', 360, 360, 'Pendiente');

  -- Ajustes de inventario
  insert into ajuste_inventario (id_ajuste, id_producto, id_motivo, id_ubicacion, id_empleado_registra, id_empleado_aprueba, id_movimiento, stock_teorico, stock_fisico, diferencia, valor_ajuste, comentario, estado_ajuste, fecha_registro, fecha_aprobacion) values
    (1, 6, 2, 4, v_e1, null, null, 120, 108, -12, -94.8, 'Rodillos con felpa desprendida por humedad en el estante B-01', 'Pendiente', '2026-10-28T16:40:00', null),
    (2, 9, 1, 4, v_e1, v_e2, null, 16, 15, -1, -3.6, '', 'Aprobado', '2026-10-20T11:05:00', '2026-10-20T11:05:00');

  -- Ajusta los correlativos para que los nuevos registros continúen la numeración
  perform setval(pg_get_serial_sequence('categoria', 'id_categoria'), (select max(id_categoria) from categoria));
  perform setval(pg_get_serial_sequence('producto', 'id_producto'), (select max(id_producto) from producto));
  perform setval(pg_get_serial_sequence('ubicacion', 'id_ubicacion'), (select max(id_ubicacion) from ubicacion));
  perform setval(pg_get_serial_sequence('motivo_ajuste', 'id_motivo'), (select max(id_motivo) from motivo_ajuste));
  perform setval(pg_get_serial_sequence('lote', 'id_lote'), (select max(id_lote) from lote));
  perform setval(pg_get_serial_sequence('movimiento', 'id_movimiento'), (select max(id_movimiento) from movimiento));
  perform setval(pg_get_serial_sequence('kardex', 'id_kardex'), (select max(id_kardex) from kardex));
  perform setval(pg_get_serial_sequence('ajuste_inventario', 'id_ajuste'), (select max(id_ajuste) from ajuste_inventario));
  perform setval(pg_get_serial_sequence('solicitud_compra', 'id_solicitud'), (select max(id_solicitud) from solicitud_compra));
end $$;
