--6. Número de conciertos por artista

SELECT 
  a.nombre_artistico,
  COUNT(*) AS total_conciertos
FROM conciertos AS c
INNER JOIN artistas AS a
  ON c.id_artista = a.id_artista
GROUP BY a.nombre_artistico;

--7. Recaudación total por concierto

select 
c.id_concierto,
a.nombre_artistico,
c.fecha_hora,
count(*) as entradas_vendidas, 
sum(c.precio_base)  as total_recausado
from conciertos as c 
inner join artistas as a 
on c.id_artista = a.id_artista
inner join ventas as v 
on c.id_concierto=v.id_concierto
group by 
c.id_concierto,
a.nombre_artistico,
c.fecha_hora;

--8 Recaudación total por artista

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
  a.nombre_artistico;