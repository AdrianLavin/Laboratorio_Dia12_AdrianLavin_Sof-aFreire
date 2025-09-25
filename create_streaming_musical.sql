DROP DATABASE IF EXISTS streaming_musical;
CREATE DATABASE streaming_musical;
USE streaming_musical;
-- 1) Usuarios
CREATE TABLE usuarios (
    usuario_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    pais VARCHAR(50),
    fecha_registro DATE
);
INSERT INTO usuarios (nombre, email, pais, fecha_registro) VALUES
('Carlos Pérez', 'carlos@example.com', 'España', '2023-01-10'),
('María Gómez', 'maria@example.com', 'México', '2023-01-15'),
('José Martínez', 'jose@example.com', 'Argentina', '2023-02-01'),
('Laura Sánchez', 'laura@example.com', 'Chile', '2023-02-10'),
('Miguel Torres', 'miguel@example.com', 'Colombia', '2023-03-01'),
('Ana Ramírez', 'ana@example.com', 'España', '2023-03-15'),
('David Herrera', 'david@example.com', 'Perú', '2023-04-01'),
('Lucía Fernández', 'lucia@example.com', 'México', '2023-04-20'),
('Pedro Díaz', 'pedro@example.com', 'España', '2023-05-01'),
('Elena Vázquez', 'elena@example.com', 'Argentina', '2023-05-15'),
('Raúl Gutiérrez', 'raul@example.com', 'Chile', '2023-06-01'),
('Carolina Castro', 'carolina@example.com', 'España', '2023-06-15'),
('Javier López', 'javier@example.com', 'Colombia', '2023-07-01'),
('Patricia Morales', 'patricia@example.com', 'México', '2023-07-20'),
('Andrés Navarro', 'andres@example.com', 'España', '2023-08-01');

-- 2) Planes
CREATE TABLE planes (
    plan_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_plan VARCHAR(50) NOT NULL,
    precio DECIMAL(6,2) NOT NULL,
    descripcion TEXT
);

-- 3) Suscripciones
CREATE TABLE suscripciones (
    suscripcion_id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    plan_id INT,
    fecha_inicio DATE,
    fecha_fin DATE,
    estado ENUM('activa', 'inactiva', 'pendiente'),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id),
    FOREIGN KEY (plan_id) REFERENCES planes(plan_id)
);

-- 4) Artistas
CREATE TABLE artistas (
    artista_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    pais VARCHAR(50),
    genero VARCHAR(50)
);

-- 5) Álbumes
CREATE TABLE albumes (
    album_id INT AUTO_INCREMENT PRIMARY KEY,
    artista_id INT,
    titulo VARCHAR(100) NOT NULL,
    fecha_lanzamiento DATE,
    genero VARCHAR(50),
    FOREIGN KEY (artista_id) REFERENCES artistas(artista_id)
);

-- 6) Canciones
CREATE TABLE canciones (
    cancion_id INT AUTO_INCREMENT PRIMARY KEY,
    album_id INT,
    titulo VARCHAR(100) NOT NULL,
    duracion TIME,
    reproducciones INT DEFAULT 0,
    FOREIGN KEY (album_id) REFERENCES albumes(album_id)
);

-- 7) Playlists
CREATE TABLE playlists (
    playlist_id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    nombre VARCHAR(100),
    fecha_creacion DATE,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
);

-- 8) Playlist-Canciones (N:N)
CREATE TABLE playlist_canciones (
    playlist_id INT,
    cancion_id INT,
    PRIMARY KEY (playlist_id, cancion_id),
    FOREIGN KEY (playlist_id) REFERENCES playlists(playlist_id),
    FOREIGN KEY (cancion_id) REFERENCES canciones(cancion_id)
);

-- 9) Historial de reproducción
CREATE TABLE historial_reproduccion (
    historial_id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    cancion_id INT,
    fecha_reproduccion DATETIME,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id),
    FOREIGN KEY (cancion_id) REFERENCES canciones(cancion_id)
);

-- 10) Likes
CREATE TABLE likes (
    like_id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    cancion_id INT,
    fecha_like DATE,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id),
    FOREIGN KEY (cancion_id) REFERENCES canciones(cancion_id)
);
-- ==========================
-- 2) Planes (15)
-- ==========================
INSERT INTO planes (nombre_plan, precio, descripcion) VALUES
('Free', 0.00, 'Plan gratuito con anuncios'),
('Premium Individual', 9.99, 'Acceso sin anuncios'),
('Premium Duo', 12.99, 'Dos cuentas Premium'),
('Premium Familiar', 14.99, 'Hasta 6 cuentas'),
('Estudiantes', 4.99, 'Plan con descuento para estudiantes'),
('HiFi', 19.99, 'Audio sin pérdida'),
('Trial 1 mes', 0.00, 'Prueba gratis un mes'),
('Premium Anual', 99.99, 'Pago anual con descuento'),
('Business', 29.99, 'Para locales y negocios'),
('Lite', 3.99, 'Solo en dispositivos móviles'),
('Retro Pack', 7.99, 'Música de los 60-90'),
('Rock Lovers', 8.99, 'Especial rock clásico'),
('Pop Classics', 8.99, 'Éxitos de los 80 y 90'),
('Golden Hits', 10.99, 'Grandes clásicos internacionales'),
('VIP', 49.99, 'Experiencia exclusiva');

-- ==========================
-- 3) Suscripciones (15)
-- ==========================
INSERT INTO suscripciones (usuario_id, plan_id, fecha_inicio, fecha_fin, estado) VALUES
(1, 2, '2023-01-10', '2024-01-10', 'activa'),
(2, 5, '2023-01-20', '2024-01-20', 'activa'),
(3, 1, '2023-02-05', NULL, 'activa'),
(4, 4, '2023-02-15', '2023-08-15', 'inactiva'),
(5, 3, '2023-03-01', '2024-03-01', 'activa'),
(6, 7, '2023-03-20', '2023-04-20', 'inactiva'),
(7, 11, '2023-04-05', '2024-04-05', 'activa'),
(8, 10, '2023-04-25', '2024-04-25', 'activa'),
(9, 12, '2023-05-05', '2024-05-05', 'activa'),
(10, 13, '2023-05-20', '2024-05-20', 'activa'),
(11, 6, '2023-06-05', '2024-06-05', 'activa'),
(12, 9, '2023-06-20', '2024-06-20', 'activa'),
(13, 8, '2023-07-05', '2024-07-05', 'activa'),
(14, 14, '2023-07-25', '2024-07-25', 'activa'),
(15, 15, '2023-08-10', '2024-08-10', 'activa');

-- ==========================
-- 4) Artistas (15, 60s-90s)
-- ==========================
INSERT INTO artistas (nombre, pais, genero) VALUES
('The Beatles', 'Reino Unido', 'Rock'),
('The Rolling Stones', 'Reino Unido', 'Rock'),
('Led Zeppelin', 'Reino Unido', 'Rock'),
('Pink Floyd', 'Reino Unido', 'Rock Psicodélico'),
('Queen', 'Reino Unido', 'Rock'),
('David Bowie', 'Reino Unido', 'Rock/Pop'),
('Madonna', 'EEUU', 'Pop'),
('Michael Jackson', 'EEUU', 'Pop'),
('Prince', 'EEUU', 'Funk/Pop'),
('Nirvana', 'EEUU', 'Grunge'),
('The Police', 'Reino Unido', 'Rock'),
('U2', 'Irlanda', 'Rock'),
('Guns N Roses', 'EEUU', 'Hard Rock'),
('Whitney Houston', 'EEUU', 'Soul/Pop'),
('Elton John', 'Reino Unido', 'Pop/Rock');
-- ==========================
-- 5) Álbumes (mínimo 1 por artista, algunos con más)
-- ==========================
INSERT INTO albumes (artista_id, titulo, fecha_lanzamiento, genero) VALUES
-- Beatles
(1, 'Abbey Road', '1969-09-26', 'Rock'),
(1, 'Sgt. Pepper''s Lonely Hearts Club Band', '1967-06-01', 'Rock Psicodélico'),
(1, 'Revolver', '1966-08-05', 'Rock'),
-- Rolling Stones
(2, 'Sticky Fingers', '1971-04-23', 'Rock'),
(2, 'Exile on Main St.', '1972-05-12', 'Rock'),
-- Led Zeppelin
(3, 'Led Zeppelin IV', '1971-11-08', 'Rock'),
(3, 'Physical Graffiti', '1975-02-24', 'Rock'),
-- Pink Floyd
(4, 'The Dark Side of the Moon', '1973-03-01', 'Progresivo'),
(4, 'Wish You Were Here', '1975-09-12', 'Progresivo'),
-- Queen
(5, 'A Night at the Opera', '1975-11-21', 'Rock'),
(5, 'News of the World', '1977-10-28', 'Rock'),
-- David Bowie
(6, 'Heroes', '1977-10-14', 'Rock'),
(6, 'Let''s Dance', '1983-04-14', 'Pop Rock'),
-- Madonna
(7, 'Like a Virgin', '1984-11-12', 'Pop'),
(7, 'True Blue', '1986-06-30', 'Pop'),
-- Michael Jackson
(8, 'Thriller', '1982-11-30', 'Pop'),
(8, 'Bad', '1987-08-31', 'Pop'),
-- Prince
(9, 'Purple Rain', '1984-06-25', 'Funk/Pop'),
(9, 'Sign o'' the Times', '1987-03-30', 'Funk/Pop'),
-- Nirvana
(10, 'Nevermind', '1991-09-24', 'Grunge'),
-- The Police
(11, 'Synchronicity', '1983-06-17', 'Rock'),
-- U2
(12, 'The Joshua Tree', '1987-03-09', 'Rock'),
(12, 'Achtung Baby', '1991-11-18', 'Rock'),
-- Guns N Roses
(13, 'Appetite for Destruction', '1987-07-21', 'Hard Rock'),
-- Whitney Houston
(14, 'Whitney', '1987-06-02', 'Pop'),
-- Elton John
(15, 'Goodbye Yellow Brick Road', '1973-10-05', 'Pop Rock');

-- ==========================
-- 6) Canciones 
-- ==========================
INSERT INTO canciones (album_id, titulo, duracion, reproducciones) VALUES
-- Beatles
(1, 'Come Together', '00:04:20', 12000),
(1, 'Here Comes the Sun', '00:03:06', 15000),
(2, 'Lucy in the Sky with Diamonds', '00:03:28', 10000),
(3, 'Eleanor Rigby', '00:02:06', 9000),
-- Rolling Stones
(4, 'Brown Sugar', '00:03:50', 8000),
(5, 'Tumbling Dice', '00:03:45', 7000),
-- Led Zeppelin
(6, 'Stairway to Heaven', '00:08:02', 20000),
(7, 'Kashmir', '00:08:37', 15000),
-- Pink Floyd
(8, 'Money', '00:06:22', 18000),
(9, 'Wish You Were Here', '00:05:35', 17000),
-- Queen
(10, 'Bohemian Rhapsody', '00:05:55', 30000),
(11, 'We Will Rock You', '00:02:02', 25000),
-- Bowie
(12, 'Heroes', '00:03:35', 9000),
(13, 'Let''s Dance', '00:04:08', 9500),
-- Madonna
(14, 'Like a Virgin', '00:03:38', 14000),
(15, 'Papa Don''t Preach', '00:04:29', 12000),
-- Michael Jackson
(16, 'Billie Jean', '00:04:54', 25000),
(16, 'Beat It', '00:04:18', 21000),
(17, 'Bad', '00:04:07', 20000),
-- Prince
(18, 'Purple Rain', '00:08:41', 17000),
(19, 'Sign o'' the Times', '00:05:02', 8000),
-- Nirvana
(20, 'Smells Like Teen Spirit', '00:05:01', 22000),
(20, 'Come As You Are', '00:03:39', 15000),
-- The Police
(21, 'Every Breath You Take', '00:04:13', 17000),
-- U2
(22, 'With or Without You', '00:04:56', 19000),
(23, 'One', '00:04:36', 16000),
-- Guns N Roses
(24, 'Sweet Child o'' Mine', '00:05:56', 23000),
-- Whitney
(25, 'I Wanna Dance with Somebody', '00:04:52', 18000),
-- Elton John
(26, 'Candle in the Wind', '00:03:50', 20000);
-- ==========================
-- 7) Playlists (15)
-- ==========================
INSERT INTO playlists (usuario_id, nombre, fecha_creacion) VALUES
(1, 'Rock Clásico', '2023-01-15'),
(2, 'Éxitos 80s', '2023-01-20'),
(3, 'Pop Retro', '2023-02-05'),
(4, 'Grunge 90s', '2023-02-15'),
(5, 'Baladas', '2023-03-01'),
(6, 'Favoritos Ana', '2023-03-20'),
(7, 'Colección Retro', '2023-04-05'),
(8, 'Clásicos del Rock', '2023-04-25'),
(9, 'Pop Queens', '2023-05-05'),
(10, 'Hits Internacionales', '2023-05-20'),
(11, 'Oldies', '2023-06-05'),
(12, '80s Dance', '2023-06-20'),
(13, 'Relax Retro', '2023-07-05'),
(14, 'Power Rock', '2023-07-25'),
(15, 'Golden Collection', '2023-08-10');
-- ==========================
-- 8) Playlist-Canciones (cada playlist al menos 1 canción)
-- ==========================
INSERT INTO playlist_canciones (playlist_id, cancion_id) VALUES
(1, 6), (1, 7),
(2, 14), (2, 15),
(3, 16), (3, 17),
(4, 20), (4, 21),
(5, 25),
(6, 13),
(7, 10), (7, 11),
(8, 4),
(9, 14),
(10, 22),
(11, 1),
(12, 9),
(13, 18),
(14, 24),
(15, 26);

-- ==========================
-- 9) Historial de reproducción (sin hora, solo fecha)
-- ==========================
INSERT INTO historial_reproduccion (usuario_id, cancion_id, fecha_reproduccion) VALUES
(1, 1, '2023-08-01'),
(1, 2, '2023-08-01'),
(2, 16, '2023-08-02'),
(3, 6, '2023-08-03'),
(4, 20, '2023-08-04'),
(5, 25, '2023-08-05'),
(6, 3, '2023-08-06'),
(7, 10, '2023-08-07'),
(8, 4, '2023-08-08'),
(9, 14, '2023-08-09'),
(10, 22, '2023-08-10'),
(11, 21, '2023-08-11'),
(12, 23, '2023-08-12'),
(13, 18, '2023-08-13'),
(14, 2, '2023-08-14');
-- ==========================
-- 10) Likes (15)
-- ==========================
INSERT INTO likes (usuario_id, cancion_id, fecha_like) VALUES
(1, 1, '2023-08-01'),
(1, 2, '2023-08-01'),
(2, 9, '2023-08-02'),
(3, 5, '2023-08-03'),
(4, 12, '2023-08-04'),
(5, 14, '2023-08-05'),
(6, 3, '2023-08-06'),
(7, 6, '2023-08-07'),
(8, 4, '2023-08-08'),
(9, 8, '2023-08-09'),
(10, 10, '2023-08-10'),
(11, 11, '2023-08-11'),
(12, 13, '2023-08-12'),
(13, 7, '2023-08-13'),
(14, 2, '2023-08-14');

