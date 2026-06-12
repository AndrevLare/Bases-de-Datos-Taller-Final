# PostgreSQL — Tarea: DDL, DML y PSQL

---

## Diagrama de tablas

```
career ──< course ──< inscription >── student
              └──< teacher
```

| Tabla        | Descripción                              |
|--------------|------------------------------------------|
| `career`     | Carrerasm                                |
| `course`     | Cursos por carrera                       |
| `student`    | Estudiantes matriculados                 |
| `teacher`    | Profesores asignados a cursos            |
| `inscription`| Relación estudiante–curso con nota final |

---

## Cómo ejecutar

### 1. Crear la base de datos
```bash
psql -U postgres -c "CREATE DATABASE universidad;"
```

### 2. Ejecutar el DDL (crear tablas)
```bash
psql -U postgres -d universidad -f ddl.sql
```

### 3. Ejecutar el DML (añadir datos y consultar)
```bash
psql -U postgres -d universidad -f dml.sql
```

### 4. Entrar a explorar manualmente
psql -U postgres -d universidad

```bash
psql -U postgres -d universidad

universidad=# \dt          -- ver tablas
universidad=# \d student   -- ver columnas de student
universidad=# \timing      -- activar tiempos
universidad=# SELECT * FROM student;
universidad=# \q           -- salir
```
---
