

	/* CREACION DIMENSIONES */

	-- Material
	CREATE TABLE FABRICA_SILLONES.BI_Material (
	    Material_Codigo BIGINT IDENTITY(1,1),
	    Material_Nombre NVARCHAR(255),
	    Material_Tipo NVARCHAR(255),
	    Material_Descripcion NVARCHAR(255),
	    Material_Precio DECIMAL(38,2)
	)
	
	-- Estados de pedido
	CREATE TABLE FABRICA_SILLONES.BI_Estados_De_Pedido (
	    Estado_Codigo TINYINT IDENTITY(1,1) NOT NULL,
	    Estado_Del_Envio NVARCHAR(31)
	)

	-- Turno
	CREATE TABLE FABRICA_SILLONES.BI_Turno (
	    IDTurno BIGINT NOT NULL,
	    horaInicio TIME,
	    horaFIN TIME
	)
	
	-- Tiempo
	CREATE TABLE FABRICA_SILLONES.BI_Tiempo (
	    IDTiempo BIGINT NOT NULL,
	    tiempo_mes TINYINT,
	    tiempo_cuatrimestre TINYINT,
	    tiempo_anio BIGINT
	)

	-- Ubicacion
	CREATE TABLE FABRICA_SILLONES.BI_Ubicacion (
	    IDUbicacion BIGINT IDENTITY(1,1) NOT NULL,
	    Direccion_Nombre NVARCHAR(255),
	    Localidad_Nombre NVARCHAR(255),
	    Provincia_Nombre NVARCHAR(255)
	)

	-- Sucursal
	CREATE TABLE FABRICA_SILLONES.BI_Sucursal (
	    Sucursal_NroSucursal BIGINT NOT NULL,
	    Sucursal_Telefono NVARCHAR(255),
	    Sucursal_Mail NVARCHAR(255)
	)
	-- Sillon Modelo
	CREATE TABLE FABRICA_SILLONES.BI_Sillon_Modelo (
	    Sillon_Modelo_Codigo BIGINT NOT NULL,
	    Sillon_Modelo NVARCHAR(255),
	    Sillon_Modelo_Descripcion NVARCHAR(255),
	    Sillon_Modelo_Precio DECIMAL(18,2)
	)
	
	-- Rango Etario
	CREATE TABLE FABRICA_SILLONES.BI_Rango_Etario_Clientes (
	    IDRango BIGINT NOT NULL,
	    Edad_Maxima BIGINT,
	    Edad_Minima BIGINT
	)

	/* CREACION HECHOS */

	-- Compra
	CREATE TABLE FABRICA_SILLONES.BI_Hechos_Compra(
		IDSucursal BIGINT NOT NULL,
		IDTiempo BIGINT NOT NULL,
		IDMaterial BIGINT NOT NULL,
		Importe_Total BIGINT,
		Importe_Promedio BIGINT,
		Cantidad_De_Unidades BIGINT
	)
	
	-- Env�o
    CREATE TABLE FABRICA_SILLONES.BI_Hechos_Envio (
        IDTiempo BIGINT NOT NULL,
        IDUbicacion BIGINT NOT NULL,
        Costo_Promedio BIGINT,
        Promedio_Tiempo BIGINT,
        Envios_Cumplidos BIGINT,
        Total_De_Envios BIGINT
    )
	
	-- Pedido
	CREATE TABLE FABRICA_SILLONES.BI_Hechos_Pedido(
		IDTiempo BIGINT NOT NULL,
		IDTurno  BIGINT NOT NULL,
		IDSucursal BIGINT NOT NULL,
		IDEstado_Pedido TINYINT NOT NULL,
		Cantidad_De_Pedidos BIGINT
	)
	
	-- Ventas
	CREATE TABLE FABRICA_SILLONES.BI_Hechos_Ventas (
		IDModelo BIGINT NOT NULL,
		IDUbicacion BIGINT NOT NULL,
		IDSucursal BIGINT NOT NULL,
		IDRangoEtario BIGINT NOT NULL,
		IDTiempo BIGINT NOT NULL,
		Unidades_Vendidas BIGINT,
		Total_Facturado BIGINT
	)

	-- Hechos Fabricacion
	create table FABRICA_SILLONES.BI_Hechos_Fabricacion (	
		IDSucursal BIGINT NOT NULL,
		IDTiempo BIGINT NOT NULL,
		Tiempo_Promedio_Fabricacion BIGINT,
	)
	
	/* PK'S DIMENSIONES */

	ALTER TABLE FABRICA_SILLONES.BI_Material ADD CONSTRAINT PK_BIMaterial_Codigo PRIMARY KEY(Material_Codigo)
	ALTER TABLE FABRICA_SILLONES.BI_Estados_De_Pedido ADD CONSTRAINT PK_BIEstados_Pedido PRIMARY KEY(Estado_Codigo)
	ALTER TABLE FABRICA_SILLONES.BI_Turno ADD CONSTRAINT PK_BITurno PRIMARY KEY(IDTurno)
	ALTER TABLE FABRICA_SILLONES.BI_Tiempo ADD CONSTRAINT PK_IDTiempo PRIMARY KEY(IDTiempo)
	ALTER TABLE FABRICA_SILLONES.BI_Ubicacion ADD CONSTRAINT PK_IDUbicacion PRIMARY KEY(IDUbicacion)
	ALTER TABLE FABRICA_SILLONES.BI_Sucursal ADD CONSTRAINT PK_BI_Sucursal_NroSucursal PRIMARY KEY(Sucursal_NroSucursal)
	ALTER TABLE FABRICA_SILLONES.BI_Sillon_Modelo ADD CONSTRAINT PK_BI_Sillon_Modelo PRIMARY KEY(Sillon_Modelo_Codigo)
	ALTER TABLE FABRICA_SILLONES.BI_Rango_Etario_Clientes ADD CONSTRAINT PK_BI_Rango_Etario_Clientes PRIMARY KEY(IDRango)

	/* PK'S HECHOS */

	ALTER TABLE FABRICA_SILLONES.BI_Hechos_Compra ADD CONSTRAINT PK_BI_Compras PRIMARY KEY (IDSucursal, IDTiempo, IDMaterial)
	ALTER TABLE FABRICA_SILLONES.BI_Hechos_Envio ADD CONSTRAINT PK_BI_Envio PRIMARY KEY (IDTiempo, IDUbicacion)
	ALTER TABLE FABRICA_SILLONES.BI_Hechos_Pedido ADD CONSTRAINT PK_BI_Pedido PRIMARY KEY (IDTiempo, IDTurno, IDSucursal, IDEstado_Pedido)
	ALTER TABLE FABRICA_SILLONES.BI_Hechos_Ventas ADD CONSTRAINT PK_BI_Ventas PRIMARY KEY (IDModelo, IDUbicacion, IDSucursal, IDRangoEtario, IDTiempo)
	ALTER TABLE FABRICA_SILLONES.BI_Hechos_Fabricacion ADD CONSTRAINT PK_BI_Fabricacion PRIMARY KEY (IDSucursal, IDTiempo)

	/* FK'S HECHOS */

	-- FKs Compra
	ALTER TABLE FABRICA_SILLONES.BI_Hechos_Compra
	ADD CONSTRAINT FK_BI_Compra_Sucursal FOREIGN KEY (IDSucursal) REFERENCES FABRICA_SILLONES.BI_Sucursal(Sucursal_NroSucursal),
	    CONSTRAINT FK_BI_Compra_Tiempo FOREIGN KEY (IDTiempo) REFERENCES FABRICA_SILLONES.BI_Tiempo(IDTiempo),
	    CONSTRAINT FK_BI_Compra_Material FOREIGN KEY (IDMaterial) REFERENCES FABRICA_SILLONES.BI_Material(Material_Codigo)
	
	-- FKs Env�o
	ALTER TABLE FABRICA_SILLONES.BI_Hechos_Envio
	ADD CONSTRAINT BI_Envio_Tiempo FOREIGN KEY (IDTiempo) REFERENCES FABRICA_SILLONES.BI_Tiempo(IDTiempo),
	    CONSTRAINT BI_Envio_Ubicacion FOREIGN KEY (IDUbicacion) REFERENCES FABRICA_SILLONES.BI_Ubicacion(IDUbicacion)
	
	-- FKs Pedido
	ALTER TABLE FABRICA_SILLONES.BI_Hechos_Pedido
	ADD CONSTRAINT BI_Pedido_Tiempo FOREIGN KEY (IDTiempo) REFERENCES FABRICA_SILLONES.BI_Tiempo(IDTiempo),
	    CONSTRAINT BI_Pedido_Turno FOREIGN KEY (IDTurno) REFERENCES FABRICA_SILLONES.BI_Turno(IDTurno),
	    CONSTRAINT BI_Pedido_Sucursal FOREIGN KEY (IDSucursal) REFERENCES FABRICA_SILLONES.BI_Sucursal(Sucursal_NroSucursal),
	    CONSTRAINT BI_Pedido_Estado_Pedido FOREIGN KEY (IDEstado_Pedido) REFERENCES FABRICA_SILLONES.BI_Estados_De_Pedido(Estado_Codigo)
	
	-- FKs Ventas
	ALTER TABLE FABRICA_SILLONES.BI_Hechos_Ventas
	ADD CONSTRAINT BI_Ventas_Modelo FOREIGN KEY (IDModelo) REFERENCES FABRICA_SILLONES.BI_Sillon_Modelo(Sillon_Modelo_Codigo),
	    CONSTRAINT BI_Ventas_Ubicacion FOREIGN KEY (IDUbicacion) REFERENCES FABRICA_SILLONES.BI_Ubicacion(IDUbicacion),
	    CONSTRAINT BI_Ventas_Sucursal FOREIGN KEY (IDSucursal) REFERENCES FABRICA_SILLONES.BI_Sucursal(Sucursal_NroSucursal),
	    CONSTRAINT BI_Ventas_Rango_Etario FOREIGN KEY (IDRangoEtario) REFERENCES FABRICA_SILLONES.BI_Rango_Etario_Clientes(IDRango),
	    CONSTRAINT BI_Ventas_Tiempo FOREIGN KEY (IDTiempo) REFERENCES FABRICA_SILLONES.BI_Tiempo(IDTiempo)

	-- FKs Fabricacion
	ALTER TABLE FABRICA_SILLONES.BI_Hechos_Fabricacion 
	ADD CONSTRAINT FK_Tiempo_Fabricacion FOREIGN KEY (IDTiempo) REFERENCES FABRICA_SILLONES.BI_Tiempo(IDTiempo),
		CONSTRAINT FK_Sucursal_Fabricacion FOREIGN KEY (IDSucursal) REFERENCES FABRICA_SILLONES.BI_Sucursal(Sucursal_NroSucursal)

	/* CARGA DIMENSIONS */

	-- Procedimiento para cargar el tiempo
	GO
	CREATE PROCEDURE CargarTiempo
	AS
	BEGIN
	    DECLARE @anio INT = 2026
	    DECLARE @mes INT
	    DECLARE @id BIGINT = 1
	
	    WHILE @anio <= 2027
	    BEGIN
	        SET @mes = 1
	        WHILE @mes <= 12
	        BEGIN
	            INSERT INTO FABRICA_SILLONES.BI_Tiempo (IDTiempo, tiempo_mes, tiempo_cuatrimestre, tiempo_anio)
	            VALUES (@id, @mes, CEILING(@mes / 4.0), @anio)
	
	            SET @mes = @mes + 1
	            SET @id = @id + 1
	        END
	        SET @anio = @anio + 1
	    END
	END
	GO

	-- Material
	INSERT FABRICA_SILLONES.BI_Material (Material_Nombre, Material_Tipo, Material_Descripcion, Material_Precio)
	SELECT DISTINCT Material_Nombre, Material_Tipo, Material_Descripcion, Material_Precio
	FROM FABRICA_SILLONES.Material
	WHERE Material_Nombre IS NOT NULL
	  AND Material_Tipo IS NOT NULL
	  AND Material_Descripcion IS NOT NULL
	  AND Material_Precio IS NOT NULL
	
	-- Estados de pedido
	INSERT FABRICA_SILLONES.BI_Estados_De_Pedido (Estado_Del_Envio)
	SELECT DISTINCT Estado_Del_Envio
	FROM FABRICA_SILLONES.Estados_De_Pedido
	
	-- Turnos
	INSERT INTO FABRICA_SILLONES.BI_Turno (IDTurno, horaInicio, horaFin)
	VALUES (1, '08:00:00', '14:00:00'),
	       (2, '14:00:00', '20:00:00')
	
	-- Ejecutar carga de tiempo
	EXEC CargarTiempo

	-- Ubicaci�n
	INSERT FABRICA_SILLONES.BI_Ubicacion (Direccion_Nombre, Localidad_Nombre, Provincia_Nombre)
	SELECT Direccion_Nombre, Localidad_Nombre, Provincia_Nombre
	FROM FABRICA_SILLONES.Direccion
	JOIN FABRICA_SILLONES.Localidad ON Direccion_Localidad = Localidad_Codigo
	JOIN FABRICA_SILLONES.Provincia ON Localidad_Provincia = Provincia_Codigo
	
	-- Sucursal
	INSERT FABRICA_SILLONES.BI_Sucursal (Sucursal_NroSucursal, Sucursal_Telefono, Sucursal_Mail)
	SELECT Sucursal_NroSucursal, Sucursal_Telefono, Sucursal_Mail
	FROM FABRICA_SILLONES.Sucursal

	insert FABRICA_SILLONES.BI_Sucursal (Sucursal_NroSucursal)
	values(-1)
	
	-- Sill�n modelo
	INSERT FABRICA_SILLONES.BI_Sillon_Modelo (Sillon_Modelo_Codigo, Sillon_Modelo, Sillon_Modelo_Descripcion, Sillon_Modelo_Precio)
	SELECT Sillon_Modelo_Codigo, Sillon_Modelo, Sillon_Modelo_Descripcion, Sillon_Modelo_Precio
	FROM FABRICA_SILLONES.Sillon_Modelo
	
	-- Rango etario
	INSERT INTO FABRICA_SILLONES.BI_Rango_Etario_Clientes (IDRango, Edad_Minima, Edad_Maxima)
	VALUES (1, 0, 24),
	       (2, 25, 35),
	       (3, 36, 50),
	       (4, 51, 99)

	/* CARGA HECHOS */

	-- Compra
	INSERT FABRICA_SILLONES.BI_Hechos_Compra (IDSucursal, IDTiempo, IDMaterial, Importe_Total, Importe_Promedio, Cantidad_De_Unidades)
	SELECT
	    case 
			when c.Sucursal_NroSucursal is not null then c.Sucursal_NroSucursal
			else -1
		end Sucursal,
	    t.IDTiempo,
	    dc.Material_Codigo,
	    SUM(dc.Detalle_Compra_Cantidad * dc.Detalle_Compra_Precio) AS Importe_Total,
	    SUM(dc.Detalle_Compra_Cantidad * dc.Detalle_Compra_Precio) / ISNULL(SUM(dc.Detalle_Compra_Cantidad), 1) AS Importe_Promedio,
	    SUM(dc.Detalle_Compra_Cantidad)
	FROM FABRICA_SILLONES.Compra c
	JOIN FABRICA_SILLONES.Detalle_Compra dc ON dc.Detalle_Compra_Codigo = c.Compra_Codigo
	JOIN FABRICA_SILLONES.BI_Tiempo t ON YEAR(c.Compra_Fecha) = t.tiempo_anio AND MONTH(c.Compra_Fecha) = t.tiempo_mes
	GROUP BY c.Sucursal_NroSucursal, t.IDTiempo, dc.Material_Codigo

	-- Env�o
	INSERT INTO FABRICA_SILLONES.BI_Hechos_Envio (IDTiempo, IDUbicacion, Costo_Promedio, Promedio_Tiempo,Envios_Cumplidos,Total_De_Envios)
    SELECT
        t.IDTiempo,
        u.IDUbicacion,
        AVG(e.Envio_Total),
        AVG(DATEDIFF(DAY, e.Envio_Fecha_Programada, e.Envio_Fecha)),
         SUM(CASE 
              WHEN e.Envio_Fecha <= e.Envio_Fecha_Programada 
              THEN 1 
              ELSE 0  END)as Envios_Cumplidos,
        COUNT(DISTINCT e.Envio_Numero + e.Envio_Factura)
    FROM FABRICA_SILLONES.Envio e
    JOIN FABRICA_SILLONES.Factura f ON e.Envio_Factura = f.Factura_Numero
    JOIN FABRICA_SILLONES.Cliente cli ON cli.Cliente_Numero = f.Factura_Cliente
    JOIN FABRICA_SILLONES.Direccion di ON di.Direccion_Codigo = cli.Cliente_Direccion
    JOIN FABRICA_SILLONES.BI_Ubicacion u ON u.Direccion_Nombre = di.Direccion_Nombre
    JOIN FABRICA_SILLONES.BI_Tiempo t ON t.tiempo_anio = YEAR(e.Envio_Fecha_Programada) AND t.tiempo_mes = MONTH(e.Envio_Fecha_Programada)
    GROUP BY t.IDTiempo, u.IDUbicacion

	-- Pedido
	INSERT INTO FABRICA_SILLONES.BI_Hechos_Pedido (IDTiempo, IDTurno, IDSucursal, IDEstado_Pedido, Cantidad_De_Pedidos)
	SELECT
	    t.IDTiempo,
	    tu.IDTurno,
	    p.Pedido_Sucursal,
	    p.Pedido_Estado_Envio,
	    COUNT(DISTINCT p.Pedido_Sucursal + p.Pedido_Numero)
	FROM FABRICA_SILLONES.Pedido p
	JOIN FABRICA_SILLONES.BI_Tiempo t ON YEAR(p.Pedido_Fecha) = t.tiempo_anio AND MONTH(p.Pedido_Fecha) = t.tiempo_mes
	JOIN FABRICA_SILLONES.BI_Turno tu ON CAST(p.Pedido_Fecha AS TIME) BETWEEN tu.horaInicio AND tu.horaFIN
	GROUP BY t.IDTiempo, tu.IDTurno, p.Pedido_Sucursal, p.Pedido_Estado_Envio;
	
	-- Ventas
	INSERT FABRICA_SILLONES.BI_Hechos_Ventas (IDModelo, IDUbicacion, IDSucursal, IDRangoEtario, IDTiempo, Unidades_Vendidas, Total_Facturado)
	SELECT
	    sm.Sillon_Modelo_Codigo, 
	    u.IDUbicacion, 
	    s.Sucursal_NroSucursal, 
	    r.IDRango, 
	    t.IDTiempo, 
	    SUM(Detalle_Pedido_Cantidad), 
	    SUM(Detalle_Pedido_SubTotal)
	FROM FABRICA_SILLONES.BI_Tiempo t
	JOIN FABRICA_SILLONES.Factura f ON YEAR(f.Factura_Fecha) = t.tiempo_anio AND MONTH(f.Factura_Fecha) = t.tiempo_mes
	JOIN FABRICA_SILLONES.Detalle_Factura df ON df.Detalle_Factura_Numero = f.Factura_Numero
	JOIN FABRICA_SILLONES.Sucursal s ON f.Sucursal_NroSucursal = s.Sucursal_NroSucursal
	JOIN FABRICA_SILLONES.Direccion d ON s.Sucursal_Direccion = d.Direccion_Codigo
	JOIN FABRICA_SILLONES.Localidad l ON d.Direccion_Localidad = l.Localidad_Codigo
	JOIN FABRICA_SILLONES.Provincia p ON l.Localidad_Provincia = p.Provincia_Codigo
	JOIN FABRICA_SILLONES.BI_Ubicacion u ON u.Direccion_Nombre = d.Direccion_Nombre AND u.Localidad_Nombre = l.Localidad_Nombre AND u.Provincia_Nombre = p.Provincia_Nombre
	JOIN FABRICA_SILLONES.Cliente ON f.Factura_Cliente = Cliente_Numero
	JOIN FABRICA_SILLONES.BI_Rango_Etario_Clientes r ON r.Edad_Minima <= DATEDIFF(YEAR, Cliente_FechaNacimiento, GETDATE()) AND DATEDIFF(YEAR, Cliente_FechaNacimiento, GETDATE()) < r.Edad_Maxima
	JOIN FABRICA_SILLONES.Detalle_Del_Pedido dp ON df.Detalle_Factura_Pedido = dp.Detalle_Pedido_Numero
	JOIN FABRICA_SILLONES.Sillon m ON m.Sillon_Codigo = dp.Detalle_Pedido_Sillon_Codigo
	JOIN FABRICA_SILLONES.Sillon_Modelo sm ON sm.Sillon_Modelo_Codigo = m.Sillon_Modelo_Codigo 
	GROUP BY sm.Sillon_Modelo_Codigo, u.IDUbicacion, s.Sucursal_NroSucursal, r.IDRango, t.IDTiempo

	-- Fabricacion
	INSERT INTO FABRICA_SILLONES.BI_Hechos_Fabricacion(IDSucursal, IDTiempo, Tiempo_Promedio_Fabricacion)
	SELECT 
	  p.Pedido_Sucursal,
	  t.IDTiempo,
	  AVG(DATEDIFF(DAY, p.Pedido_Fecha, f.Factura_Fecha)) AS Tiempo_Promedio_Fabricacion_DIAS
	FROM FABRICA_SILLONES.Pedido p
	join FABRICA_SILLONES.Detalle_Del_Pedido dp on p.Pedido_Numero =dp.Detalle_Pedido_Numero and p.Pedido_Sucursal =dp.Detalle_Pedido_Sucursal
	join FABRICA_SILLONES.Detalle_Factura df on dp.Detalle_Pedido_Numero =df.Detalle_Factura_Pedido
	join FABRICA_SILLONES.Factura f on df.Detalle_Factura_Numero = f.Factura_Numero
	join FABRICA_SILLONES.BI_Tiempo t on CEILING(MONTH(p.Pedido_Fecha) / 4.0) = t.tiempo_cuatrimestre									 
	group by p.Pedido_Sucursal,t.IDTiempo
	GO
	/* VISTAS */

	/* 1.GANANCIAS */
	CREATE VIEW FABRICA_SILLONES.BI_Ganancias AS 
	SELECT t.tiempo_mes, v.IDSucursal, SUM(v.Total_Facturado - c.Importe_Total) as Ganancia FROM FABRICA_SILLONES.BI_Hechos_Ventas v
	join FABRICA_SILLONES.BI_Tiempo t on v.IDTiempo = t.IDTiempo 
	JOIN FABRICA_SILLONES.BI_Hechos_Compra c ON c.IDTiempo = v.IDTiempo AND c.IDSucursal = v.IDSucursal
	GROUP BY t.tiempo_mes, v.IDSucursal
	GO

	/* 2.FACTURA PROMEDIO MENSUAL */ 
	CREATE VIEW FABRICA_SILLONES.BI_Factura_Promedio_Mensual AS
	SELECT t.tiempo_anio, t.tiempo_mes, v.IDSucursal, avg(v.Total_Facturado) as Promedio_Factura FROM FABRICA_SILLONES.BI_Hechos_Ventas v
	join FABRICA_SILLONES.BI_Tiempo t on t.IDTiempo = v.IDTiempo 
	GROUP BY t.tiempo_anio, t.tiempo_mes, v.IDSucursal
	GO

	/* 3.RENDIMIENTO DE MODELOS */
	CREATE VIEW FABRICA_SILLONES.BI_Rendimiento_Modelos AS
	SELECT t.tiempo_anio, t.tiempo_cuatrimestre, u.Localidad_Nombre, RIGHT('00' + CAST(r.Edad_Minima AS VARCHAR), 2) + '-' + RIGHT('00' + CAST(r.Edad_Maxima AS VARCHAR), 2) as Rango_Etario, v.IDModelo FROM FABRICA_SILLONES.BI_Hechos_Ventas v
	join FABRICA_SILLONES.BI_Tiempo t on t.IDTiempo = v.IDTiempo 
	join FABRICA_SILLONES.BI_Ubicacion u on u.IDUbicacion = v.IDUbicacion
	JOIN FABRICA_SILLONES.BI_Rango_Etario_Clientes r on r.IDRango = v.IDRangoEtario
	where v.IDModelo in (select top 3 v1.IDModelo from FABRICA_SILLONES.BI_Hechos_Ventas v1
						 join FABRICA_SILLONES.BI_Tiempo t1 on t1.IDTiempo = v1.IDTiempo 
						 where t1.tiempo_anio = t.tiempo_anio and t1.tiempo_cuatrimestre = t.tiempo_cuatrimestre
						 group by v1.IDModelo
						 order by sum(v1.Total_Facturado) desc)
	GROUP BY t.tiempo_anio, t.tiempo_cuatrimestre, u.Localidad_Nombre, r.Edad_Minima, r.Edad_Maxima, v.IDModelo
	GO

	/* 4.VOLUMEN DE PEDIDOS */
	CREATE VIEW FABRICA_SILLONES.BI_Volumen_Pedidos AS
	SELECT  t.tiempo_anio, t.tiempo_mes, p.IDSucursal, LEFT(CONVERT(VARCHAR(5), tu.horaInicio, 108), 5) + ' a ' + LEFT(CONVERT(VARCHAR(5), tu.horaFIN, 108), 5) as turno, sum(p.Cantidad_De_Pedidos) as cantidad_pedidos FROM FABRICA_SILLONES.BI_Hechos_Pedido p
	join FABRICA_SILLONES.BI_Tiempo t on t.IDTiempo = p.IDTiempo 
	join FABRICA_SILLONES.BI_Turno tu on tu.IDTurno = p.IDTurno 
	GROUP BY  t.tiempo_anio, t.tiempo_mes, p.IDSucursal, tu.horaInicio, tu.horaFIN
	GO

	/* 5.CONVERSION DE PEDIDOS */
	CREATE VIEW FABRICA_SILLONES.BI_Conversion_Pedidos AS
	SELECT t.tiempo_cuatrimestre, p.IDSucursal, p.IDTurno as turno, sum(p.Cantidad_De_Pedidos) as cantidad_pedidos FROM FABRICA_SILLONES.BI_Hechos_Pedido p
	join FABRICA_SILLONES.BI_Tiempo t on t.IDTiempo = p.IDTiempo 
	GROUP BY t.tiempo_cuatrimestre, p.IDSucursal, p.IDTurno
	GO

	/* 6.TIEMPO PROMEDIO DE FABRICACION */
	create view FABRICA_SILLONES.BI_Tiempo_Promedio_De_Fabricacion
	as
	select
	f.Tiempo_Promedio_Fabricacion
	from FABRICA_SILLONES.BI_Hechos_Fabricacion f
	join FABRICA_SILLONES.BI_Tiempo t on t.IDTiempo= f.IDTiempo
	group by t.tiempo_cuatrimestre,f.Tiempo_Promedio_Fabricacion
	go
	
	/* 7.IMPORTE PROMEDIO DE COMPRAS POR MES */
	create view FABRICA_SILLONES.BI_Promedio_De_Compras
	AS
	select t.tiempo_mes as NumeroDeMes,((sum(c.Importe_Total))/(sum(c.Cantidad_De_Unidades))) as Promedio_Compras
	from FABRICA_SILLONES.BI_Hechos_Compra c
	join FABRICA_SILLONES.BI_Tiempo t on t.IDTiempo = c.IDTiempo
	group by t.tiempo_mes
	GO
	
	/* 8.COMPRAS POR TIPO DE MATERIAL */
	create view FABRICA_SILLONES.BI_Compras_Por_Tipo_De_Material AS
	select m.Material_Codigo,sum(c.Importe_Total) as Importe_Gastado,c.IDSucursal,t.tiempo_cuatrimestre as Cuatrimestre
	from FABRICA_SILLONES.BI_Hechos_Compra c
	join FABRICA_SILLONES.BI_Material m on m.Material_Codigo = c.IDMaterial
	join FABRICA_SILLONES.BI_Tiempo t on t.IDTiempo = c.IDTiempo
	group by m.Material_Codigo,c.IDSucursal,t.tiempo_cuatrimestre
	GO
	
	/* 9.PORCENTAJE DE CUMPLIMIENTO DE ENVIOS */
	create view FABRICA_SILLONES.BI_Porcentaje_De_Cumplimiento_De_Env�os as
	select t.tiempo_mes, SUM(cast(e.Envios_Cumplidos as float))/sum(cast(e.Total_De_Envios as float)) * 100 as porcentaje_cumplimiento
	from FABRICA_SILLONES.BI_Hechos_Envio e
	join FABRICA_SILLONES.BI_Tiempo t on e.IDTiempo = t.IDTiempo
	group by t.tiempo_mes
	go

	/* 10.LOCALIDADES QUE PAGAN MAYOR COSTO DE ENVIO */
	create view FABRICA_SILLONES.BI_Localidades_Que_Pagan_Mayor_Costo_De_Envio AS
	select TOP 3 u.Localidad_Nombre --La tabla fue cargada con la direccion del Cliente
	from FABRICA_SILLONES.BI_Hechos_Envio e
	join FABRICA_SILLONES.BI_Ubicacion u on u.IDUbicacion = e.IDUbicacion
	group by u.Localidad_Nombre
	order by (SUM(e.Costo_Promedio * e.Total_De_Envios)  / ISNULL(SUM(e.Total_De_Envios), 0)) DESC --Promedio Ponderado, es correcto aunque No tengamos total
	GO