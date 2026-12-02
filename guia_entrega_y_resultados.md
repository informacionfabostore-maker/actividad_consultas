# Guía de entrega — Taller práctico de consultas SQL

## Archivos

- `soluciones_taller_consultas_sql.sql`: las 19 consultas del taller, numeradas y comentadas.
- `guia_entrega_y_resultados.md`: resumen de resultados esperados y pasos para generar las evidencias.

## Ejecución

El esquema `EmpresaDB` se creó con el script de carga y las 19 consultas se ejecutaron en MySQL Workbench. Los resultados obtenidos se contrastaron con la referencia de abajo. Las capturas de la carpeta `evidencias/` son de esas ejecuciones reales.

Para repetir el taller, abre MySQL Workbench, ejecuta `Taller_Departamentos_Empleados_MySQL.sql` y luego ejecuta cada sentencia numerada de `soluciones_taller_consultas_sql.sql` por separado.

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

## Evidencias y publicación

El documento `evidencias/Taller_Consultas_SQL_Evidencias.pdf` reúne las capturas reales de MySQL Workbench en 21 páginas: una por ejercicio y una continuación adicional para los ejercicios 11 y 15, cuyas 20 filas no cabían completas en una sola vista. También se conservan las imágenes individuales (`ejercicio_01.png` a `ejercicio_19.png`, con las dos continuaciones). Cada captura muestra la consulta en Workbench y su cuadrícula de resultados; no se usaron imágenes recreadas ni resultados de referencia como evidencia.

Los scripts, esta guía y las evidencias están publicados en el repositorio GitHub indicado para la entrega.
