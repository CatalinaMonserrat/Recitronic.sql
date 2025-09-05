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

INSERT INTO Clientes (id_cliente, nombre, telefono, direccion) VALUES
(1, 'Juan Perez', '1234567890', 'Calle 123, Ciudad'),   
(2, 'Maria Gomez', '9876543210', 'Avenida 456, Ciudad'),
(3, 'Pedro Rodriguez', '5555555555', 'Calle 789, Ciudad'),
(4, 'Ana Lopez', '1111111111', 'Avenida 321, Ciudad'),
(5, 'Luis Hernandez', '9999999999', 'Calle 654, Ciudad'),
(6, 'Carla Martinez', '7777777777', 'Avenida 987, Ciudad'),
(7, 'Miguel Garcia', '8888888888', 'Calle 321, Ciudad'),
(8, 'Sofia Ramirez', '6666666666', 'Avenida 654, Ciudad'),
(9, 'Diego Torres', '4444444444', 'Calle 987, Ciudad'),
(10, 'Valentina Gonzalez', '2222222222', 'Avenida 321, Ciudad');

INSERT INTO Articulos (id_articulo, id_cliente, tipo_articulo, estado) VALUES
(1, 1, 'Televisor', 'nuevo'),
(2, 2, 'Horno', 'usado_en_buen_estado'),
(3, 3, 'Televisor', 'usado_con_defectos'),
(4, 4, 'Computador', 'nuevo'),
(5, 5, 'Computador', 'usado_en_buen_estado'),
(6, 6, 'Televisor', 'usado_con_defectos'),
(7, 7, 'Microondas', 'nuevo'),
(8, 8, 'Televisor', 'usado_en_buen_estado'),
(9, 9, 'Microondas', 'usado_con_defectos'),
(10, 10, 'Televisor', 'nuevo'),
(11, 1, 'Televisor', 'usado_en_buen_estado'),
(12, 2, 'Computador', 'usado_con_defectos'), 
(13, 3, 'Televisor', 'nuevo');

INSERT INTO Citas (id_cita, id_cliente, fecha_hora) VALUES
(1, 1, '2025-01-01 10:00:00'),
(2, 2, '2025-01-01 11:00:00'),
(3, 3, '2025-01-01 12:00:00'),  
(4, 4, '2025-01-01 13:00:00'),
(5, 5, '2025-01-01 14:00:00'),
(6, 6, '2025-01-01 15:00:00'),
(7, 7, '2025-01-01 16:00:00'),  
(8, 8, '2025-01-01 17:00:00'),
(9, 9, '2025-01-01 18:00:00'),
(10, 10, '2024-01-01 19:00:00');

INSERT INTO Pagos (id_pago, id_cliente, monto, fecha_pago) VALUES
(1, 1, 100.00, '2025-01-01 10:00:00'),
(2, 2, 200.00, '2025-01-01 11:00:00'),
(3, 3, 300.00, '2025-01-01 12:00:00'),  
(4, 4, 400.00, '2025-01-01 13:00:00'),
(5, 5, 500.00, '2025-01-01 14:00:00'),
(6, 6, 600.00, '2025-01-01 15:00:00'),
(7, 7, 700.00, '2025-01-01 16:00:00'),  
(8, 8, 800.00, '2025-01-01 17:00:00'),
(9, 9, 900.00, '2025-01-01 18:00:00'),
(10, 10, 1000.00, '2024-01-01 19:00:00');