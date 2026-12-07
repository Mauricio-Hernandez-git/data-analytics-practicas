# RetailPro — análisis de ventas

## Descripción del proyecto

RetailPro es un proyecto académico de análisis de datos desarrollado como parte de la formación en Data Analytics. El objetivo es explorar información de ventas para responder preguntas de negocio sobre facturación, pedidos, productos y clientes.

La base de práctica contiene cuatro tablas relacionadas: ventas, clientes, productos y categorias. Los resultados corresponden a una muestra pequeña y sirven para practicar consultas y visualización; no deben generalizarse automáticamente a una empresa real.

## Herramientas utilizadas

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL para consultas, agregaciones, subconsultas, JOIN, UNION ALL y análisis de resultados
- Power Query para la preparación de datos
- Power BI para la construcción del dashboard

## Archivos principales

| Archivo | Contenido |
|---|---|
| RetailPro/ventas_tech_db.sql | Crea la base Ventas_Tech_DB, las tablas y carga los datos de práctica. |
| RetailPro/m4_consultas_negocio.sql | Consultas de negocio: resumen mensual, ranking de productos, clientes recurrentes y comparación con el promedio. |
| RetailPro/m5_consultas_joins.sql | Consultas que relacionan las tablas con INNER JOIN y LEFT JOIN, y comparan tramos con UNION ALL. |
| RetailPro/Hernandez_Mauricio_Checkpoint2.pbix | Archivo de Power BI del proyecto. |

## Cómo ejecutar los scripts SQL

1. Descargá o cloná el repositorio.
2. Abrí SQL Server Management Studio y conectate a tu instancia de SQL Server.
3. Abrí y ejecutá primero RetailPro/ventas_tech_db.sql. Este script crea o reutiliza Ventas_Tech_DB, crea las tablas y carga los datos. Tené en cuenta que elimina las tablas existentes de ese esquema antes de volver a crearlas.
4. Seleccioná Ventas_Tech_DB como base activa.
5. Abrí y ejecutá RetailPro/m4_consultas_negocio.sql para analizar los datos o RetailPro/m5_consultas_joins.sql para revisar las consultas de relaciones entre tablas.
6. Consultá las grillas de resultados de SSMS y contrastá cualquier conclusión con los datos devueltos.

## Alcance y limitaciones

Los datos son ficticios y acotados, y el proyecto tiene fines de aprendizaje. Las consultas responden preguntas sobre el conjunto cargado; por sí solas no permiten inferir causalidad, rentabilidad ni tendencias representativas de un negocio real.
