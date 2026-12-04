# Gestion de Proyectos y Recursos en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** elaborado a partir del proceso de normalizacion (0FN, 1FN, 2FN y 3FN) aplicado a un sistema de gestion de proyectos que administra iniciativas, fases, tareas, empleados, asignaciones de trabajo y recursos materiales.

## En Que Consiste el Trabajo

El trabajo consiste en transformar el modelo de datos desnormalizado en un esquema relacional en **Tercera Forma Normal (3FN)** e implementarlo en SQL para definir la estructura y manipular los registros del sistema:

- **Definicion de estructura (DDL):** Creacion de la base de datos `proyectos_3fn` y de sus 7 tablas (`Proyectos`, `Fases`, `Tareas`, `Empleados`, `Asignacion_Tareas`, `Recursos_Materiales` y `Asignacion_Recursos`), estableciendo claves primarias (`PK`), claves foraneas (`FK`), restricciones `UNIQUE` y `NOT NULL`, y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre proyectos, fases, tareas, personal asignado y recursos utilizados.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones lógicas (`AND`), busqueda por patrones (`LIKE`), comprobacion de nulos (`IS NOT NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada del estado de tareas y observaciones de devolucion de recursos, y eliminacion puntual de registros en `Asignacion_Recursos` manteniendo la coherencia del modelo.


<img width="309" height="71" alt="6" src="https://github.com/user-attachments/assets/09a992c5-de4f-4253-9def-45a539f4fa45" />
