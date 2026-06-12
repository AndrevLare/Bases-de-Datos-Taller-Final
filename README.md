# PostgreSQL — Tarea: DDL, DML y PSQL

Base de datos universitaria implementada en PostgreSQL.  
Cubre creación de tablas (DDL), manipulación de datos (DML) y uso de la terminal psql.

---

## Estructura del repositorio

```
📁 postgresql-tarea/
├── README.md          ← este archivo
├── ddl.sql            ← creación de tablas (DDL)
├── dml.sql            ← inserción, consultas, actualización y eliminación (DML)
└── psql.md            ← guía de comandos de la terminal psql
```

---

## Diagrama de tablas

```
career ──< course ──< inscription >── student
              └──< teacher
```

| Tabla        | Descripción                              |
|--------------|------------------------------------------|
| `career`     | Carreras universitarias                  |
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

### 3. Ejecutar el DML (poblar y consultar)
```bash
psql -U postgres -d universidad -f dml.sql
```

### 4. Entrar a la terminal psql
```bash
psql -U postgres -d universidad
```

---

## Requisitos

- PostgreSQL 14 o superior
- Cliente `psql` instalado
