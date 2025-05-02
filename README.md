# Proyecto Bases de Datos

Proyectos del curso de Bases de Datos (Pontificia Universidad Javeriana, 2025) en **Oracle SQL**: modelado entidad-relación y relacional, DDL con restricciones, datos de prueba, consultas con agregaciones por período, vistas y permisos.

| Proyecto | Dominio | Contenido |
|----------|---------|-----------|
| [Proyecto 1](proyecto-1-prestamos) | Préstamos bancarios | 4 tablas, consultas de saldos y totales, vistas y `GRANT` |
| [Proyecto 2](proyecto-2-rentas) | Agencia de rentas de propiedades | 18 tablas, modelos ER / relacional / físico, diccionario de datos y 7+ reportes |

```mermaid
flowchart LR
    R[Requerimientos] --> ER[Modelo entidad-relación]
    ER --> REL[Modelo relacional]
    REL --> DDL[DDL en Oracle]
    DDL --> DATA[Datos de prueba]
    DATA --> Q[Consultas y vistas]
    Q --> P[Permisos y reportes]
```
