# 🎵 Gestión de Conciertos — Base de Datos Musical

> Proyecto SQL completo: diseño, creación, inserciones y consultas avanzadas  
> **Autor:** Laura Montironi

---

## 📌 Descripción del proyecto

Este proyecto implementa una base de datos relacional para gestionar la actividad de
una promotora musical que organiza conciertos, vende entradas y trabaja con artistas y salas.

Incluye:

- Modelado entidad–relación (ERD)
- Creación de tablas con claves primarias y foráneas
- Inserción de datos reales
- Consultas SQL de todo nivel (JOIN, GROUP BY, HAVING, funciones…)
- Modificaciones estructurales (ALTER TABLE)
- Ejercicios de análisis de datos

Perfecto para practicar habilidades de bases de datos MySQL a nivel junior/mid.

---

## 🧩 Modelo Entidad–Relación

El proyecto maneja las siguientes entidades:

- **Artistas**
- **Salas de conciertos**
- **Conciertos**
- **Clientes**
- **Ventas**

### Relaciones principales

- Un **artista** puede tener muchos **conciertos**.
- Una **sala** puede albergar muchos **conciertos**.
- Un **concierto** puede tener muchas **ventas** (entradas vendidas).
- Un **cliente** puede realizar muchas **compras**.

📌 El diagrama completo está en `modelo.jpg`

---

## 🏗️ Scripts principales

### 1️⃣ Crear la base de datos

`01_create_database.sql`

### 2️⃣ Crear tablas (con claves foráneas)

`02_create_tables.sql`

### 3️⃣ Insertar datos iniciales

`03_insert_data.sql`

Incluye:

- Artistas como: _The Rolling Stones, Rosalía, Coldplay, Metallica…_
- Salas como: _La Riviera, Sala Sol, Auditorio Central…_
- Clientes (incluyendo la autora 😉)
- Conciertos y ventas

---

## 🔍 Consultas incluidas

### 📘 Consultas básicas (`SELECT`, `WHERE`, `ORDER BY`, `LIMIT`)

Ejemplos:

- Buscar artistas rock o con caché < 40.000 €
- Salas con VIP y capacidad > 1000
- Conciertos del año 2025 con precio > 50€

---

### 📙 Consultas con JOIN

Ejemplos:

- Ventas → Clientes
- Conciertos → Artistas → Salas
- Informe completo de venta: cliente + artista + sala + precio

---

### 📗 Consultas con GROUP BY

Ejemplos:

- Número de artistas por género
- Entradas vendidas por concierto
- Entradas totales por artista

---

### 📕 Consultas con HAVING

Ejemplos:

- Artistas con 2+ conciertos
- Conciertos con recaudación mínima
- Artistas que han superado un umbral de ingresos

---

## 🛠️ Modificaciones estructurales (ALTER TABLE)

Incluye ejercicios como:

- Añadir columna `telefono` a clientes
- Cambiar tipos de datos
- Agregar restricciones (`UNIQUE`, `NOT NULL`)
- Añadir nueva columna `superficie` a salas con default = 0

---

## 📈 Ejercicios avanzados

- Recaudación total por concierto
- Recaudación total por artista
- Clientes más activos
- Artista más popular (más entradas vendidas)
- Conciertos por año/año+mes

---

## 💡 Objetivos de aprendizaje

- Diseño de modelos relacionales reales
- Comprensión profunda de claves primarias y foráneas
- Normalización de datos
- JOIN avanzados
- Análisis con GROUP BY + HAVING
- Limpieza y mantenimiento con ALTER TABLE
- Flujo real de trabajo SQL + GitHub

---

## 👩‍💻 Autor

**Laura Montironi**  
Proyecto de aprendizaje SQL – 2025  
Desarrollo Full Stack (Frontend + Backend)

---
