--1️⃣ Conciertos + Artistas
SELECT 
  c.id_concierto,
  c.fecha_hora,
  c.precio_base,
  artistas.nombre_artistico 
FROM conciertos AS c 
INNER JOIN artistas 
  ON c.id_artista = artistas.id_artista;

--2️⃣ Conciertos + Salas

SELECT 
  c.id_concierto,
  c.fecha_hora,
  c.precio_base,
  s.nombre_comercial,
  s.zona_vip 
FROM conciertos AS c
INNER JOIN salas AS s 
  ON c.codigo_sala = s.codigo_sala;

--3️⃣ Ventas + Clientes
SELECT 
  ventas.codigo_unico,
  ventas.fecha,
  clientes.nombre_completo
FROM ventas 
INNER JOIN clientes 
  ON ventas.id_cliente = clientes.id_cliente;

--4. Ventas completas: cliente + concierto + artista
SELECT
  cl.nombre_completo,
  v.fecha,
  a.nombre_artistico,
  c.fecha_hora,
  c.precio_base
FROM ventas AS v
INNER JOIN clientes AS cl
  ON v.id_cliente = cl.id_cliente
INNER JOIN conciertos AS c
  ON v.id_concierto = c.id_concierto
INNER JOIN artistas AS a
  ON c.id_artista = a.id_artista;


--5. Ventas con sala incluida

SELECT
  cl.nombre_completo,
  a.nombre_artistico,
  s.nombre_comercial,
  c.fecha_hora,
  c.precio_base,
  v.fecha
FROM ventas AS v
INNER JOIN clientes AS cl
  ON v.id_cliente = cl.id_cliente
INNER JOIN conciertos AS c
  ON v.id_concierto = c.id_concierto
INNER JOIN artistas AS a
  ON c.id_artista = a.id_artista
INNER JOIN salas AS s
  ON c.codigo_sala = s.codigo_sala;