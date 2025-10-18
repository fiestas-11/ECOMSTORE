-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2025-10-18 17:10:47 PET
--   sitio:      Oracle Database 21c
--   tipo:      Oracle Database 21c



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE Rol_Empleado (
  id_rol NUMBER PRIMARY KEY,
  nombre_rol VARCHAR2(50) NOT NULL
);

CREATE TABLE Empleado (
  id_empleado NUMBER PRIMARY KEY,
  nombre VARCHAR2(100),
  apellido VARCHAR2(100),
  correo VARCHAR2(100) UNIQUE,
  telefono VARCHAR2(20),
  id_rol NUMBER REFERENCES Rol_Empleado(id_rol)
);

CREATE TABLE Usuario_Sistema (
  id_usuario NUMBER PRIMARY KEY,
  username VARCHAR2(50) UNIQUE NOT NULL,
  password VARCHAR2(100) NOT NULL,
  id_empleado NUMBER REFERENCES Empleado(id_empleado)
);

CREATE TABLE Cliente (
  id_cliente NUMBER PRIMARY KEY,
  nombre VARCHAR2(100),
  apellido VARCHAR2(100),
  correo VARCHAR2(100) UNIQUE,
  telefono VARCHAR2(20)
);

CREATE TABLE Direccion_Cliente (
  id_direccion NUMBER PRIMARY KEY,
  id_cliente NUMBER REFERENCES Cliente(id_cliente),
  ciudad VARCHAR2(100),
  direccion VARCHAR2(200)
);

CREATE TABLE Proveedor (
  id_proveedor NUMBER PRIMARY KEY,
  nombre VARCHAR2(100),
  telefono VARCHAR2(20),
  correo VARCHAR2(100)
);

CREATE TABLE Categoria_Producto (
  id_categoria NUMBER PRIMARY KEY,
  nombre VARCHAR2(50),
  descripcion VARCHAR2(200)
);

CREATE TABLE Producto (
  id_producto NUMBER PRIMARY KEY,
  nombre VARCHAR2(100),
  precio NUMBER(10,2),
  id_categoria NUMBER REFERENCES Categoria_Producto(id_categoria),
  id_proveedor NUMBER REFERENCES Proveedor(id_proveedor)
);

CREATE TABLE Inventario (
  id_inventario NUMBER PRIMARY KEY,
  id_producto NUMBER REFERENCES Producto(id_producto),
  cantidad_disponible NUMBER
);

CREATE TABLE Pedido (
  id_pedido NUMBER PRIMARY KEY,
  id_cliente NUMBER REFERENCES Cliente(id_cliente),
  id_empleado NUMBER REFERENCES Empleado(id_empleado),
  fecha_pedido DATE DEFAULT SYSDATE,
  estado VARCHAR2(30)
);

CREATE TABLE Detalle_Pedido (
  id_detalle NUMBER PRIMARY KEY,
  id_pedido NUMBER REFERENCES Pedido(id_pedido),
  id_producto NUMBER REFERENCES Producto(id_producto),
  cantidad NUMBER,
  subtotal NUMBER(10,2)
);

CREATE TABLE Factura (
  id_factura NUMBER PRIMARY KEY,
  id_pedido NUMBER REFERENCES Pedido(id_pedido),
  total NUMBER(10,2),
  fecha_emision DATE DEFAULT SYSDATE
);

CREATE TABLE Pago (
  id_pago NUMBER PRIMARY KEY,
  id_factura NUMBER REFERENCES Factura(id_factura),
  metodo_pago VARCHAR2(50),
  monto NUMBER(10,2)
);

CREATE TABLE Metodo_Envio (
  id_metodo NUMBER PRIMARY KEY,
  nombre VARCHAR2(50),
  costo NUMBER(10,2)
);

CREATE TABLE Envio (
  id_envio NUMBER PRIMARY KEY,
  id_pedido NUMBER REFERENCES Pedido(id_pedido),
  id_metodo NUMBER REFERENCES Metodo_Envio(id_metodo),
  estado_envio VARCHAR2(50),
  fecha_envio DATE
);

-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            11
-- CREATE INDEX                             0
-- ALTER TABLE                             11
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
