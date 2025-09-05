USE recitronic; 
--- ACTUALIZAR información sobre citas y artículos reciclados
UPDATE Citas
SET fecha_hora = '2025-01-01 16:00:00'
WHERE id_cita = 1;

UPDATE Articulos
SET estado = 'usado_en_buen_estado'
WHERE id_articulo = 1;

--- ELIMINAR registros de artículos y citas cuando sea necesario
DELETE FROM Articulos WHERE id_articulo = 2;
DELETE FROM Citas WHERE id_cita = 2;

--- TRANSACCIÓN con INSERT + UPDATE + DELETE (COMMIT exitoso)
START TRANSACTION;

-- 1) INSERT: nuevo cliente
INSERT INTO Clientes (nombre, telefono, direccion)
VALUES ('Laura Medina', '5030303031', 'Calle SiempreViva 456');
SET @cli := LAST_INSERT_ID();   -- guarda id_cliente

-- 2) INSERT: dos citas en horarios distintos
INSERT INTO Citas (id_cliente, fecha_hora)
VALUES (@cli, '2025-02-01 10:00:00');
SET @cita1 := LAST_INSERT_ID();

INSERT INTO Citas (id_cliente, fecha_hora)
VALUES (@cli, '2025-02-01 11:00:00');
SET @cita2 := LAST_INSERT_ID();

-- 3) UPDATE: reprogramamos la segunda cita a las 12:00
UPDATE Citas
SET fecha_hora = '2025-02-01 12:00:00'
WHERE id_cita = @cita2;

-- 4) DELETE: cancelamos la primera cita (se mantiene la reprogramada)
DELETE FROM Citas
WHERE id_cita = @cita1;

COMMIT;

--- TRANSACCIÓN con error (ROLLBACK)
START TRANSACTION;

-- Cliente y artículo
INSERT INTO Clientes (nombre, telefono, direccion)
VALUES ('Carlos Silva', '1212121212', 'Av. Central 99');
SET @cli := LAST_INSERT_ID();

INSERT INTO Articulos (id_cliente, tipo_articulo, estado)
VALUES (@cli, 'Televisor', 'nuevo');
SET @art := LAST_INSERT_ID();

-- Intento inválido: estado no permitido por el CHECK
UPDATE Articulos
SET estado = 'defectuoso'   -- valor en estado no permitido
WHERE id_articulo = @art;

-- Al fallar, revertir todo
ROLLBACK;

-- SECUENCIAS  
--    Una sola tabla contador para mostrar el concepto.
CREATE TABLE IF NOT EXISTS seq_ids (
  id INT NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (id)
) ENGINE=InnoDB AUTO_INCREMENT=1001;

-- Obtener un ID "de secuencia" y usarlo en Clientes
INSERT INTO seq_ids VALUES (NULL);
SET @next_id := LAST_INSERT_ID();

INSERT INTO Clientes (id_cliente, nombre, telefono, direccion)
VALUES (@next_id, 'Demo Secuencia', '92952919191', 'Av. Simple 123');

-- Restricciones mínimas
-- Evita agendar dos citas iguales para el mismo cliente
CREATE UNIQUE INDEX uq_cita_cliente_hora
ON Citas (id_cliente, fecha_hora);

-- Pago debe ser > 0 (si ya tienes otro CHECK, puedes dejar este también)
ALTER TABLE Pagos
ADD CONSTRAINT chk_monto_pos CHECK (monto > 0);

-- DML de Pagos (cubre insertar/actualizar/eliminar)
-- Inserta un pago (ajusta el id_cliente si lo necesitas)
INSERT INTO Pagos (id_cliente, monto) VALUES (1, 120.00);

-- Actualiza el último pago del cliente 1
UPDATE Pagos
SET monto = 125.00
WHERE id_cliente = 1
ORDER BY id_pago DESC
LIMIT 1;

-- Elimina el último pago del cliente 1
DELETE FROM Pagos
WHERE id_cliente = 1
ORDER BY id_pago DESC
LIMIT 1;