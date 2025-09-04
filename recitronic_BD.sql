CREATE DATABASE IF NOT EXISTS recitronic;
USE recitronic;
CREATE TABLE Clientes(
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    telefono VARCHAR(50) NOT NULL UNIQUE,
    direccion VARCHAR(50) NOT NULL
    )
    ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE Articulos (
    id_articulo  INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente   INT NOT NULL,
    tipo_articulo VARCHAR(50) NOT NULL,
    estado        VARCHAR(50) NOT NULL,
    CONSTRAINT fk_articulos_clientes
        FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
        CHECK (estado IN ('nuevo', 'usado_en_buen_estado', 'usado_con_defectos'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Citas (
    id_cita    INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    fecha_hora DATETIME NOT NULL,
    CONSTRAINT fk_citas_clientes
        FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Pagos (
    id_pago    INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    monto      DECIMAL(10,2) NOT NULL,
    fecha_pago DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pagos_clientes
        FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT chk_monto CHECK (monto >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;