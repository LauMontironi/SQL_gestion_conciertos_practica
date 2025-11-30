--9. Artistas con al menos 2 conciertos

SELECT 
  a.nombre_artistico,
  COUNT(*) AS numero_conciertos
FROM conciertos AS c
INNER JOIN artistas AS a 
  ON c.id_artista = a.id_artista
GROUP BY a.nombre_artistico
HAVING COUNT(*) >= 2;

-- 10 - Artistas que han recaudado más de 100€

SELECT
  a.nombre_artistico,
  COUNT(v.codigo_unico) AS entradas_vendidas,
  SUM(c.precio_base) AS total_recaudado
FROM artistas AS a
INNER JOIN conciertos AS c
  ON c.id_artista = a.id_artista
INNER JOIN ventas AS v
  ON v.id_concierto = c.id_concierto
GROUP BY
  a.nombre_artistico
HAVING
  SUM(c.precio_base) > 100;

-- 11. Clientes y número de conciertos a los que han asistido

select
cl.nombre_completo, 
count(distinct v.id_concierto) as conciertos_asistidos
from ventas as v 
inner join clientes as cl 
on v.id_cliente = cl.id_cliente
group by cl.id_cliente;

--12. Conciertos en 2026 con info completa..

SELECT 
  c.id_concierto,
  c.fecha_hora,
  a.nombre_artistico,
  s.nombre_comercial,
  COUNT(*) AS total_entradas_vendidas,
  SUM(c.precio_base) AS total_recaudado
FROM ventas AS v
INNER JOIN conciertos AS c
  ON v.id_concierto = c.id_concierto
INNER JOIN salas AS s 
  ON c.codigo_sala = s.codigo_sala
INNER JOIN artistas AS a 
  ON c.id_artista = a.id_artista
WHERE YEAR(c.fecha_hora) = 2026
GROUP BY 
  c.id_concierto,
  c.fecha_hora,
  a.nombre_artistico,
  s.nombre_comercial;