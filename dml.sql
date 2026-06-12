-- ============================================================
--  DML — DATA MANIPULATION LANGUAGE
--  INSERT · SELECT · UPDATE · DELETE
--  PostgreSQL — Base de datos universitaria
-- ============================================================


-- ────────────────────────────────────────────────────────────
--  INSERT — poblar tablas con datos iniciales
-- ────────────────────────────────────────────────────────────

-- career
INSERT INTO career (name, faculty) VALUES
    ('Ingeniería de Sistemas',  'Ingeniería'),
    ('Ingeniería Mecánica',     'Ingeniería'),
    ('Medicina',                'Ciencias de la Salud'),
    ('Derecho',                 'Ciencias Sociales');

-- course
INSERT INTO course (name, credits, suggested_semester, career_id) VALUES
    ('Bases de Datos',            3, 4, 1),
    ('Algoritmos',                4, 2, 1),
    ('Termodinámica',             4, 3, 2),
    ('Resistencia de Materiales', 3, 4, 2),
    ('Anatomía',                  5, 1, 3),
    ('Derecho Constitucional',    3, 2, 4);

-- student
INSERT INTO student (name, gmail, birthdate, status, career_id) VALUES
    ('Laura Gómez',     'laura@gmail.com',  '2003-05-12', TRUE,  1),
    ('Carlos Ruiz',     'carlos@gmail.com', '2002-11-08', TRUE,  1),
    ('Sofía Martínez',  'sofia@gmail.com',  '2004-02-20', TRUE,  2),
    ('Andrés Torres',   'andres@gmail.com', '2001-09-15', FALSE, 2),
    ('Valentina López', 'vale@gmail.com',   '2003-07-30', TRUE,  3);

-- teacher
INSERT INTO teacher (name, department, course_id) VALUES
    ('Dr. Mora',   'Sistemas',  1),
    ('Dra. Ruiz',  'Sistemas',  2),
    ('Dr. León',   'Mecánica',  3),
    ('Dr. Castro', 'Mecánica',  4),
    ('Dra. Vélez', 'Medicina',  5);

-- inscription
INSERT INTO inscription (year, semester, final_grade, course_id, code) VALUES
    (2024, 1, 4, 1, 1),
    (2024, 1, 3, 2, 1),
    (2024, 1, 5, 1, 2),
    (2024, 1, 4, 3, 3),
    (2024, 1, 2, 4, 4),
    (2024, 1, 5, 5, 5);


-- ────────────────────────────────────────────────────────────
--  SELECT — consultas
-- ────────────────────────────────────────────────────────────

-- 1. Todos los estudiantes activos
SELECT name, gmail, birthdate
FROM student
WHERE status = TRUE;

-- 2. Nombre del estudiante, curso y nota (JOIN de 3 tablas)
SELECT s.name        AS estudiante,
       c.name        AS curso,
       i.final_grade AS nota
FROM inscription i
INNER JOIN student s ON s.code      = i.code
INNER JOIN course  c ON c.course_id = i.course_id
ORDER BY s.name;

-- 3. Estudiantes de Ingeniería de Sistemas con su carrera
SELECT s.name   AS estudiante,
       ca.name  AS carrera,
       ca.faculty
FROM student s
INNER JOIN career ca ON ca.career_id = s.career_id
WHERE ca.name = 'Ingeniería de Sistemas';

-- 4. Promedio de nota por curso (GROUP BY)
SELECT c.name          AS curso,
       AVG(i.final_grade) AS promedio,
       COUNT(*)           AS inscripciones
FROM inscription i
INNER JOIN course c ON c.course_id = i.course_id
GROUP BY c.name
ORDER BY promedio DESC;

-- 5. Cursos con promedio mayor a 3 (HAVING)
SELECT c.name             AS curso,
       AVG(i.final_grade) AS promedio
FROM inscription i
INNER JOIN course c ON c.course_id = i.course_id
GROUP BY c.name
HAVING AVG(i.final_grade) > 3;

-- 6. Estudiantes con nota >= 4 en alguna materia (subconsulta)
SELECT name
FROM student
WHERE code IN (
    SELECT code
    FROM inscription
    WHERE final_grade >= 4
);

-- 7. Estudiantes sin ninguna inscripción (LEFT JOIN)
SELECT s.name
FROM student s
LEFT JOIN inscription i ON s.code = i.code
WHERE i.inscription_id IS NULL;


-- ────────────────────────────────────────────────────────────
--  UPDATE — modificar registros existentes
-- ────────────────────────────────────────────────────────────

-- Corregir nota de Laura (code=1) en Bases de Datos (course_id=1)
UPDATE inscription
SET final_grade = 5
WHERE code = 1 AND course_id = 1;

-- Desactivar a Andrés Torres
UPDATE student
SET status = FALSE
WHERE name = 'Andrés Torres';

-- Cambiar departamento del Dr. Mora
UPDATE teacher
SET department = 'Ingeniería de Sistemas'
WHERE name = 'Dr. Mora';


-- ────────────────────────────────────────────────────────────
--  DELETE — eliminar registros
-- ────────────────────────────────────────────────────────────

-- Eliminar inscripción de Andrés en Resistencia de Materiales
DELETE FROM inscription
WHERE code = 4 AND course_id = 4;

-- Eliminar teacher con id específico
DELETE FROM teacher
WHERE teacher_id = 5;
