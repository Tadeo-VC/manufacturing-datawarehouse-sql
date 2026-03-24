# SQL Manufacturing DW — Fábrica de Sillones

Pipeline de datos completo sobre un dominio de manufactura: desde  una tabla maestra plana hasta un Data Warehouse multi-proceso en esquema estrella, pasando por normalización relacional completa.

## Flujo del pipeline

Setup (schema + tabla maestra + carga de datos)
  → Modelo relacional 3FN (04_modelo_relacional.sql)
    → Data Warehouse estrella (05_modelo_estrella.sql)

## Archivos

| Archivo | Descripción |
|---------|-------------|
| `00_setup/01_crear_schema.sql` | Creación del schema FABRICA_SILLONES |
| `00_setup/02_tabla_maestra.sql` | Tabla maestra plana con datos crudos |
| `00_setup/03_datos_maestra.sql` | Carga inicial de datos |
| `00_setup/ejecutar_setup.bat` | Script de automatización con sqlcmd |
| `04_modelo_relacional.sql` | Migración a modelo normalizado en 3FN |
| `05_modelo_estrella.sql` | Data Warehouse + stored procedures + vistas analíticas |
| `drops/` | Scripts de limpieza para re-ejecución del pipeline |

## Documentación de diseño
- `docs/estrategia_de_diseño.md` — decisiones de arquitectura y justificaciones técnicas

## Modelo relacional (OLTP)

20+ entidades normalizadas en 3FN cubriendo los procesos 
operativos de una fábrica de sillones:

- Productos: Sillón, Materiales (Tela, Madera, Relleno), Medidas, Modelos
- Comercial: Pedido, Detalle del Pedido, Cliente, Estados
- Logística: Envío, Sucursal, Dirección, Localidad, Provincia
- Financiero: Factura, Detalle de Factura, Compra, Detalle de Compra, Proveedor

## Data Warehouse (OLAP)

Esquema estrella con 5 tablas de hechos independientes, 
cada una modelando un proceso de negocio distinto:

| Tabla de hechos | Métricas | Dimensiones |
|-----------------|----------|-------------|
| Hechos_Ventas | Unidades vendidas, total facturado | Modelo, Ubicación, Sucursal, Rango etario, Tiempo |
| Hechos_Compra | Importe total, importe promedio, cantidad | Sucursal, Material, Tiempo |
| Hechos_Envio | Costo promedio, cantidad, tiempo promedio | Tiempo, Ubicación |
| Hechos_Pedido | Cantidad de pedidos | Tiempo, Turno, Sucursal, Estado |
| Hechos_Fabricacion | Tiempo promedio de fabricación | Tiempo, Sucursal |

## Vistas analíticas incluidas

10 vistas sobre el Data Warehouse respondiendo preguntas de negocio reales:

1. Ganancias por sucursal y mes
2. Factura promedio mensual por sucursal
3. Top 3 modelos más vendidos por cuatrimestre, localidad y rango etario
4. Volumen de pedidos por turno, sucursal y mes
5. Conversión de pedidos por cuatrimestre y turno
6. Tiempo promedio de fabricación
7. Importe promedio de compras por mes
8. Compras por tipo de material y cuatrimestre
9. Porcentaje de cumplimiento de envíos por mes
10. Top 3 localidades con mayor costo de envío

## Decisiones de diseño

Ver `docs/Registro_de_Cambios.pdf` — documenta las decisiones 
estructurales y justificaciones de cada cambio durante el modelado.

## Conceptos aplicados

- Normalización hasta Tercera Forma Normal (3FN)
- Modelado dimensional multi-proceso (Kimball)
- Separación OLTP / OLAP sobre el mismo dominio
- ETL con T-SQL: migración entre modelos con stored procedures
- Vistas analíticas sobre tablas de hechos
- Automatización de ejecución con sqlcmd

## Stack

SQL Server · T-SQL · Stored Procedures · Vistas · Modelado relacional · Data Warehousing