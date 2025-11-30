-- 1. Artistas Rock O caché < 40000

SELECT nombre_artistico as artista, genero_musical as genero , honorarios from artistas
WHERE (genero_musical = 'Rock' or honorarios < 40000.00); 

-- 2. Salas con capacidad > 1000 Y zona VIP

SELECT nombre_comercial AS nombre_sala, capacidad_maxima AS aforo
FROM salas
WHERE capacidad_maxima > 1000 AND zona_vip = TRUE
ORDER BY capacidad_maxima ASC;

-- 3. Los 3 artistas más caros (nombre + caché)
SELECT  nombre_artistico as artista, genero_musical as genero , honorarios 
FROM artistas 
ORDER BY honorarios DESC 
LIMIT 3;

-- 4. Clientes con correo de Gmail
SELECT nombre_completo AS nombre, mail AS correo
FROM clientes
WHERE mail LIKE '%@gmail.com';

-- 5. Artistas cuyo nombre empieza por "R"
SELECT nombre_artistico AS artista
FROM artistas
WHERE nombre_artistico LIKE 'R%';

--6Contar cuántos artistas hay de cada género
SELECT 
  genero_musical,
  COUNT(*) AS total_artistas
FROM artistas
GROUP BY genero_musical;

--7 Precio medio de las entradas de todos los conciertos

SELECT AVG(precio_base) AS precio_medio
FROM conciertos;

--8Nombres de las salas en mayúsculas
SELECT UPPER(nombre_comercial) AS nombre_sala_mayus
FROM salas;

--9Nombre del cliente y solo el AÑO de nacimiento

SELECT 
  nombre_completo,
  YEAR(fecha_nacimiento) AS anio_nacimiento
FROM clientes;

--10Conciertos del año 2025 con precio > 50, ordenados de más barato a más caro

SELECT 
  id_concierto,
  fecha_hora,
  precio_base
FROM conciertos
WHERE precio_base > 50
  AND YEAR(fecha_hora) = 2025
ORDER BY precio_base ASC;

--11 Actualizar la capacidad de la Sala Sol
UPDATE salas SET capacidad_maxima = 350 
WHERE nombre_comercial = 'Sala Sol';

--12 Borrar la venta de "Juan Pérez"

SELECT *
FROM ventas
WHERE id_cliente = (SELECT id_cliente FROM clientes WHERE nombre_completo = 'Juan Pérez');

DELETE FROM ventas
WHERE codigo_unico = 2;

Delete from ventas where id_cliente =(select id_cliente from clientes where nombre_completo = 'Juan Pérez');