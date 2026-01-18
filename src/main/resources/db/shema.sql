-- Crea la base de datos
CREATE DATABASE IF NOT EXISTS backendcarrito
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- Selecciona la base de datos para usarla
USE backendcarrito;

-- Tabla: productos
CREATE TABLE IF NOT EXISTS productos (
  id BIGINT NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(150) NOT NULL,
  descripcion TEXT NULL,
  precio DECIMAL(10,2) NOT NULL,
  categoria VARCHAR(100) NOT NULL,
  imagen_url VARCHAR(500) NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  INDEX idx_productos_categoria (categoria),
  INDEX idx_productos_nombre (nombre)
) ENGINE=InnoDB;

-- Tabla: carros (carrito)
CREATE TABLE IF NOT EXISTS carros (
  id BIGINT  NOT NULL AUTO_INCREMENT,
  owner_key VARCHAR(100) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uk_carros_owner_key (owner_key)
) ENGINE=InnoDB;

-- Tabla: carro_items (CarroItem)
CREATE TABLE IF NOT EXISTS carro_items (
  id BIGINT  NOT NULL AUTO_INCREMENT,
  carro_id BIGINT  NOT NULL,
  producto_id BIGINT  NOT NULL,
  cantidad INT NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  CONSTRAINT fk_carro_items_carro
    FOREIGN KEY (carro_id) REFERENCES carros(id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_carro_items_producto
    FOREIGN KEY (producto_id) REFERENCES productos(id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  -- Evita que el mismo producto se repita en el mismo carro
  UNIQUE KEY uk_carro_producto (carro_id, producto_id)
) ENGINE=InnoDB;

-- Crear índices
CREATE INDEX idx_carro_items_carro ON carro_items (carro_id);
CREATE INDEX idx_carro_items_producto ON carro_items (producto_id);
