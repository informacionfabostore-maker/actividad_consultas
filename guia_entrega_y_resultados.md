# Guía de entrega — Taller práctico de consultas SQL

## Archivos

- `soluciones_taller_consultas_sql.sql`: las 19 consultas del taller, numeradas y comentadas.
- `guia_entrega_y_resultados.md`: resumen de resultados esperados y pasos para generar las evidencias.

## Antes de ejecutar

1. Abre MySQL Workbench y conéctate a tu servidor MySQL 8.x.
2. Abre y ejecuta `Taller_Departamentos_Empleados_MySQL.sql` para crear `EmpresaDB` y cargar los datos.
3. Abre `soluciones_taller_consultas_sql.sql`.
4. Ejecuta cada sentencia por separado y compara los resultados con la referencia de abajo.
5. Guarda una captura de cada resultado en `evidencias/`, usando nombres `ejercicio_01.png` hasta `ejercicio_19.png`.
6. Incluye el archivo SQL, las capturas y este documento en el repositorio GitHub de la entrega.

El script de creación elimina y vuelve a crear las tablas `Empleado` y `Departamento`. Úsalo en la base de datos del taller, no en una base que contenga datos que quieras conservar.

## Resultados de referencia

Los valores siguientes se derivan de los 20 registros del script de carga. Sirven para revisar la salida después de ejecutar cada consulta en MySQL Workbench.

| Ejercicio | Resultado esperado |
|---|---|
| 1 | Salario promedio: $4.160.000,00 |
| 2 | Salario máximo: $7.200.000,00; mínimo: $2.500.000,00 |
| 3 | Total de empleados: 20 |
| 4 | Suma de salarios: $83.200.000,00 |
| 5 | Edad promedio: 33,45 años |
| 6 y 13 | Recursos Humanos: 3; Tecnologia: 4; Finanzas: 3; Mercadeo: 3; Ventas: 4; Operaciones: 3 |
| 7 | Recursos Humanos: $3.166.666,67; Tecnologia: $4.925.000,00; Finanzas: $5.700.000,00; Mercadeo: $3.766.666,67; Ventas: $4.150.000,00; Operaciones: $3.000.000,00 |
| 8 | Tecnologia (4 empleados) y Ventas (4 empleados) |
| 9 | Finanzas ($5.700.000,00), Tecnologia ($4.925.000,00) y Ventas ($4.150.000,00) |
| 10 | Recursos Humanos: $3.300.000,00; Tecnologia: $6.100.000,00; Finanzas: $7.200.000,00; Mercadeo: $4.400.000,00; Ventas: $4.900.000,00; Operaciones: $3.400.000,00 |
| 11 | 20 empleados, cada uno con su departamento |
| 12 | 4 empleados de Tecnologia |
| 14 | 13 empleados en departamentos ubicados en el edificio principal |
| 15 | 20 filas, ordenadas por departamento y salario descendente |
| 16 | 9 empleados con salario superior al promedio general |
| 17 | Ricardo Acosta, con salario de $7.200.000,00 |
| 18 | 11 empleados con salario superior al promedio de su departamento |
| 19 | Tecnologia y Ventas, ambos con 4 empleados |

**Nota sobre el número de ejercicios:** el taller enumera 19 preguntas, pero la instrucción final menciona 13 consultas. El archivo resuelve las 19 preguntas enumeradas para cubrir todos los enunciados.

## Capturas y publicación en GitHub

En Workbench, selecciona una sola consulta junto con su comentario numerado y ejecútala. Asegúrate de que la captura muestre la consulta y la cuadrícula de resultados. Guarda cada imagen con el nombre correspondiente al ejercicio. No se deben presentar resultados de referencia como capturas: las imágenes de evidencia deben mostrar ejecuciones reales en Workbench.

Después crea o abre el repositorio indicado por el curso, añade el `.sql`, este documento y la carpeta `evidencias/`, y publica los cambios. Copia el enlace del repositorio publicado en la entrega.
