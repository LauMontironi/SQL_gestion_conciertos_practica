USE gestion_conciertos;

-- Tabla ARTISTAS
CREATE TABLE artistas (
  id_artista INT AUTO_INCREMENT PRIMARY KEY,
  nombre_artistico VARCHAR(50) NOT NULL UNIQUE,
  genero_musical VARCHAR(50),
  honorarios DECIMAL(10,2),
  fecha_debut DATE
)
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- Tabla SALAS (salas de concierto)
CREATE TABLE salas (
  codigo_sala INT AUTO_INCREMENT PRIMARY KEY,
  nombre_comercial VARCHAR(100) NOT NULL,
  direccion VARCHAR(150) NOT NULL,
  capacidad_maxima INT NOT NULL,
  zona_vip BOOLEAN NOT NULL DEFAULT 0
)
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- Tabla CONCIERTOS
CREATE TABLE conciertos (
  id_concierto INT AUTO_INCREMENT PRIMARY KEY,
  precio_base DECIMAL(10,2) NOT NULL,
  fecha_hora DATETIME NOT NULL,
  id_artista INT NOT NULL,
  codigo_sala INT NOT NULL,
  CONSTRAINT fk_conciertos_artistas
    FOREIGN KEY (id_artista) REFERENCES artistas(id_artista),
  CONSTRAINT fk_conciertos_salas
    FOREIGN KEY (codigo_sala) REFERENCES salas(codigo_sala)
)
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- Tabla CLIENTES
CREATE TABLE clientes (
  id_cliente INT AUTO_INCREMENT PRIMARY KEY,
  nombre_completo VARCHAR(100) NOT NULL,
  mail VARCHAR(100) NOT NULL,
  fecha_nacimiento DATE,
  dni VARCHAR(20) NOT NULL UNIQUE
)
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- Tabla VENTAS
CREATE TABLE ventas (
  codigo_unico INT AUTO_INCREMENT PRIMARY KEY,
  fecha DATE NOT NULL,
  id_cliente INT NOT NULL,
  id_concierto INT NOT NULL,
  CONSTRAINT fk_ventas_clientes
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
  CONSTRAINT fk_ventas_conciertos
    FOREIGN KEY (id_concierto) REFERENCES conciertos(id_concierto)
)
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;