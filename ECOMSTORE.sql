CREATE TABLE Categoria_Producto 
    ( 
     id_categoria NUMBER  NOT NULL , 
     nombre       VARCHAR2 (50) , 
     descripcion  VARCHAR2 (200) 
    ) 
    LOGGING 
;

ALTER TABLE Categoria_Producto 
    ADD CONSTRAINT Categoria_Producto_PK PRIMARY KEY ( id_categoria ) ;

CREATE TABLE Cliente 
    ( 
     id_cliente NUMBER  NOT NULL , 
     nombre     VARCHAR2 (100) , 
     apellido   VARCHAR2 (100) , 
     correo     VARCHAR2 (100) , 
     telefono   VARCHAR2 (20) 
    ) 
    LOGGING 
;

ALTER TABLE Cliente 
    ADD CONSTRAINT Cliente_PK PRIMARY KEY ( id_cliente ) ;

ALTER TABLE Cliente 
    ADD CONSTRAINT INDEX_1 UNIQUE ( correo ) ;

CREATE TABLE Detalle_Pedido 
    ( 
     id_detalle  NUMBER  NOT NULL , 
     id_pedido   NUMBER , 
     id_producto NUMBER , 
     cantidad    NUMBER , 
     subtotal    NUMBER (10,2) 
    ) 
    LOGGING 
;

ALTER TABLE Detalle_Pedido 
    ADD CONSTRAINT Detalle_Pedido_PK PRIMARY KEY ( id_detalle ) ;

CREATE TABLE Direccion_Cliente 
    ( 
     id_direccion NUMBER  NOT NULL , 
     id_cliente   NUMBER , 
     ciudad       VARCHAR2 (100) , 
     direccion    VARCHAR2 (200) 
    ) 
    LOGGING 
;

ALTER TABLE Direccion_Cliente 
    ADD CONSTRAINT Direccion_Cliente_PK PRIMARY KEY ( id_direccion ) ;

CREATE TABLE Empleado 
    ( 
     id_empleado NUMBER  NOT NULL , 
     nombre      VARCHAR2 (100) , 
     apellido    VARCHAR2 (100) , 
     correo      VARCHAR2 (100) , 
     telefono    VARCHAR2 (20) , 
     id_rol      NUMBER 
    ) 
    LOGGING 
;

ALTER TABLE Empleado 
    ADD CONSTRAINT Empleado_PK PRIMARY KEY ( id_empleado ) ;

ALTER TABLE Empleado 
    ADD CONSTRAINT INDEX_1 UNIQUE ( correo ) ;

CREATE TABLE Envio 
    ( 
     id_envio     NUMBER  NOT NULL , 
     id_pedido    NUMBER , 
     id_metodo    NUMBER , 
     estado_envio VARCHAR2 (50) , 
     fecha_envio  DATE 
    ) 
    LOGGING 
;

ALTER TABLE Envio 
    ADD CONSTRAINT Envio_PK PRIMARY KEY ( id_envio ) ;

CREATE TABLE Factura 
    ( 
     id_factura    NUMBER  NOT NULL , 
     id_pedido     NUMBER , 
     total         NUMBER (10,2) , 
     fecha_emision DATE DEFAULT SYSDATE 
    ) 
    LOGGING 
;

ALTER TABLE Factura 
    ADD CONSTRAINT Factura_PK PRIMARY KEY ( id_factura ) ;

CREATE TABLE Inventario 
    ( 
     id_inventario       NUMBER  NOT NULL , 
     id_producto         NUMBER , 
     cantidad_disponible NUMBER 
    ) 
    LOGGING 
;

ALTER TABLE Inventario 
    ADD CONSTRAINT Inventario_PK PRIMARY KEY ( id_inventario ) ;

CREATE TABLE Metodo_Envio 
    ( 
     id_metodo NUMBER  NOT NULL , 
     nombre    VARCHAR2 (50) , 
     costo     NUMBER (10,2) 
    ) 
    LOGGING 
;

ALTER TABLE Metodo_Envio 
    ADD CONSTRAINT Metodo_Envio_PK PRIMARY KEY ( id_metodo ) ;

CREATE TABLE Pago 
    ( 
     id_pago     NUMBER  NOT NULL , 
     id_factura  NUMBER , 
     metodo_pago VARCHAR2 (50) , 
     monto       NUMBER (10,2) 
    ) 
    LOGGING 
;

ALTER TABLE Pago 
    ADD CONSTRAINT Pago_PK PRIMARY KEY ( id_pago ) ;

CREATE TABLE Pedido 
    ( 
     id_pedido    NUMBER  NOT NULL , 
     id_cliente   NUMBER , 
     id_empleado  NUMBER , 
     fecha_pedido DATE DEFAULT SYSDATE , 
     estado       VARCHAR2 (30) 
    ) 
    LOGGING 
;

ALTER TABLE Pedido 
    ADD CONSTRAINT Pedido_PK PRIMARY KEY ( id_pedido ) ;

CREATE TABLE Producto 
    ( 
     id_producto  NUMBER  NOT NULL , 
     nombre       VARCHAR2 (100) , 
     precio       NUMBER (10,2) , 
     id_categoria NUMBER , 
     id_proveedor NUMBER 
    ) 
    LOGGING 
;

ALTER TABLE Producto 
    ADD CONSTRAINT Producto_PK PRIMARY KEY ( id_producto ) ;

CREATE TABLE Proveedor 
    ( 
     id_proveedor NUMBER  NOT NULL , 
     nombre       VARCHAR2 (100) , 
     telefono     VARCHAR2 (20) , 
     correo       VARCHAR2 (100) 
    ) 
    LOGGING 
;

ALTER TABLE Proveedor 
    ADD CONSTRAINT Proveedor_PK PRIMARY KEY ( id_proveedor ) ;

CREATE TABLE Rol_Empleado 
    ( 
     id_rol     NUMBER  NOT NULL , 
     nombre_rol VARCHAR2 (50)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE Rol_Empleado 
    ADD CONSTRAINT Rol_Empleado_PK PRIMARY KEY ( id_rol ) ;

CREATE TABLE Usuario_Sistema 
    ( 
     id_usuario  NUMBER  NOT NULL , 
     username    VARCHAR2 (50)  NOT NULL , 
     password    VARCHAR2 (100)  NOT NULL , 
     id_empleado NUMBER 
    ) 
    LOGGING 
;

ALTER TABLE Usuario_Sistema 
    ADD CONSTRAINT Usuario_Sistema_PK PRIMARY KEY ( id_usuario ) ;

ALTER TABLE Usuario_Sistema 
    ADD CONSTRAINT INDEX_1 UNIQUE ( username ) ;

ALTER TABLE Detalle_Pedido 
    ADD CONSTRAINT Detalle_Pedido_Pedido_FK FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES Pedido 
    ( 
     id_pedido
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE Detalle_Pedido 
    ADD CONSTRAINT Detalle_Pedido_Producto_FK FOREIGN KEY 
    ( 
     id_producto
    ) 
    REFERENCES Producto 
    ( 
     id_producto
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE Direccion_Cliente 
    ADD CONSTRAINT Direccion_Cliente_Cliente_FK FOREIGN KEY 
    ( 
     id_cliente
    ) 
    REFERENCES Cliente 
    ( 
     id_cliente
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE Empleado 
    ADD CONSTRAINT Empleado_Rol_Empleado_FK FOREIGN KEY 
    ( 
     id_rol
    ) 
    REFERENCES Rol_Empleado 
    ( 
     id_rol
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE Envio 
    ADD CONSTRAINT Envio_Metodo_Envio_FK FOREIGN KEY 
    ( 
     id_metodo
    ) 
    REFERENCES Metodo_Envio 
    ( 
     id_metodo
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE Envio 
    ADD CONSTRAINT Envio_Pedido_FK FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES Pedido 
    ( 
     id_pedido
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE Factura 
    ADD CONSTRAINT Factura_Pedido_FK FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES Pedido 
    ( 
     id_pedido
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE Inventario 
    ADD CONSTRAINT Inventario_Producto_FK FOREIGN KEY 
    ( 
     id_producto
    ) 
    REFERENCES Producto 
    ( 
     id_producto
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE Pago 
    ADD CONSTRAINT Pago_Factura_FK FOREIGN KEY 
    ( 
     id_factura
    ) 
    REFERENCES Factura 
    ( 
     id_factura
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE Pedido 
    ADD CONSTRAINT Pedido_Cliente_FK FOREIGN KEY 
    ( 
     id_cliente
    ) 
    REFERENCES Cliente 
    ( 
     id_cliente
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE Pedido 
    ADD CONSTRAINT Pedido_Empleado_FK FOREIGN KEY 
    ( 
     id_empleado
    ) 
    REFERENCES Empleado 
    ( 
     id_empleado
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE Producto 
    ADD CONSTRAINT Producto_Categoria_Producto_FK FOREIGN KEY 
    ( 
     id_categoria
    ) 
    REFERENCES Categoria_Producto 
    ( 
     id_categoria
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE Producto 
    ADD CONSTRAINT Producto_Proveedor_FK FOREIGN KEY 
    ( 
     id_proveedor
    ) 
    REFERENCES Proveedor 
    ( 
     id_proveedor
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE Usuario_Sistema 
    ADD CONSTRAINT Usuario_Sistema_Empleado_FK FOREIGN KEY 
    ( 
     id_empleado
    ) 
    REFERENCES Empleado 
    ( 
     id_empleado
    ) 
    NOT DEFERRABLE 
;

--CREACION DE SECUENCIAS
CREATE SEQUENCE seq_rol START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_empleado START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_usuario START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_cliente START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_direccion START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_proveedor START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_categoria START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_producto START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_inventario START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_pedido START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_detalle START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_factura START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_pago START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_metodo_envio START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_envio START WITH 1 INCREMENT BY 1;

--INSERTACIONES A LAS TABLAS
-- ROL
INSERT INTO Rol_Empleado VALUES (seq_rol.NEXTVAL,'Administrador');
INSERT INTO Rol_Empleado VALUES (seq_rol.NEXTVAL,'Ventas');
INSERT INTO Rol_Empleado VALUES (seq_rol.NEXTVAL,'Almacén');
INSERT INTO Rol_Empleado VALUES (seq_rol.NEXTVAL,'Contabilidad');
INSERT INTO Rol_Empleado VALUES (seq_rol.NEXTVAL,'Soporte');
-- EMPLEADO
INSERT INTO Empleado VALUES (seq_empleado.NEXTVAL,'Carlos','Rojas','crojas@ecom.com','987654321',1);
INSERT INTO Empleado VALUES (seq_empleado.NEXTVAL,'María','López','mlopez@ecom.com','998877665',2);
INSERT INTO Empleado VALUES (seq_empleado.NEXTVAL,'Jorge','Ramírez','jramirez@ecom.com','912345678',3);
INSERT INTO Empleado VALUES (seq_empleado.NEXTVAL,'Lucía','Pérez','lperez@ecom.com','955667788',4);
INSERT INTO Empleado VALUES (seq_empleado.NEXTVAL,'Andrés','Cruz','acruz@ecom.com','977888999',2);
-- USUARIO SISTEMA
INSERT INTO Usuario_Sistema VALUES (seq_usuario.NEXTVAL,'admin','admin123',1);
INSERT INTO Usuario_Sistema VALUES (seq_usuario.NEXTVAL,'mlopez','ventas1',2);
INSERT INTO Usuario_Sistema VALUES (seq_usuario.NEXTVAL,'jramirez','almacen2',3);
INSERT INTO Usuario_Sistema VALUES (seq_usuario.NEXTVAL,'lperez','conta3',4);
INSERT INTO Usuario_Sistema VALUES (seq_usuario.NEXTVAL,'acruz','ventas4',5);
-- CLIENTE
INSERT INTO Cliente VALUES (seq_cliente.NEXTVAL,'Sebastián','Sarango','sebastian@gmail.com','976664775');
INSERT INTO Cliente VALUES (seq_cliente.NEXTVAL,'Daniela','Vega','daniela@gmail.com','988776655');
INSERT INTO Cliente VALUES (seq_cliente.NEXTVAL,'Carlos','Huamán','carlos@gmail.com','977112233');
INSERT INTO Cliente VALUES (seq_cliente.NEXTVAL,'Lucía','Torres','lucia@gmail.com','965443322');
INSERT INTO Cliente VALUES (seq_cliente.NEXTVAL,'Pedro','Núñez','pedro@gmail.com','999888777');
-- DIRECCION CLIENTE
INSERT INTO Direccion_Cliente VALUES (seq_direccion.NEXTVAL,1,'Piura','Av. Grau 105');
INSERT INTO Direccion_Cliente VALUES (seq_direccion.NEXTVAL,2,'Lima','Calle Los Olivos 22');
INSERT INTO Direccion_Cliente VALUES (seq_direccion.NEXTVAL,3,'Trujillo','Av. América 45');
INSERT INTO Direccion_Cliente VALUES (seq_direccion.NEXTVAL,4,'Arequipa','Jr. Cusco 67');
INSERT INTO Direccion_Cliente VALUES (seq_direccion.NEXTVAL,5,'Chiclayo','Calle Bolognesi 99');
-- PROVEEDOR
INSERT INTO Proveedor VALUES (seq_proveedor.NEXTVAL,'TechWorld','999999999','ventas@techworld.com');
INSERT INTO Proveedor VALUES (seq_proveedor.NEXTVAL,'CompuPlus','988888888','contacto@compuplus.com');
INSERT INTO Proveedor VALUES (seq_proveedor.NEXTVAL,'GadgetPro','977777777','ventas@gadgetpro.com');
INSERT INTO Proveedor VALUES (seq_proveedor.NEXTVAL,'DigitalStore','966666666','info@digitalstore.com');
INSERT INTO Proveedor VALUES (seq_proveedor.NEXTVAL,'MegaTech','955555555','ventas@megatech.com');
-- CATEGORIA
INSERT INTO Categoria_Producto VALUES (seq_categoria.NEXTVAL,'Laptops','Computadoras portátiles');
INSERT INTO Categoria_Producto VALUES (seq_categoria.NEXTVAL,'Smartphones','Teléfonos móviles');
INSERT INTO Categoria_Producto VALUES (seq_categoria.NEXTVAL,'Tablets','Dispositivos táctiles');
INSERT INTO Categoria_Producto VALUES (seq_categoria.NEXTVAL,'Accesorios','Periféricos y complementos');
INSERT INTO Categoria_Producto VALUES (seq_categoria.NEXTVAL,'Monitores','Pantallas de alta resolución');
-- PRODUCTO
INSERT INTO Producto VALUES (seq_producto.NEXTVAL,'HP Pavilion',3500,1,1);
INSERT INTO Producto VALUES (seq_producto.NEXTVAL,'iPhone 15',5200,2,2);
INSERT INTO Producto VALUES (seq_producto.NEXTVAL,'Samsung Galaxy Tab',2500,3,3);
INSERT INTO Producto VALUES (seq_producto.NEXTVAL,'Mouse Logitech',120,4,4);
INSERT INTO Producto VALUES (seq_producto.NEXTVAL,'Monitor LG 27"',1100,5,5);
-- INVENTARIO
INSERT INTO Inventario VALUES (seq_inventario.NEXTVAL,1,15);
INSERT INTO Inventario VALUES (seq_inventario.NEXTVAL,2,10);
INSERT INTO Inventario VALUES (seq_inventario.NEXTVAL,3,8);
INSERT INTO Inventario VALUES (seq_inventario.NEXTVAL,4,25);
INSERT INTO Inventario VALUES (seq_inventario.NEXTVAL,5,12);
-- PEDIDO
INSERT INTO Pedido VALUES (seq_pedido.NEXTVAL,1,2,SYSDATE,'Pendiente');
INSERT INTO Pedido VALUES (seq_pedido.NEXTVAL,2,2,SYSDATE,'Enviado');
INSERT INTO Pedido VALUES (seq_pedido.NEXTVAL,3,1,SYSDATE,'Completado');
INSERT INTO Pedido VALUES (seq_pedido.NEXTVAL,4,3,SYSDATE,'Pendiente');
INSERT INTO Pedido VALUES (seq_pedido.NEXTVAL,5,4,SYSDATE,'Enviado');
-- DETALLE PEDIDO
INSERT INTO Detalle_Pedido VALUES (seq_detalle.NEXTVAL,1,1,1,3500);
INSERT INTO Detalle_Pedido VALUES (seq_detalle.NEXTVAL,2,2,1,5200);
INSERT INTO Detalle_Pedido VALUES (seq_detalle.NEXTVAL,3,3,3,2500);
INSERT INTO Detalle_Pedido VALUES (seq_detalle.NEXTVAL,4,4,4,120);
INSERT INTO Detalle_Pedido VALUES (seq_detalle.NEXTVAL,5,5,5,1100);
-- FACTURA
INSERT INTO Factura VALUES (seq_factura.NEXTVAL,1,3500,SYSDATE);
INSERT INTO Factura VALUES (seq_factura.NEXTVAL,2,5200,SYSDATE);
INSERT INTO Factura VALUES (seq_factura.NEXTVAL,3,2500,SYSDATE);
INSERT INTO Factura VALUES (seq_factura.NEXTVAL,4,120,SYSDATE);
INSERT INTO Factura VALUES (seq_factura.NEXTVAL,5,1100,SYSDATE);
-- PAGO
INSERT INTO Pago VALUES (seq_pago.NEXTVAL,1,'Tarjeta',3500);
INSERT INTO Pago VALUES (seq_pago.NEXTVAL,2,'Efectivo',5200);
INSERT INTO Pago VALUES (seq_pago.NEXTVAL,3,'Transferencia',2500);
INSERT INTO Pago VALUES (seq_pago.NEXTVAL,4,'Tarjeta',120);
INSERT INTO Pago VALUES (seq_pago.NEXTVAL,5,'Yape',1100);
-- MÉTODO DE ENVÍO
INSERT INTO Metodo_Envio VALUES (seq_metodo_envio.NEXTVAL,'Courier Express',20);
INSERT INTO Metodo_Envio VALUES (seq_metodo_envio.NEXTVAL,'Recojo en tienda',0);
INSERT INTO Metodo_Envio VALUES (seq_metodo_envio.NEXTVAL,'Delivery estándar',10);
INSERT INTO Metodo_Envio VALUES (seq_metodo_envio.NEXTVAL,'Same Day',25);
INSERT INTO Metodo_Envio VALUES (seq_metodo_envio.NEXTVAL,'Internacional',50);
-- ENVÍO
INSERT INTO Envio VALUES (seq_envio.NEXTVAL,1,1,'En tránsito',SYSDATE);
INSERT INTO Envio VALUES (seq_envio.NEXTVAL,2,3,'Entregado',SYSDATE);
INSERT INTO Envio VALUES (seq_envio.NEXTVAL,3,2,'Pendiente',SYSDATE);
INSERT INTO Envio VALUES (seq_envio.NEXTVAL,4,1,'En tránsito',SYSDATE);
INSERT INTO Envio VALUES (seq_envio.NEXTVAL,5,4,'Entregado',SYSDATE);

-- CONSULTAS IMPORTANTES
-- 1. Productos más vendidos
SELECT p.nombre,SUM(d.cantidad) AS total_vendidos FROM Detalle_Pedido d JOIN Producto p ON d.id_producto=p.id_producto GROUP BY p.nombre ORDER BY total_vendidos DESC;
-- 2. Pedidos pendientes
SELECT id_pedido,estado,fecha_pedido FROM Pedido WHERE estado='Pendiente';
-- 3. Total de ventas por cliente
SELECT c.nombre,c.apellido,SUM(f.total) AS total_gastado FROM Cliente c JOIN Pedido p ON c.id_cliente=p.id_cliente JOIN Factura f ON p.id_pedido=f.id_pedido GROUP BY c.nombre,c.apellido ORDER BY total_gastado DESC;
-- 4. Inventario bajo (menos de 10 unidades)
SELECT p.nombre,i.cantidad_disponible FROM Inventario i JOIN Producto p ON i.id_producto=p.id_producto WHERE i.cantidad_disponible<10;
-- 5. Ventas por categoría
SELECT cat.nombre AS categoria,SUM(f.total) AS total_ventas FROM Factura f JOIN Pedido p ON f.id_pedido=p.id_pedido JOIN Detalle_Pedido d ON p.id_pedido=d.id_pedido JOIN Producto pr ON d.id_producto=pr.id_producto JOIN Categoria_Producto cat ON pr.id_categoria=cat.id_categoria GROUP BY cat.nombre ORDER BY total_ventas DESC;
