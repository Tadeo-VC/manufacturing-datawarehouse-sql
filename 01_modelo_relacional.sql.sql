
	CREATE SCHEMA FABRICA_SILLONES

	GO

	/*Provincia*/
	CREATE TABLE FABRICA_SILLONES.Provincia
	(
	 Provincia_Codigo bigint IDENTITY(1,1) ,
	 Provincia_Nombre nvarchar(255)
	);

	/*Localidad */
	CREATE TABLE FABRICA_SILLONES.Localidad
	(
		Localidad_Codigo bigint IDENTITY(1,1) ,
		Localidad_Provincia bigint,
		Localidad_Nombre nvarchar(255)
	)

	/*Direccion*/
	CREATE TABLE FABRICA_SILLONES.Direccion (
		Direccion_Codigo BIGINT IDENTITY(1,1),
		Direccion_Localidad BIGINT,
		Direccion_Nombre NVARCHAR(255)
	);

	/*Sucursal*/
	CREATE TABLE FABRICA_SILLONES.Sucursal (
		Sucursal_NroSucursal BIGINT NOT NULL,
		Sucursal_Direccion BIGINT ,
		Sucursal_Telefono NVARCHAR(255),
		Sucursal_Mail NVARCHAR(255)
	);
	/*Cliente*/
	CREATE TABLE FABRICA_SILLONES.Cliente (
		Cliente_Numero BIGINT IDENTITY(1,1),
		Cliente_Nombre NVARCHAR(255),
		Cliente_Apellido NVARCHAR(255),
		Cliente_Dni BIGINT,
		Cliente_Telefono NVARCHAR(255),
		Cliente_Mail NVARCHAR(255),
		Cliente_FechaNacimiento DATETIME2(6),
		Cliente_Direccion BIGINT
	);
	/*Proveedor*/
	CREATE TABLE FABRICA_SILLONES.Proveedor (
		Proveedor_Cuit NVARCHAR(255) NOT NULL,
		Proveedor_RazonSocial NVARCHAR(255),
		Proveedor_Telofono NVARCHAR(255),
		Proveedor_Mail NVARCHAR(255),
		Proveedor_Direccion BIGINT
	);

	/*Material*/
	CREATE TABLE FABRICA_SILLONES.Material (
		Material_Codigo BIGINT IDENTITY(1,1),
		Material_Nombre NVARCHAR(255),
		Material_Tipo NVARCHAR(255),
		Material_Descripcion NVARCHAR(255),
		Material_Precio DECIMAL(38,2)
	);
	/*Madera*/
	CREATE TABLE FABRICA_SILLONES.Madera (
		Madera_Codigo BIGINT IDENTITY(1,1),
		Madera_Color NVARCHAR(255),
		Madera_Dureza NVARCHAR(255)
	);
	/*Tela*/
	CREATE TABLE FABRICA_SILLONES.Tela (
		Tela_Codigo BIGINT IDENTITY(1,1),
		Tela_Color NVARCHAR(255),
		Tela_Textura NVARCHAR(255)
	);
	/*Relleno*/
	CREATE TABLE FABRICA_SILLONES.Relleno (
		Relleno_Codigo BIGINT IDENTITY(1,1),
		Relleno_Densidad DECIMAL(38,2)
	);

	/*Medidas*/
	CREATE TABLE FABRICA_SILLONES.Medidas (
		Medidas_Codigo BIGINT IDENTITY(1,1),
		Medida_Alto DECIMAL(18,2),
		Medida_Ancho DECIMAL(18,2),
		Medida_Profundidad DECIMAL(18,2),
		Medida_Precio DECIMAL(18,2)
	);

	/*Sillon_Modelo*/
	CREATE TABLE FABRICA_SILLONES.Sillon_Modelo (
		Sillon_Modelo_Codigo BIGINT NOT NULL,
		Sillon_Modelo NVARCHAR(255),
		Sillon_Modelo_Descripcion NVARCHAR(255),
		Sillon_Modelo_Precio DECIMAL(18,2)
	);	

	/*Sillon */
	CREATE TABLE FABRICA_SILLONES.Sillon (
		Sillon_Codigo BIGINT NOT NULL,
		Sillon_Medida_Codigo BIGINT,
		Sillon_Relleno_Codigo BIGINT,
		Sillon_Tela_Codigo BIGINT,
		Sillon_Madera_Codigo BIGINT,
		Sillon_Modelo_Codigo BIGINT
	);

	/*Pedido_Cancelacion*/
	CREATE TABLE FABRICA_SILLONES.Pedido_Cancelacion (
		Pedido_Cancelacion BIGINT IDENTITY(1,1) NOT NULL,
		Pedido_Cancelacion_Motivo NVARCHAR(255),
		Pedido_Cancelacion_Fecha DATETIME2(6)
	);

	/*Estados_De_Pedido*/
	CREATE TABLE FABRICA_SILLONES.Estados_De_Pedido (
		Estado_Codigo TINYINT IDENTITY(1,1) NOT NULL,
		Estado_Del_Envio NVARCHAR(31)
	);
	/*Pedido*/
	CREATE TABLE FABRICA_SILLONES.Pedido (
		Pedido_Numero DECIMAL(18,0) NOT NULL,
		Pedido_Sucursal BIGINT NOT NULL,
		Pedido_Cliente BIGINT,
		Pedido_Envio_Numero DECIMAL(18,0),
		Pedido_Cancelacion BIGINT,
		Pedido_Estado_Envio TINYINT,
		Pedido_Fecha DATETIME2(6),
		Pedido_Total DECIMAL(18,2)
	);
	/*Detalle_Del_Pedido*/
	CREATE TABLE FABRICA_SILLONES.Detalle_Del_Pedido (
		Detalle_Pedido_Numero DECIMAL(18,0) NOT NULL,
		Detalle_Pedido_Sucursal BIGINT NOT NULL,
		Detalle_Pedido_Sillon_Codigo BIGINT NOT NULL,
		Detalle_Pedido_Cantidad BIGINT,
		Detalle_Pedido_Precio DECIMAL(18,2),
		Detalle_Pedido_SubTotal DECIMAL(18,2)
	);
	/*Factura*/
	CREATE TABLE FABRICA_SILLONES.Factura (
		Factura_Numero BIGINT NOT NULL,
		Sucursal_NroSucursal BIGINT NOT NULL,
		Factura_Fecha DATETIME2(6),
		Factura_Total DECIMAL(38,2),
		Factura_Cliente BIGINT
	);

	/*Detalle_De_Factura*/
	CREATE TABLE FABRICA_SILLONES.Detalle_Factura (
		Detalle_Factura_Codigo BIGINT IDENTITY(1,1), 
		Detalle_Factura_Numero BIGINT NOT NULL,      
		Detalle_Factura_Sucursal BIGINT NOT NULL,    
		Detalle_Factura_Pedido DECIMAL(18,0) NOT NULL, 
		Detalle_Factura_Precio DECIMAL(18,2),
		Detalle_Factura_Cantidad DECIMAL(18,2),
		Detalle_Factura_Subtotal DECIMAL(18,2)
	);

	/*Envio*/
	CREATE TABLE FABRICA_SILLONES.Envio (
		Envio_Numero DECIMAL(18,0) NOT NULL,
		Envio_Factura BIGINT NOT NULL,
		Envio_Fecha_Programada DATETIME2(6),
		Envio_Fecha DATETIME2(6),
		Envio_ImporteTraslado DECIMAL(18,2),
		Envio_ImporteSubida DECIMAL(18,2),
		Envio_Total DECIMAL(18,2)
	);

	/*Compra*/
	CREATE TABLE FABRICA_SILLONES.Compra (
		Compra_Codigo DECIMAL(18,2) NOT NULL,
		Proveedor_Cuit NVARCHAR(255),
		Sucursal_NroSucursal BIGINT,
		Compra_Fecha DATETIME2(6),
		Compra_Total DECIMAL(18,2)
	);

	/*Detalle_Compra*/
	CREATE TABLE FABRICA_SILLONES.Detalle_Compra (
		Detalle_Compra_Codigo DECIMAL(18,2) NOT NULL,
		Material_Codigo BIGINT NOT NULL,
		Detalle_Compra_SubTotal DECIMAL(18,2),
		Detalle_Compra_Cantidad DECIMAL(18,0),
		Detalle_Compra_Precio DECIMAL(18,2)
	);

	GO
	
	/*Agregamos Primary Keys de las tablas*/
	ALTER TABLE FABRICA_SILLONES.Provincia ADD CONSTRAINT PK_Provincia_Codigo PRIMARY KEY(Provincia_Codigo)

	ALTER TABLE FABRICA_SILLONES.Localidad ADD CONSTRAINT PK_Localidad_Codigo PRIMARY KEY(Localidad_Codigo)

	ALTER TABLE FABRICA_SILLONES.Direccion ADD CONSTRAINT PK_Direccion_Codigo PRIMARY KEY(Direccion_Codigo)

	ALTER TABLE FABRICA_SILLONES.Sucursal ADD CONSTRAINT PK_Sucursal_NroSucursal PRIMARY KEY(Sucursal_NroSucursal)

	ALTER TABLE FABRICA_SILLONES.Cliente ADD CONSTRAINT PK_Cliente_Numero PRIMARY KEY(Cliente_Numero)

	ALTER TABLE FABRICA_SILLONES.Proveedor ADD CONSTRAINT PK_Proveedor_CUIT PRIMARY KEY(Proveedor_Cuit)

	ALTER TABLE FABRICA_SILLONES.Material ADD CONSTRAINT PK_Material_Codigo PRIMARY KEY(Material_Codigo)

	ALTER TABLE FABRICA_SILLONES.Madera ADD CONSTRAINT PK_Madera_Codigo PRIMARY KEY(Madera_Codigo)

	ALTER TABLE FABRICA_SILLONES.Tela ADD CONSTRAINT PK_Tela_Codigo PRIMARY KEY(Tela_Codigo)

	ALTER TABLE FABRICA_SILLONES.Relleno ADD CONSTRAINT PK_Relleno_Codigo PRIMARY KEY(Relleno_Codigo)

	ALTER TABLE FABRICA_SILLONES.Medidas ADD CONSTRAINT PK_Medidas_Codigo PRIMARY KEY(Medidas_Codigo)

	ALTER TABLE FABRICA_SILLONES.Sillon_Modelo ADD CONSTRAINT PK_Sillon_Modelo_Codigo PRIMARY KEY(Sillon_Modelo_Codigo)

	ALTER TABLE FABRICA_SILLONES.Sillon ADD CONSTRAINT PK_Sillon_Codigo PRIMARY KEY(Sillon_Codigo)

	ALTER TABLE FABRICA_SILLONES.Pedido_Cancelacion ADD CONSTRAINT PK_Pedido_Cancelacion PRIMARY KEY(Pedido_Cancelacion)

	ALTER TABLE FABRICA_SILLONES.Pedido ADD CONSTRAINT PK_Pedido_Numero PRIMARY KEY(Pedido_Numero,Pedido_Sucursal)

	ALTER TABLE FABRICA_SILLONES.Detalle_Del_Pedido ADD CONSTRAINT PK_Detalle_Pedido_Numero 
	PRIMARY KEY(Detalle_Pedido_Numero,Detalle_Pedido_Sucursal,Detalle_Pedido_Sillon_Codigo)

	ALTER TABLE FABRICA_SILLONES.Factura ADD CONSTRAINT PK_Factura_Numero PRIMARY KEY(Factura_Numero, Sucursal_NroSucursal)

	ALTER TABLE FABRICA_SILLONES.Detalle_Factura
	ADD CONSTRAINT PK_Detalle_Factura_Codigo PRIMARY KEY (Detalle_Factura_Codigo);

	ALTER TABLE FABRICA_SILLONES.Envio ADD CONSTRAINT PK_Envio_Numero PRIMARY KEY(Envio_Numero,Envio_Factura)

	ALTER TABLE FABRICA_SILLONES.Compra ADD CONSTRAINT PK_Compra_Codigo PRIMARY KEY(Compra_Codigo)

	ALTER TABLE FABRICA_SILLONES.Detalle_Compra ADD CONSTRAINT PK_Detalle_Compra_Codigo PRIMARY KEY(Detalle_Compra_Codigo,Material_Codigo)

	ALTER TABLE FABRICA_SILLONES.Estados_De_Pedido ADD CONSTRAINT PK_Estado_Codigo  PRIMARY KEY(Estado_Codigo)

	/*Agregamos Foreing Keys de las tablas*/
	/*Localidad*/
	ALTER TABLE FABRICA_SILLONES.Localidad
	ADD CONSTRAINT  FK_Localidad_Provincia
	FOREIGN KEY (Localidad_Provincia) REFERENCES FABRICA_SILLONES.Provincia(Provincia_Codigo)

	/*Direccion*/
	ALTER TABLE FABRICA_SILLONES.Direccion
	ADD CONSTRAINT FK_Direccion_Localidad
	FOREIGN KEY (Direccion_Localidad) REFERENCES FABRICA_SILLONES.Localidad(Localidad_Codigo)

	/*Proveedor*/
	ALTER TABLE FABRICA_SILLONES.Proveedor
	ADD CONSTRAINT FK_Proveedor_Direccion
	FOREIGN KEY (Proveedor_Direccion) REFERENCES FABRICA_SILLONES.Direccion(Direccion_Codigo)

	/*Cliente*/
	ALTER TABLE FABRICA_SILLONES.Cliente
	ADD CONSTRAINT FK_Cliente_Direccion
	FOREIGN KEY (Cliente_Direccion) REFERENCES FABRICA_SILLONES.Direccion(Direccion_Codigo)

	/*Sucursal*/
	ALTER TABLE FABRICA_SILLONES.Sucursal
	ADD CONSTRAINT FK_Sucursal_Direccion
	FOREIGN KEY (Sucursal_Direccion) REFERENCES FABRICA_SILLONES.Direccion(Direccion_Codigo)

	/*Compra*/
	ALTER TABLE FABRICA_SILLONES.Compra
	ADD CONSTRAINT FK_Compra_Proveedor
	FOREIGN KEY (Proveedor_Cuit) REFERENCES FABRICA_SILLONES.Proveedor(Proveedor_Cuit)

	ALTER TABLE FABRICA_SILLONES.Compra
	ADD CONSTRAINT FK_Compra_Sucursal
	FOREIGN KEY (Sucursal_NroSucursal) REFERENCES FABRICA_SILLONES.Sucursal(Sucursal_NroSucursal)

	/*Detalle_Compra*/
	ALTER TABLE FABRICA_SILLONES.Detalle_Compra
	ADD CONSTRAINT FK_DetalleCompra_Compra
	FOREIGN KEY (Detalle_Compra_Codigo) REFERENCES FABRICA_SILLONES.Compra(Compra_Codigo)

	ALTER TABLE FABRICA_SILLONES.Detalle_Compra
	ADD CONSTRAINT FK_DetalleCompra_Material
	FOREIGN KEY (Material_Codigo) REFERENCES FABRICA_SILLONES.Material(Material_Codigo)

	/*Tela*/
	ALTER TABLE FABRICA_SILLONES.Tela
	ADD CONSTRAINT FK_Tela_Material
	FOREIGN KEY (Tela_Codigo) REFERENCES FABRICA_SILLONES.Material(Material_Codigo)

	/*Relleno*/
	ALTER TABLE FABRICA_SILLONES.Relleno
	ADD CONSTRAINT FK_Relleno_Material
	FOREIGN KEY (Relleno_Codigo) REFERENCES FABRICA_SILLONES.Material(Material_Codigo)

	/*Madera*/
	ALTER TABLE FABRICA_SILLONES.Madera
	ADD CONSTRAINT FK_Madera_Material
	FOREIGN KEY (Madera_Codigo) REFERENCES FABRICA_SILLONES.Material(Material_Codigo)

	/*Sillon */
	ALTER TABLE FABRICA_SILLONES.Sillon
	ADD CONSTRAINT FK_Sillon_Medida
	FOREIGN KEY (Sillon_Medida_Codigo) REFERENCES FABRICA_SILLONES.Medidas(Medidas_Codigo)

	ALTER TABLE FABRICA_SILLONES.Sillon
	ADD CONSTRAINT FK_Sillon_Madera
	FOREIGN KEY (Sillon_Madera_Codigo) REFERENCES FABRICA_SILLONES.Madera(Madera_Codigo)

	ALTER TABLE FABRICA_SILLONES.Sillon
	ADD CONSTRAINT FK_Sillon_Relleno
	FOREIGN KEY (Sillon_Relleno_Codigo) REFERENCES FABRICA_SILLONES.Relleno(Relleno_Codigo)

	ALTER TABLE FABRICA_SILLONES.Sillon
	ADD CONSTRAINT FK_Sillon_Tela
	FOREIGN KEY (Sillon_Tela_Codigo) REFERENCES FABRICA_SILLONES.Tela(Tela_Codigo)

	ALTER TABLE FABRICA_SILLONES.Sillon
	ADD CONSTRAINT FK_Sillon_Sillon_Modelo
	FOREIGN KEY (Sillon_Modelo_Codigo) REFERENCES FABRICA_SILLONES.Sillon_Modelo(Sillon_Modelo_Codigo)

	/*Pedido*/

	ALTER TABLE FABRICA_SILLONES.Pedido
	ADD CONSTRAINT FK_Pedido_Sucursal
	FOREIGN KEY (Pedido_Sucursal) REFERENCES FABRICA_SILLONES.Sucursal(Sucursal_NroSucursal)

	ALTER TABLE FABRICA_SILLONES.Pedido
	ADD CONSTRAINT FK_Pedido_Pedido_Cancelacion
	FOREIGN KEY (Pedido_Cancelacion) REFERENCES FABRICA_SILLONES.Pedido_Cancelacion(Pedido_Cancelacion)

	ALTER TABLE FABRICA_SILLONES.Pedido
	ADD CONSTRAINT FK_Pedido_Estados_De_Pedido
	FOREIGN KEY (Pedido_Estado_Envio) REFERENCES FABRICA_SILLONES.Estados_De_Pedido(Estado_Codigo) 

	ALTER TABLE FABRICA_SILLONES.Pedido
	ADD CONSTRAINT FK_Pedido_Cliente
	FOREIGN KEY (Pedido_Cliente) REFERENCES FABRICA_SILLONES.Cliente(Cliente_Numero)

	/*
	ALTER TABLE FABRICA_SILLONES.Pedido
	ADD CONSTRAINT FK_Pedido_Envio_Envio_Numero
	FOREIGN KEY (Pedido_Envio_Numero) REFERENCES FABRICA_SILLONES.Envio(Envio_Numero) /*ERROR*/
	*/

	/*Detalle_Pedido*/
	ALTER TABLE FABRICA_SILLONES.Detalle_Del_Pedido
	ADD CONSTRAINT FK_Detalle_Del_Pedido_Sillon
	FOREIGN KEY (Detalle_Pedido_Sillon_Codigo) REFERENCES FABRICA_SILLONES.Sillon(Sillon_Codigo)

	ALTER TABLE FABRICA_SILLONES.Detalle_Del_Pedido
	ADD CONSTRAINT FK_Detalle_Del_Pedido_Sucursal
	FOREIGN KEY (Detalle_Pedido_Sucursal) REFERENCES FABRICA_SILLONES.Sucursal(Sucursal_NroSucursal)

	ALTER TABLE FABRICA_SILLONES.Detalle_Del_Pedido
	ADD CONSTRAINT FK_Detalle_Del_Pedido_Pedido
	FOREIGN KEY (Detalle_Pedido_Numero,Detalle_Pedido_Sucursal) REFERENCES FABRICA_SILLONES.Pedido(Pedido_Numero,Pedido_Sucursal) 

	/*Factura*/
	ALTER TABLE FABRICA_SILLONES.Factura
	ADD CONSTRAINT FK_Factura_Sucursal
	FOREIGN KEY (Sucursal_NroSucursal) REFERENCES FABRICA_SILLONES.Sucursal(Sucursal_NroSucursal)

	/*
	ALTER TABLE FABRICA_SILLONES.Factura
	ADD CONSTRAINT FK_Factura_Envio
	FOREIGN KEY (Factura_Numero) REFERENCES FABRICA_SILLONES.Envio(Envio_Factura) /*ERROR*/
	*/

	ALTER TABLE FABRICA_SILLONES.Factura
	ADD CONSTRAINT FK_Factura_Cliente
	FOREIGN KEY (Factura_Cliente) REFERENCES FABRICA_SILLONES.Cliente(Cliente_Numero)

	/*Detalle_Factura*/
	ALTER TABLE FABRICA_SILLONES.Detalle_Factura
	ADD CONSTRAINT FK_Detalle_Factura_Factura
	FOREIGN KEY (Detalle_Factura_Numero, Detalle_Factura_Sucursal)
	REFERENCES FABRICA_SILLONES.Factura(Factura_Numero, Sucursal_NroSucursal);

	GO

/*LLENADO  LAS TABLAS */

	--MATERIAL
	INSERT FABRICA_SILLONES.Material ( Material_Nombre, Material_Tipo, Material_Descripcion, Material_Precio)
		select distinct Material_Nombre, Material_Tipo, Material_Descripcion, Material_Precio from gd_esquema.Maestra
		where Material_Nombre is not null and Material_Tipo is not null and Material_Descripcion is not null and Material_Precio is not null

	--TELA
	INSERT FABRICA_SILLONES.Tela (Tela_Color, Tela_Textura)
		select distinct Tela_Color, Tela_Textura from gd_esquema.Maestra m
		join FABRICA_SILLONES.Material m1 on m1.Material_Nombre = m.Material_Nombre
		where Tela_Color is not null and Tela_Textura is not null

	--MADERA
	INSERT FABRICA_SILLONES.Madera (Madera_Color, Madera_Dureza)
		select distinct Madera_Color, Madera_Dureza from gd_esquema.Maestra m
		join FABRICA_SILLONES.Material m1 on m1.Material_Nombre = m.Material_Nombre
		where Madera_Color is not null and Madera_Dureza is not null

	--RELLENO
	INSERT FABRICA_SILLONES.Relleno (Relleno_Densidad)
		select distinct Relleno_Densidad from gd_esquema.Maestra m
		join FABRICA_SILLONES.Material m1 on m1.Material_Nombre = m.Material_Nombre
		where Relleno_Densidad is not null
	
	--PROVINCIA
	INSERT FABRICA_SILLONES.Provincia (Provincia_Nombre)
		(select distinct Sucursal_Provincia from gd_esquema.Maestra
		where Sucursal_Provincia is not null)
		union
		(select distinct Proveedor_Provincia from gd_esquema.Maestra
		where Proveedor_Provincia is not null)
		union 
		(select distinct Cliente_Provincia from gd_esquema.Maestra
		where Cliente_Provincia is not null)

   --LOCALIDAD
	INSERT FABRICA_SILLONES.Localidad (Localidad_Nombre, Localidad_Provincia)
		(select distinct Sucursal_Localidad,Provincia_Codigo from gd_esquema.Maestra
		join FABRICA_SILLONES.Provincia on Provincia_Nombre = Sucursal_Provincia
		where Sucursal_Localidad is not null)
		union	
		(select distinct Proveedor_Localidad,Provincia_Codigo from gd_esquema.Maestra
		join FABRICA_SILLONES.Provincia on Provincia_Nombre = Proveedor_Provincia
		where Proveedor_Localidad is not null)
		union 
		(select distinct Cliente_Localidad,Provincia_Codigo from gd_esquema.Maestra
		join FABRICA_SILLONES.Provincia on Provincia_Nombre = Cliente_Provincia
		where Cliente_Localidad is not null)

	--DIRECCION
	INSERT FABRICA_SILLONES.Direccion (Direccion_Nombre, Direccion_Localidad)
        (select distinct Sucursal_Direccion, Localidad_Codigo from gd_esquema.Maestra
        join FABRICA_SILLONES.Provincia on Sucursal_Provincia = Provincia_Nombre 
        join FABRICA_SILLONES.Localidad on Localidad_Nombre = Sucursal_Localidad and Localidad_Provincia = Provincia_Codigo
        where Sucursal_Localidad is not null)
        union
        (select distinct Proveedor_Direccion, Localidad_Codigo from gd_esquema.Maestra
        join FABRICA_SILLONES.Provincia on Proveedor_Provincia = Provincia_Nombre 
        join FABRICA_SILLONES.Localidad on Localidad_Nombre = Proveedor_Localidad and Localidad_Provincia = Provincia_Codigo
        where Proveedor_Localidad is not null)
        union 
        (select distinct Cliente_Direccion, Localidad_Codigo from gd_esquema.Maestra
        join FABRICA_SILLONES.Provincia on Cliente_Provincia = Provincia_Nombre 
        join FABRICA_SILLONES.Localidad on Localidad_Nombre = Cliente_Localidad and Localidad_Provincia = Provincia_Codigo
        where Cliente_Localidad is not null)

	--SUCURSAL 
	INSERT FABRICA_SILLONES.Sucursal (Sucursal_NroSucursal, Sucursal_Direccion, Sucursal_Telefono, Sucursal_Mail)
        select distinct Sucursal_NroSucursal, Direccion_Codigo, Sucursal_Telefono, Sucursal_Mail from gd_esquema.Maestra
        join FABRICA_SILLONES.Provincia on Sucursal_Provincia = Provincia_Nombre
        join FABRICA_SILLONES.Localidad on Sucursal_Localidad = Localidad_Nombre and Localidad_Provincia = Provincia_Codigo
        join FABRICA_SILLONES.Direccion on Sucursal_Direccion = Direccion_Nombre and Direccion_Localidad = Localidad_Codigo
        where Sucursal_NroSucursal is not null 

	--PROVEEDOR 
	INSERT FABRICA_SILLONES.Proveedor (Proveedor_Cuit, Proveedor_Direccion, Proveedor_RazonSocial, Proveedor_Telofono, Proveedor_Mail)
		select distinct Proveedor_Cuit, Direccion_Codigo, Proveedor_RazonSocial, Proveedor_Telefono, Proveedor_Mail from gd_esquema.Maestra
		left join FABRICA_SILLONES.Provincia on Proveedor_Provincia = Provincia_Nombre
		left join FABRICA_SILLONES.Localidad on Proveedor_Localidad = Localidad_Nombre and Localidad_Provincia = Provincia_Codigo
		left join FABRICA_SILLONES.Direccion on Proveedor_Direccion = Direccion_Nombre and Direccion_Localidad = Localidad_Codigo
		where Proveedor_Cuit is not null 

	--COMPRA 
	INSERT FABRICA_SILLONES.Compra (Compra_Codigo, Proveedor_Cuit, Sucursal_NroSucursal, Compra_Fecha, Compra_Total)
		select distinct Compra_Numero, Proveedor_Cuit, Sucursal_NroSucursal, Compra_Fecha, Compra_Total from gd_esquema.Maestra
		where Compra_Numero is not null  

	--DETALLE COMPRA
	INSERT FABRICA_SILLONES.Detalle_Compra (Detalle_Compra_Codigo, Material_Codigo, Detalle_Compra_SubTotal, Detalle_Compra_Cantidad, Detalle_Compra_Precio)
		select distinct Compra_Numero, Material_Codigo, Detalle_Compra_SubTotal, Detalle_Compra_Cantidad, Detalle_Compra_Precio from gd_esquema.Maestra m
		join FABRICA_SILLONES.Material m1 on m1.Material_Nombre = m.Material_Nombre and m1.Material_Tipo = m.Material_Tipo
		where Compra_Numero is not null 

	--MEDIDAS 
	INSERT FABRICA_SILLONES.Medidas (Medida_Alto, Medida_Ancho, Medida_Profundidad, Medida_Precio)
		select distinct Sillon_Medida_Alto, Sillon_Medida_Ancho, Sillon_Medida_Profundidad, Sillon_Medida_Precio from gd_esquema.Maestra 
		where Sillon_Medida_Alto is not null and Sillon_Medida_Ancho is not null and Sillon_Medida_Profundidad is not null and Sillon_Medida_Precio is not null

	--SILLON MODELO
	INSERT FABRICA_SILLONES.Sillon_Modelo (Sillon_Modelo_Codigo, Sillon_Modelo, Sillon_Modelo_Descripcion, Sillon_Modelo_Precio)
		select distinct Sillon_Modelo_Codigo, Sillon_Modelo, Sillon_Modelo_Descripcion, Sillon_Modelo_Precio from gd_esquema.Maestra
		where Sillon_Modelo_Codigo is not null 

	--SILLON
	INSERT FABRICA_SILLONES.Sillon(Sillon_Codigo, Sillon_Medida_Codigo, Sillon_Relleno_Codigo, Sillon_Tela_Codigo, Sillon_Madera_Codigo, Sillon_Modelo_Codigo)
		select distinct o.Sillon_Codigo, 
		(select top 1 me.Medidas_Codigo from gd_esquema.Maestra o1
		 left join FABRICA_SILLONES.Medidas me on me.Medida_Alto = o1.Sillon_Medida_Alto AND me.Medida_Ancho = o1.Sillon_Medida_Ancho AND me.Medida_Profundidad = o1.Sillon_Medida_Profundidad AND me.Medida_Precio = o1.Sillon_Medida_Precio
		 where o1.Sillon_Codigo = o.Sillon_Codigo
		 order by me.Medidas_Codigo desc
		) as Sillon_Medida_Codigo, 
		(select top 1 r.Relleno_Codigo from gd_esquema.Maestra o2
		 left join FABRICA_SILLONES.Relleno r on r.Relleno_Densidad = o2.Relleno_Densidad
		 where o2.Sillon_Codigo = o.Sillon_Codigo
		 order by r.Relleno_Codigo desc
		) as Sillon_Relleno_Codigo,
		(select top 1 t.Tela_Codigo from gd_esquema.Maestra o3
		 left join FABRICA_SILLONES.Tela t on t.Tela_Color = o3.Tela_Color AND t.Tela_Textura = o3.Tela_Textura 
		 where o3.Sillon_Codigo = o.Sillon_Codigo
		 order by t.Tela_Codigo desc
		) as Sillon_Tela_Codigo,
		(select top 1 ma.Madera_Codigo from gd_esquema.Maestra o4
		 left join FABRICA_SILLONES.Madera ma on ma.Madera_Color = o4.Madera_Color AND ma.Madera_Dureza = o4.Madera_Dureza
		 where o4.Sillon_Codigo = o.Sillon_Codigo
		 order by ma.Madera_Codigo desc
		) as Sillon_Madera_Codigo,
		(select top 1 Sillon_Modelo_Codigo from gd_esquema.Maestra
		where Sillon_Codigo = o.Sillon_Codigo
		order by 1 desc) as Sillon_Modelo_Codigo
		from gd_esquema.Maestra o
		left join FABRICA_SILLONES.Sillon_Modelo sm on sm.Sillon_Modelo_Codigo = o.Sillon_Modelo AND sm.Sillon_Modelo_Descripcion = o.Sillon_Modelo_Descripcion AND sm.Sillon_Modelo_Precio = o.Sillon_Modelo_Precio
		where o.Sillon_Codigo is not null	

	--Pedido_Cancelacion 
    INSERT FABRICA_SILLONES.Pedido_Cancelacion (Pedido_Cancelacion_Motivo, Pedido_Cancelacion_Fecha)
		select Pedido_Cancelacion_Motivo, Pedido_Cancelacion_Fecha from gd_esquema.Maestra
		where Pedido_Cancelacion_Fecha is not null and Pedido_Cancelacion_Motivo is not null

	--Estados de pedido 
    INSERT FABRICA_SILLONES.Estados_De_Pedido (Estado_Del_Envio)
		select distinct Pedido_Estado from gd_esquema.Maestra
		where Pedido_Estado is not null

	INSERT FABRICA_SILLONES.Estados_De_Pedido (Estado_Del_Envio)
    VALUES ('PENDIENTE')

	--Envio
    INSERT FABRICA_SILLONES.Envio (Envio_Numero, Envio_Factura, Envio_Fecha_Programada, Envio_Fecha, Envio_ImporteTraslado, Envio_ImporteSubida, Envio_Total) --EN EL CREATE ESTA TRASLADADO
        select distinct Envio_Numero, Factura_Numero, Envio_Fecha_Programada, Envio_Fecha, Envio_ImporteTraslado, Envio_ImporteSubida, Envio_Total from gd_esquema.Maestra
        where Envio_Numero is not null

	--CLIENTE
	INSERT FABRICA_SILLONES.Cliente ( Cliente_Direccion, Cliente_Mail, Cliente_FechaNacimiento, Cliente_Telefono, Cliente_Dni, Cliente_Nombre, Cliente_Apellido)
        select distinct  Direccion_Codigo, Cliente_Mail, Cliente_FechaNacimiento, Cliente_Telefono, Cliente_Dni, Cliente_Nombre, Cliente_Apellido from gd_esquema.Maestra
        join FABRICA_SILLONES.Provincia on Cliente_Provincia = Provincia_Nombre
        join FABRICA_SILLONES.Localidad on Cliente_Localidad = Localidad_Nombre and Localidad_Provincia = Provincia_Codigo
        join FABRICA_SILLONES.Direccion on Cliente_Direccion = Direccion_Nombre and Direccion_Localidad = Localidad_Codigo    

	--FACTURA
   INSERT FABRICA_SILLONES.Factura (Factura_Numero, Sucursal_NroSucursal, Factura_Fecha, Factura_Total, Factura_Cliente)
        select distinct Factura_Numero, Sucursal_NroSucursal, Factura_Fecha, Factura_Total, Cliente_Numero from gd_esquema.Maestra m
        join FABRICA_SILLONES.Cliente c on c.Cliente_Dni = m.Cliente_Dni and c.Cliente_Nombre = m.Cliente_Nombre and c.Cliente_Apellido = m.Cliente_Apellido
        where Factura_Numero is not null and Sucursal_NroSucursal is not null;
	
	--PEDIDO 
	INSERT FABRICA_SILLONES.Pedido (Pedido_Numero, Pedido_Sucursal, Pedido_Cliente, Pedido_Envio_Numero, Pedido_Cancelacion, Pedido_Estado_Envio, Pedido_Fecha, Pedido_Total)
		(select distinct m.Pedido_Numero, 
		m.Sucursal_NroSucursal, 
		c.Cliente_Numero,
		m.Envio_Numero, 
		(select distinct top 1 pc.Pedido_Cancelacion from gd_esquema.Maestra m1
		 left join FABRICA_SILLONES.Pedido_Cancelacion pc on pc.Pedido_Cancelacion_Fecha = m1.Pedido_Cancelacion_Fecha AND pc.Pedido_Cancelacion_Motivo = m1.Pedido_Cancelacion_Motivo
		 where m1.Pedido_Numero = m.Pedido_Numero
		 order by pc.Pedido_Cancelacion desc
		) as Pedido_Cancelacion, 
		pe.Estado_Codigo, 
		m.Pedido_Fecha, 
		m.Pedido_Total 
		from gd_esquema.Maestra m
		join FABRICA_SILLONES.Cliente c on c.Cliente_Dni = m.Cliente_Dni AND c.Cliente_Nombre = m.Cliente_Nombre AND c.Cliente_Apellido = m.Cliente_Apellido
 		join FABRICA_SILLONES.Estados_De_Pedido pe on m.Pedido_Estado = pe.Estado_Del_Envio
		where m.Pedido_Numero is not null AND m.Sucursal_NroSucursal IS NOT NULL
	   ) union ( -- la diferencia es que el segundo select toma los que tienen pedido_estado null y les asigna pendiente
	    select distinct m.Pedido_Numero, 
		m.Sucursal_NroSucursal, 
		c.Cliente_Numero,
		m.Envio_Numero, 
		(select distinct top 1 pc.Pedido_Cancelacion from gd_esquema.Maestra m1
		 left join FABRICA_SILLONES.Pedido_Cancelacion pc on pc.Pedido_Cancelacion_Fecha = m1.Pedido_Cancelacion_Fecha AND pc.Pedido_Cancelacion_Motivo = m1.Pedido_Cancelacion_Motivo
		 where m1.Pedido_Numero = m.Pedido_Numero
		 order by pc.Pedido_Cancelacion desc
		) as Pedido_Cancelacion, 
		(select pe.Estado_Codigo from FABRICA_SILLONES.Estados_De_Pedido pe
		 where pe.Estado_Del_Envio = 'PENDIENTE') as Pedido_Estado_Envio, 
		m.Pedido_Fecha, 
		m.Pedido_Total 
		from gd_esquema.Maestra m
		join FABRICA_SILLONES.Cliente c on c.Cliente_Dni = m.Cliente_Dni AND c.Cliente_Nombre = m.Cliente_Nombre AND c.Cliente_Apellido = m.Cliente_Apellido
		where m.Pedido_Numero is not null AND m.Sucursal_NroSucursal IS NOT NULL and m.Pedido_Estado is null)

	--DETALLE PEDIDO
	INSERT FABRICA_SILLONES.Detalle_Del_Pedido (Detalle_Pedido_Numero, Detalle_Pedido_Sucursal, Detalle_Pedido_Sillon_Codigo, Detalle_Pedido_Cantidad,Detalle_Pedido_Precio, Detalle_Pedido_SubTotal)
		select distinct m.Pedido_Numero, m.Sucursal_NroSucursal, m.Sillon_Codigo, m.Detalle_Pedido_Cantidad, m.Detalle_Pedido_Precio, m.Detalle_Pedido_SubTotal from gd_esquema.Maestra m
		where m.Pedido_Numero is not null and m.Sucursal_NroSucursal is not null and m.Sillon_Codigo is not null

	--DETALLE FACTURA 
	INSERT FABRICA_SILLONES.Detalle_Factura (
	    Detalle_Factura_Numero,
	    Detalle_Factura_Sucursal,
	    Detalle_Factura_Pedido,
	    Detalle_Factura_Precio,
	    Detalle_Factura_Cantidad,
	    Detalle_Factura_Subtotal
	)
	SELECT
	    m.Factura_Numero,
	    m.Sucursal_NroSucursal,
	    m.Pedido_Numero,
	    m.Detalle_Factura_Precio,
	    m.Detalle_Factura_Cantidad,
	    m.Detalle_Factura_Subtotal
	FROM gd_esquema.Maestra m
	WHERE
	    m.Factura_Numero IS NOT NULL
	    AND m.Sucursal_NroSucursal IS NOT NULL
	    AND m.Pedido_Numero IS NOT NULL
	    AND EXISTS (
	        SELECT 1
	        FROM FABRICA_SILLONES.Factura f
	        WHERE f.Factura_Numero = m.Factura_Numero
	          AND f.Sucursal_NroSucursal = m.Sucursal_NroSucursal
	    )
	    AND EXISTS (
	        SELECT 1
	        FROM FABRICA_SILLONES.Pedido p
	        WHERE p.Pedido_Numero = m.Pedido_Numero
	          AND p.Pedido_Sucursal = m.Sucursal_NroSucursal
	    );
