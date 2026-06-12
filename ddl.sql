-- ============================================================
--  DDL — DATA DEFINITION LANGUAGE
--  Creación del esquema de base de datos universitaria
--  PostgreSQL
-- ============================================================
--  Orden de creación: respeta dependencias de claves foráneas
--  career → course → student → teacher → inscription
-- ============================================================


-- 1. CAREER
--    Tabla independiente, no tiene claves foráneas.
CREATE TABLE IF NOT EXISTS career (
    career_id   SERIAL      PRIMARY KEY,
    name        TEXT        NOT NULL,
    faculty     TEXT        NOT NULL
);


-- 2. COURSE
--    Depende de: career
CREATE TABLE IF NOT EXISTS course (
    course_id          SERIAL   PRIMARY KEY,
    name               TEXT     NOT NULL,
    credits            INTEGER  NOT NULL,
    suggested_semester INTEGER  NOT NULL,
    career_id          INTEGER  REFERENCES career(career_id)
                                ON DELETE SET NULL
);


-- 3. STUDENT
--    Depende de: career
CREATE TABLE IF NOT EXISTS student (
    code        SERIAL      PRIMARY KEY,
    name        TEXT        NOT NULL,
    gmail       TEXT        NOT NULL UNIQUE,
    birthdate   DATE        NOT NULL,
    status      BOOLEAN     NOT NULL DEFAULT TRUE,
    career_id   INTEGER     REFERENCES career(career_id)
                            ON DELETE SET NULL
);


-- 4. TEACHER
--    Depende de: course
CREATE TABLE IF NOT EXISTS teacher (
    teacher_id  SERIAL      PRIMARY KEY,
    name        TEXT        NOT NULL,
    department  TEXT        NOT NULL,
    course_id   INTEGER     REFERENCES course(course_id)
                            ON DELETE SET NULL
);


-- 5. INSCRIPTION
--    Depende de: course y student
--    CHECK garantiza que la nota esté entre 0 y 5.
CREATE TABLE IF NOT EXISTS inscription (
    inscription_id  SERIAL   PRIMARY KEY,
    year            INTEGER  NOT NULL,
    semester        INTEGER  NOT NULL CHECK (semester IN (1, 2)),
    final_grade     INTEGER  NOT NULL CHECK (final_grade >= 0 AND final_grade <= 5),
    course_id       INTEGER  REFERENCES course(course_id) ON DELETE CASCADE,
    code            INTEGER  REFERENCES student(code)     ON DELETE CASCADE
);
