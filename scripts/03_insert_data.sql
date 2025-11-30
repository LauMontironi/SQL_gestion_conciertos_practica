INSERT INTO salas (nombre_comercial, direccion, capacidad_maxima, zona_vip) VALUES
  ('La Riviera', 'Paseo Bajo 12', 2500, TRUE),
  ('Sala Sol', 'Calle Jardines 22', 300, FALSE),
  ('Teatro Apolo', 'Avenida Libertad 101', 1800, TRUE),
  ('Auditorio Central', 'Plaza Mayor 45', 3200, TRUE),
  ('Club Nocturno Eclipse', 'Calle Luna 88', 500, FALSE),
  ('Palacio de la Música', 'Paseo Real 5', 4200, TRUE);
  
INSERT INTO artistas (nombre_artistico, genero_musical, honorarios, fecha_debut) VALUES
  ('The Rolling Stones', 'Rock', 50000.50, '1962-07-12'),
  ('Rosalia', 'Pop', 30000.00, '2017-02-10'),
  ('Coldplay', 'Pop Rock', 45000.00, '1998-06-15'),
  ('Dua Lipa', 'Pop', 28000.00, '2015-01-01'),
  ('Metallica', 'Metal', 60000.00, '1981-10-28'),
  ('Billie Eilish', 'Alternativo', 25000.00, '2015-11-18');
  
INSERT INTO clientes (nombre_completo, mail, fecha_nacimiento, dni) VALUES
  ('Laura Montironi', 'laura.monti@example.com', '1990-04-15', '40222333A'),
  ('Juan Pérez', 'juanperez@example.com', '1985-11-02', '35988777B'),
  ('Carla Sosa', 'carlasosa@example.com', '1992-07-30', '44556677C'),
  ('Diego Luna', 'diegoluna@example.com', '1988-08-21', '33445566D'),
  ('Ana Torres', 'ana.torres@example.com', '1995-03-10', '22334455E'),
  ('Martín Roldán', 'martinroldan@example.com', '1993-09-05', '11667788F');

  -- Rolling Stones en La Riviera (2025-06-01, 80.50)
INSERT INTO conciertos (precio_base, fecha_hora, id_artista, codigo_sala)
VALUES (
  80.50,
  '2025-06-01 21:00:00',
  (SELECT id_artista FROM artistas WHERE nombre_artistico = 'The Rolling Stones'),
  (SELECT codigo_sala FROM salas WHERE nombre_comercial = 'La Riviera')
);

-- Rosalía en Sala Sol (2025-07-15, 45.00)
INSERT INTO conciertos (precio_base, fecha_hora, id_artista, codigo_sala)
VALUES (
  45.00,
  '2025-07-15 20:00:00',
  (SELECT id_artista FROM artistas WHERE nombre_artistico = 'Rosalia'),
  (SELECT codigo_sala FROM salas WHERE nombre_comercial = 'Sala Sol')
);


-- 5. VENTA: Juan Pérez compra hoy entrada para concierto de Rosalía

INSERT INTO ventas (fecha, id_cliente, id_concierto)
VALUES (
  CURDATE(),
  (SELECT id_cliente FROM clientes WHERE nombre_completo = 'Juan Pérez'),
  (SELECT id_concierto 
     FROM conciertos 
     WHERE id_artista = (SELECT id_artista FROM artistas WHERE nombre_artistico = 'Rosalia')
     ORDER BY fecha_hora DESC
     LIMIT 1)
);

--concierto de coldplay en auditorio central Fecha y hora: 2026-03-20 20:30:00Precio base: 65.00
INSERT INTO conciertos (precio_base, fecha_hora, id_artista, codigo_sala)
VALUES 
(
  65.00,
  '2026-03-20 20:30:00',
  (SELECT id_artista FROM artistas WHERE nombre_artistico = 'Coldplay'),
  (SELECT codigo_sala FROM salas WHERE nombre_comercial = 'Auditorio Central')
);
-- concierto de dua lipa Sala: Club Nocturno Eclipse Fecha y hora: 2026-05-10 22:00:00Precio base: 55.00
INSERT INTO conciertos (precio_base, fecha_hora, id_artista, codigo_sala)
VALUES 
(
  55.00,
  '2026-05-10 22:00:00',
  (SELECT id_artista FROM artistas WHERE nombre_artistico = 'Dua Lipa'),
  (SELECT codigo_sala FROM salas WHERE nombre_comercial = 'Club Nocturno Eclipse')
);

--VENTA Ana Torres el de Coldplay del 2026-03-20 2026-03-01

INSERT INTO ventas (fecha, id_cliente, id_concierto)
VALUES (
  '2026-03-01',
  (SELECT id_cliente FROM clientes WHERE nombre_completo = 'Ana Torres'),
  (SELECT id_concierto 
     FROM conciertos 
     WHERE id_artista = (SELECT id_artista FROM artistas WHERE nombre_artistico = 'Coldplay')
       AND fecha_hora = '2026-03-20 20:30:00'
  )
);


--VENTA Diego Luna Concierto: el de Dua Lipa del 2026-05-10 Fecha de compra: 2026-04-25

INSERT INTO ventas (fecha, id_cliente, id_concierto)
VALUES (
   CURDATE(),
   (SELECT id_cliente FROM clientes WHERE nombre_completo = 'Diego Luna'),
   (SELECT id_concierto FROM conciertos WHERE id_artista = (SELECT id_artista FROM artistas WHERE nombre_artistico = 'Dua Lipa')
     ORDER BY fecha_hora DESC
     LIMIT 1)
);


ALTER table clientes add telefono VARCHAR(30);