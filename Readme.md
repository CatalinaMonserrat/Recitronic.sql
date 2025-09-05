# 📊 Proyecto SQL - Recitronic

Ejercicio práctico de consultas SQL para un emprendimiento ficticio de reciclaje electrónico.  

---

## 🎯 Objetivos

- Practicar operaciones **DML**: `INSERT`, `UPDATE`, `DELETE`.  
- Implementar **transacciones** con `COMMIT` y `ROLLBACK`.  
- Demostrar el uso de **secuencias emuladas** para generar IDs únicos.  
- Definir **restricciones de integridad** (CHECK, UNIQUE).  
- Manipular datos de la tabla **Pagos** (insertar, actualizar, eliminar).  

---

## 🗂️ Tablas del modelo

- **Clientes**  
- **Articulos**  
- **Citas**  
- **Pagos**  

---

## ✅ Funcionalidades cubiertas

1. Actualización de citas y artículos reciclados.  
2. Eliminación de registros de artículos y citas.  
3. Transacción completa (INSERT + UPDATE + DELETE) con **COMMIT**.  
4. Transacción con error intencional y uso de **ROLLBACK**.  
5. Ejemplo de **secuencia emulada** para IDs únicos.  
6. Restricciones adicionales:  
   - Evitar citas duplicadas para un mismo cliente y hora.  
   - Montos de pago estrictamente positivos.  
7. Operaciones sobre **Pagos**: inserción, actualización y eliminación.  

---

## ✍️ Autora

Catalina Villegas Ortega – Bootcamp SQL 🚀
