-- Soluciones del taller práctico: Consultas SQL MySQL I
-- Base de datos: EmpresaDB (creada por Taller_Departamentos_Empleados_MySQL.sql)
-- Nota: el enunciado enumera 19 ejercicios, aunque en la sección de entrega
-- menciona 13 consultas. Este archivo resuelve los 19 ejercicios enumerados.
-- Ejecutar después de crear y cargar la base de datos.

USE EmpresaDB;

-- Ejercicio 1. Calcular el salario promedio de todos los empleados.
SELECT AVG(Salario) AS salario_promedio
FROM Empleado;

-- Ejercicio 2. Obtener el salario más alto y el salario más bajo de la empresa.
SELECT MAX(Salario) AS salario_mas_alto,
       MIN(Salario) AS salario_mas_bajo
FROM Empleado;

-- Ejercicio 3. Contar el número total de empleados registrados.
SELECT COUNT(*) AS total_empleados
FROM Empleado;

-- Ejercicio 4. Calcular la suma de todos los salarios de la empresa.
SELECT SUM(Salario) AS suma_salarios
FROM Empleado;

-- Ejercicio 5. Determinar la edad promedio de los empleados.
SELECT AVG(Edad) AS edad_promedio
FROM Empleado;

-- Ejercicio 6. Determinar cuántos empleados tiene cada departamento.
SELECT d.DeptID,
       d.NombreDepto,
       COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento AS d
LEFT JOIN Empleado AS e ON e.DeptID = d.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY d.DeptID;

-- Ejercicio 7. Calcular el salario promedio de cada departamento.
SELECT d.DeptID,
       d.NombreDepto,
       AVG(e.Salario) AS salario_promedio
FROM Departamento AS d
LEFT JOIN Empleado AS e ON e.DeptID = d.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY d.DeptID;

-- Ejercicio 8. Mostrar los departamentos cuya cantidad de empleados sea superior a 3.
SELECT d.DeptID,
       d.NombreDepto,
       COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento AS d
LEFT JOIN Empleado AS e ON e.DeptID = d.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) > 3
ORDER BY cantidad_empleados DESC, d.NombreDepto;

-- Ejercicio 9. Mostrar los departamentos cuyo salario promedio sea superior a $4.000.000.
SELECT d.DeptID,
       d.NombreDepto,
       AVG(e.Salario) AS salario_promedio
FROM Departamento AS d
INNER JOIN Empleado AS e ON e.DeptID = d.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING AVG(e.Salario) > 4000000
ORDER BY salario_promedio DESC;

-- Ejercicio 10. Identificar el salario máximo registrado en cada departamento.
SELECT d.DeptID,
       d.NombreDepto,
       MAX(e.Salario) AS salario_maximo
FROM Departamento AS d
LEFT JOIN Empleado AS e ON e.DeptID = d.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY d.DeptID;

-- Ejercicio 11. Mostrar el nombre y apellido de cada empleado junto con el nombre de su departamento.
SELECT e.Nombre,
       e.Apellido,
       d.NombreDepto
FROM Empleado AS e
INNER JOIN Departamento AS d ON d.DeptID = e.DeptID
ORDER BY e.Apellido, e.Nombre;

-- Ejercicio 12. Consultar los empleados que pertenecen al departamento de Tecnología.
-- En el script de carga, el nombre está guardado como Tecnologia, sin tilde.
SELECT e.EmpID,
       e.Nombre,
       e.Apellido,
       e.Edad,
       e.Salario,
       d.NombreDepto
FROM Empleado AS e
INNER JOIN Departamento AS d ON d.DeptID = e.DeptID
WHERE d.NombreDepto = 'Tecnologia'
ORDER BY e.Apellido, e.Nombre;

-- Ejercicio 13. Mostrar el nombre de cada departamento y la cantidad de empleados asociados.
SELECT d.NombreDepto,
       COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento AS d
LEFT JOIN Empleado AS e ON e.DeptID = d.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY d.NombreDepto;

-- Ejercicio 14. Consultar los empleados que trabajan en departamentos ubicados en el edificio principal.
SELECT e.EmpID,
       e.Nombre,
       e.Apellido,
       d.NombreDepto,
       d.Ubicacion
FROM Empleado AS e
INNER JOIN Departamento AS d ON d.DeptID = e.DeptID
WHERE d.Ubicacion LIKE '%Edificio principal%'
ORDER BY d.NombreDepto, e.Apellido, e.Nombre;

-- Ejercicio 15. Mostrar departamento, empleado y salario; ordenar por departamento y salario descendente.
SELECT d.NombreDepto,
       CONCAT(e.Nombre, ' ', e.Apellido) AS nombre_completo,
       e.Salario
FROM Empleado AS e
INNER JOIN Departamento AS d ON d.DeptID = e.DeptID
ORDER BY d.NombreDepto ASC, e.Salario DESC;

-- Ejercicio 16. Consultar empleados con salario superior al promedio de la empresa.
SELECT e.EmpID,
       e.Nombre,
       e.Apellido,
       e.Salario
FROM Empleado AS e
WHERE e.Salario > (SELECT AVG(Salario) FROM Empleado)
ORDER BY e.Salario DESC;

-- Ejercicio 17. Identificar los empleados que reciben el salario más alto de toda la empresa.
SELECT e.EmpID,
       e.Nombre,
       e.Apellido,
       e.Salario
FROM Empleado AS e
WHERE e.Salario = (SELECT MAX(Salario) FROM Empleado)
ORDER BY e.Apellido, e.Nombre;

-- Ejercicio 18. Consultar empleados cuyo salario supera el promedio de su departamento.
SELECT e.EmpID,
       e.Nombre,
       e.Apellido,
       e.Salario,
       d.NombreDepto,
       (SELECT AVG(e2.Salario)
        FROM Empleado AS e2
        WHERE e2.DeptID = e.DeptID) AS promedio_departamento
FROM Empleado AS e
INNER JOIN Departamento AS d ON d.DeptID = e.DeptID
WHERE e.Salario > (SELECT AVG(e2.Salario)
                   FROM Empleado AS e2
                   WHERE e2.DeptID = e.DeptID)
ORDER BY d.NombreDepto, e.Salario DESC;

-- Ejercicio 19. Identificar el departamento o los departamentos con mayor número de empleados.
WITH ConteoPorDepartamento AS (
    SELECT d.DeptID,
           d.NombreDepto,
           COUNT(e.EmpID) AS cantidad_empleados
    FROM Departamento AS d
    LEFT JOIN Empleado AS e ON e.DeptID = d.DeptID
    GROUP BY d.DeptID, d.NombreDepto
)
SELECT DeptID,
       NombreDepto,
       cantidad_empleados
FROM ConteoPorDepartamento
WHERE cantidad_empleados = (
    SELECT MAX(cantidad_empleados)
    FROM ConteoPorDepartamento
)
ORDER BY NombreDepto;




