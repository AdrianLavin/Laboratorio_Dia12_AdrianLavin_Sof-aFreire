-- 1. Listar todas las canciones con el nombre de su álbum y artista.
SELECT c.titulo AS cancion , al.titulo AS album, ar.nombre AS artista
FROM canciones c
JOIN albumes al ON c.album_id = al.album_id
JOIN artistas ar ON al.artista_id = ar.artista_id; 

-- 2. Mostrar usuarios y el plan al que están suscritos 
SELECT pl.nombre_plan, u.nombre
FROM usuarios u
JOIN suscripciones s ON u.usuario_id = s.usuario_id
JOIN planes pl ON pl.plan_id = s.plan_id;

-- 3. Ver playlists de cada usuario junto con cuántas canciones contiene.
SELECT u.nombre, p.nombre, COUNT(pc.cancion_id) AS total_canciones
FROM usuarios u 
JOIN playlists p ON u.usuario_id = p.usuario_id 
JOIN playlist_canciones pc ON pc.playlist_id = p.playlist_id
GROUP BY p.nombre, u.nombre;

-- 4. Listar historial de reproducción con nombre de usuario y canción.
SELECT c.titulo, u.nombre
FROM usuarios u
JOIN historial_reproduccion hr ON hr.usuario_id = u.usuario_id
JOIN canciones c ON hr.cancion_id = c.cancion_id;

-- 5. Mostrar canciones y si tienen “likes”, junto con el usuario que dio like
SELECT c.titulo, u.nombre 
FROM canciones c 
JOIN likes l ON l.cancion_id = c.cancion_id 
JOIN usuarios u ON l.usuario_id = u.usuario_id
WHERE like_id > 0;

-- 6. Usuarios que tienen más de 1 playlist
SELECT u.nombre, COUNT(p.playlist_id) AS playlist_count
FROM usuarios u 
JOIN playlists p ON u.usuario_id = p.usuario_id
GROUP BY u.nombre
HAVING COUNT(p.playlist_id) > 1;
-- no hay porque ningun usuario tiene mas de una playlist 

-- 7. Canciones con más reproducciones que el promedio global.
SELECT titulo, reproducciones
FROM canciones
WHERE reproducciones > (
    SELECT AVG(reproducciones) FROM canciones
);

-- 8. Artistas con al menos un álbum que tenga más de 3 canciones.
SELECT ar.nombre
FROM artistas ar 
JOIN albumes al ON ar.artista_id = al.artista_id
JOIN canciones c ON c.album_id = al.album_id
GROUP BY ar.artista_id, al.album_id 
HAVING COUNT(c.cancion_id) > 3
ORDER BY ar.nombre;
-- ningun album tiene mas de 3 canciones 

-- 9. Usuarios que dieron like a la canción más popular.
SELECT u.nombre AS usuario, c.titulo AS cancion
FROM likes l
JOIN usuarios u ON l.usuario_id = u.usuario_id
JOIN canciones c ON l.cancion_id = c.cancion_id
WHERE c.reproducciones = (
    SELECT MAX(reproducciones) FROM canciones
)
ORDER BY u.nombre;


-- 10. Canciones reproducidas por más de 2 usuarios distintos
SELECT c.titulo 
FROM canciones c 
JOIN historial_reproduccion hr ON hr.cancion_id = c.cancion_id
JOIN usuarios u ON u.usuario_id = hr.usuario_id 
GROUP BY c.cancion_id, c.titulo
HAVING COUNT(DISTINCT u.usuario_id) > 2;
-- ninguna cancion ha sido reproducida por mas de dos usuarios 

-- 11. Top 5 canciones más reproducidas.
SELECT titulo 
FROM canciones 
ORDER BY reproducciones DESC
LIMIT 5;  

-- 12. Cantidad total de likes por artista.
SELECT ar.nombre AS artista, COUNT(l.like_id) AS total_likes
FROM artistas ar
JOIN albumes al ON ar.artista_id = al.artista_id
JOIN canciones c ON al.album_id = c.album_id
LEFT JOIN likes l ON c.cancion_id = l.cancion_id
GROUP BY ar.artista_id, ar.nombre
ORDER BY total_likes DESC;

-- 13. Promedio de duración de canciones por género.
SELECT al.genero, 
       SEC_TO_TIME(AVG(TIME_TO_SEC(c.duracion))) AS promedio_duracion
FROM canciones c
JOIN albumes al ON c.album_id = al.album_id
GROUP BY al.genero
ORDER BY al.genero;

-- 14. Número de usuarios suscritos a cada plan
SELECT p.nombre_plan, COUNT(DISTINCT s.usuario_id) AS numero_usuarios
FROM planes p
LEFT JOIN suscripciones s ON p.plan_id = s.plan_id
GROUP BY p.nombre_plan
ORDER BY numero_usuarios DESC;

-- 15. El usuario con más reproducciones en el historial.
SELECT u.nombre, COUNT(hr.historial_id) AS total_reproducciones
FROM usuarios u
JOIN historial_reproduccion hr ON u.usuario_id = hr.usuario_id
GROUP BY u.usuario_id, u.nombre
ORDER BY total_reproducciones DESC
LIMIT 1;

-- 16. Las 10 canciones más reproducidas.
SELECT titulo 
FROM canciones 
ORDER BY reproducciones DESC 
LIMIT 10; 

-- 17. Usuarios que tienen plan activo.
SELECT u.*
FROM usuarios u
JOIN suscripciones s ON u.usuario_id = s.usuario_id
WHERE s.estado = 'activa';

-- 19. Listar las canciones reproducidas el último mes.
SELECT DISTINCT c.cancion_id, c.titulo
FROM canciones c
JOIN historial_reproduccion hr ON c.cancion_id = hr.cancion_id
WHERE hr.fecha_reproduccion BETWEEN 2025-09-25 AND 2025-08-25;
-- no hay ninguna reproduccion en el ultimo mes (son todas 2023) 

-- 20. Usuarios que escucharon un mismo artista más de 2 veces.
SELECT u.usuario_id, u.nombre, ar.artista_id, ar.nombre AS nombre_artista, COUNT(*) AS reproducciones
FROM historial_reproduccion hr
JOIN usuarios u ON hr.usuario_id = u.usuario_id
JOIN canciones c ON hr.cancion_id = c.cancion_id
JOIN albumes al ON c.album_id = al.album_id
JOIN artistas ar ON al.artista_id = ar.artista_id
GROUP BY u.usuario_id, ar.artista_id
HAVING COUNT(*) > 2
ORDER BY reproducciones DESC;
-- no hay nadie que haya escuchado mas de dos canciones del mismo artista 

-- 21. Canciones con duración mayor al promedio.
SELECT titulo, duracion
FROM canciones
WHERE duracion > (
    SELECT SEC_TO_TIME(AVG(TIME_TO_SEC(duracion)))
    FROM canciones
);

-- 22. Álbum con más reproducciones totales.
SELECT al.titulo AS nombre_album, SUM(c.reproducciones) AS total_reproducciones
FROM albumes al
JOIN canciones c ON al.album_id = c.album_id
GROUP BY al.album_id
ORDER BY total_reproducciones DESC
LIMIT 1;

-- 23. Género musical más popular según reproducciones.
SELECT al.genero, SUM(c.reproducciones) AS total_reproducciones
FROM canciones c
JOIN albumes al ON c.album_id = al.album_id
GROUP BY al.genero
ORDER BY total_reproducciones DESC
LIMIT 1;

-- 24. Usuario con más likes dados
SELECT u.nombre, COUNT(l.like_id) AS total_likes_dados
FROM usuarios u
JOIN likes l ON u.usuario_id = l.usuario_id
GROUP BY u.nombre
ORDER BY total_likes_dados DESC
LIMIT 1;

-- 25. Canciones que nunca han sido reproducidas.
SELECT titulo 
FROM canciones 
WHERE reproducciones = 0;
-- todas las canciones tienen reproducciones 

-- 26. Playlists con canciones de más de 2 géneros diferentes.
SELECT p.playlist_id, p.nombre, al.genero
FROM playlists p
JOIN playlist_canciones pc ON p.playlist_id = pc.playlist_id
JOIN canciones c ON pc.cancion_id = c.cancion_id
JOIN albumes al ON c.album_id = al.album_id
WHERE al.genero LIKE '%/%';

-- 27. Usuarios que escucharon canciones de al menos 3 artistas distintos.
SELECT u.usuario_id, u.nombre, COUNT(DISTINCT ar.artista_id) AS artistas_distintos
FROM usuarios u
JOIN historial_reproduccion hr ON u.usuario_id = hr.usuario_id
JOIN canciones c ON hr.cancion_id = c.cancion_id
JOIN albumes al ON c.album_id = al.album_id
JOIN artistas ar ON al.artista_id = ar.artista_id
GROUP BY u.usuario_id, u.nombre
HAVING COUNT(DISTINCT ar.artista_id) >= 3;
-- no hay ningun usuario que escuche a mas de solo un artista 

-- 28. Ranking de artistas por número de oyentes únicos
SELECT ar.nombre AS artista, COUNT(DISTINCT hr.usuario_id) AS oyentes_unicos
FROM artistas ar
JOIN albumes al ON ar.artista_id = al.artista_id
JOIN canciones c ON al.album_id = c.album_id
JOIN historial_reproduccion hr ON c.cancion_id = hr.cancion_id
GROUP BY ar.artista_id, ar.nombre
ORDER BY oyentes_unicos DESC;

-- 29. Plan con mayor ingreso generado (precio * suscriptores).
SELECT p.nombre_plan, p.precio, COUNT(s.suscripcion_id) AS suscriptores_activos, (p.precio * COUNT(s.suscripcion_id)) AS ingreso_total
FROM planes p
JOIN suscripciones s ON p.plan_id = s.plan_id
WHERE s.estado = 'activa'
GROUP BY p.plan_id, p.nombre_plan, p.precio
ORDER BY ingreso_total DESC
LIMIT 1;

-- 30. Canciones agregadas a playlists en los últimos 7 días.
-- En el dataset no pone que dia se agrego cada cancion al playlist. 

-- 31. Listar los 5 artistas con mayor cantidad de canciones en la plataforma.
SELECT 
    ar.nombre AS artista,
    COUNT(c.cancion_id) AS total_canciones
FROM artistas ar
JOIN albumes a ON ar.artista_id = a.artista_id
JOIN canciones c ON a.album_id = c.album_id
GROUP BY ar.artista_id
ORDER BY total_canciones DESC
LIMIT 5;

-- 32. Mostrar los álbumes lanzados después del año 2020 junto con su artista.
SELECT 
    a.titulo AS album,
    a.fecha_lanzamiento,
    ar.nombre AS artista
FROM albumes a
JOIN artistas ar ON a.artista_id = ar.artista_id
WHERE a.fecha_lanzamiento > '2020-12-31'
ORDER BY a.fecha_lanzamiento ASC;

-- 33. Obtener los usuarios que nunca han creado una playlist.
SELECT u.nombre AS usuario
FROM usuarios u
LEFT JOIN playlists p ON u.usuario_id = p.usuario_id
WHERE p.playlist_id IS NULL
ORDER BY u.nombre;

-- 34. Mostrar las canciones que aparecen en más de 2 playlists distintas.
SELECT 
    c.titulo AS cancion,
    COUNT(DISTINCT pc.playlist_id) AS total_playlists
FROM canciones c
JOIN playlist_canciones pc ON c.cancion_id = pc.cancion_id
GROUP BY c.cancion_id, c.titulo
HAVING COUNT(DISTINCT pc.playlist_id) > 2
ORDER BY total_playlists DESC, c.titulo;

-- 35. Listar los artistas que tienen canciones con más de 1,000 reproducciones.
SELECT DISTINCT ar.nombre AS artista
FROM artistas ar
JOIN albumes a ON ar.artista_id = a.artista_id
JOIN canciones c ON a.album_id = c.album_id
WHERE c.reproducciones > 1000
ORDER BY ar.nombre;

-- 36. Mostrar el top 3 de usuarios con más canciones reproducidas en total.
SELECT 
    u.nombre AS usuario,
    COUNT(h.cancion_id) AS total_reproducciones
FROM usuarios u
JOIN historial_reproduccion h ON u.usuario_id = h.usuario_id
GROUP BY u.usuario_id, u.nombre
ORDER BY total_reproducciones DESC
LIMIT 3;

-- 37. Listar las playlists que contienen al menos una canción de cada género musical (ajustado agéneros existentes en los 15 registros).
SELECT 
    p.playlist_id, 
    p.nombre AS playlist
FROM playlists p
JOIN playlist_canciones pc ON p.playlist_id = pc.playlist_id
JOIN canciones c ON pc.cancion_id = c.cancion_id
JOIN albumes a ON c.album_id = a.album_id
JOIN artistas ar ON a.artista_id = ar.artista_id
GROUP BY p.playlist_id, p.nombre
HAVING COUNT(DISTINCT ar.genero) = (
    SELECT COUNT(DISTINCT genero) FROM artistas
)
ORDER BY p.nombre;
-- 38. Mostrar los usuarios que tienen una suscripción vencida.
SELECT u.nombre AS usuario, s.fecha_fin, s.estado
FROM usuarios u
JOIN suscripciones s ON u.usuario_id = s.usuario_id
WHERE s.fecha_fin < CURDATE()
  AND s.estado = 'inactiva'
ORDER BY s.fecha_fin ASC;

-- 39. Listar canciones que recibieron likes de más de 3 usuarios diferentes.
SELECT c.titulo AS cancion, COUNT(DISTINCT l.usuario_id) AS total_likes
FROM canciones c
JOIN likes l ON c.cancion_id = l.cancion_id
GROUP BY c.cancion_id, c.titulo
HAVING COUNT(DISTINCT l.usuario_id) > 3
ORDER BY total_likes DESC;
-- 40. Mostrar los álbumes con la duración promedio de sus canciones.
SELECT 
    a.titulo AS album,
    ar.nombre AS artista,
    AVG(c.duracion)/60 AS duracion_promedio_minutos
FROM albumes a
JOIN artistas ar ON a.artista_id = ar.artista_id
JOIN canciones c ON a.album_id = c.album_id
GROUP BY a.album_id, a.titulo, ar.nombre
ORDER BY duracion_promedio_minutos DESC;

-- 41. Obtener los artistas que no tienen ningún álbum registrado.
SELECT ar.nombre AS artista
FROM artistas ar
LEFT JOIN albumes a ON ar.artista_id = a.artista_id
WHERE a.album_id IS NULL
ORDER BY ar.nombre;

-- 42. Listar los usuarios que nunca han dado like a una canción.
SELECT u.nombre AS usuario
FROM usuarios u
LEFT JOIN likes l ON u.usuario_id = l.usuario_id
WHERE l.usuario_id IS NULL
ORDER BY u.nombre;

-- 43. Mostrar las canciones más reproducidas por cada usuario (una por usuario).
SELECT u.nombre AS usuario, c.titulo AS cancion, c.reproducciones
FROM usuarios u
JOIN historial_reproduccion h ON u.usuario_id = h.usuario_id
JOIN canciones c ON h.cancion_id = c.cancion_id
JOIN (
    SELECT h2.usuario_id, MAX(c2.reproducciones) AS max_repro
    FROM historial_reproduccion h2
    JOIN canciones c2 ON h2.cancion_id = c2.cancion_id
    GROUP BY h2.usuario_id
) AS m ON h.usuario_id = m.usuario_id AND c.reproducciones = m.max_repro
ORDER BY u.nombre;

-- 44. Listar el top 5 de canciones más agregadas a playlists.
SELECT DISTINCT c.titulo AS cancion, u.nombre AS usuario
FROM historial_reproduccion h
JOIN usuarios u ON h.usuario_id = u.usuario_id
JOIN canciones c ON h.cancion_id = c.cancion_id
WHERE u.pais = 'México'
ORDER BY u.nombre, c.titulo;

-- 45. Mostrar el plan con menor número de usuarios suscritos.
SELECT p.nombre_plan AS plan, COUNT(s.usuario_id) AS total_usuarios
FROM planes p
LEFT JOIN suscripciones s ON p.plan_id = s.plan_id
GROUP BY p.plan_id, p.nombre_plan
ORDER BY total_usuarios ASC
LIMIT 1;

-- 46. Listar las canciones reproducidas por usuarios de un país específico (ejemplo: México).
SELECT DISTINCT c.titulo AS cancion, u.nombre AS usuario
FROM historial_reproduccion h
JOIN usuarios u ON h.usuario_id = u.usuario_id
JOIN canciones c ON h.cancion_id = c.cancion_id
WHERE u.pais = 'México'
ORDER BY u.nombre, c.titulo;

-- 47. Mostrar los artistas cuyo género principal coincide con el género más popular en reproducciones
SELECT DISTINCT ar.nombre AS artista
FROM artistas ar
JOIN albumes a ON ar.artista_id = a.artista_id
JOIN canciones c ON a.album_id = c.album_id
WHERE ar.genero = (
    SELECT ar2.genero
    FROM artistas ar2
    JOIN albumes a2 ON ar2.artista_id = a2.artista_id
    JOIN canciones c2 ON a2.album_id = c2.album_id
    GROUP BY ar2.genero
    ORDER BY SUM(c2.reproducciones) DESC
    LIMIT 1
)
ORDER BY ar.nombre;

-- 48. Listar los usuarios que tienen al menos una playlist con más de 5 canciones.
SELECT u.nombre AS usuario
FROM usuarios u
JOIN playlists p ON u.usuario_id = p.usuario_id
JOIN playlist_canciones pc ON p.playlist_id = pc.playlist_id
GROUP BY u.usuario_id, p.playlist_id
HAVING COUNT(pc.cancion_id) > 5
ORDER BY u.nombre;

-- 49. Mostrar los usuarios que comparten canciones en común en sus playlists.
SELECT DISTINCT u1.nombre AS usuario1, u2.nombre AS usuario2, c.titulo AS cancion
FROM playlist_canciones pc1
JOIN playlists p1 ON pc1.playlist_id = p1.playlist_id
JOIN usuarios u1 ON p1.usuario_id = u1.usuario_id
JOIN playlist_canciones pc2 ON pc1.cancion_id = pc2.cancion_id
JOIN playlists p2 ON pc2.playlist_id = p2.playlist_id
JOIN usuarios u2 ON p2.usuario_id = u2.usuario_id
JOIN canciones c ON pc1.cancion_id = c.cancion_id
WHERE u1.usuario_id < u2.usuario_id
ORDER BY u1.nombre, u2.nombre, c.titulo;

-- 50. Listar los artistas que tienen canciones en playlists de más de 5 usuarios diferentes.
SELECT ar.nombre AS artista, COUNT(DISTINCT p.usuario_id) AS total_usuarios
FROM artistas ar
JOIN albumes a ON ar.artista_id = a.artista_id
JOIN canciones c ON a.album_id = c.album_id
JOIN playlist_canciones pc ON c.cancion_id = pc.cancion_id
JOIN playlists p ON pc.playlist_id = p.playlist_id
GROUP BY ar.artista_id, ar.nombre
HAVING COUNT(DISTINCT p.usuario_id) > 5
ORDER BY total_usuarios DESC;
