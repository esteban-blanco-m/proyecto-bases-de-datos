# Proyecto 1 – Préstamos bancarios

Base de datos en Oracle para registrar los préstamos que varios bancos otorgan a deudores y los abonos con que se pagan. Incluye las tablas con sus restricciones, datos de prueba, consultas de análisis expuestas como vistas y permisos de solo lectura para otro usuario.

```mermaid
erDiagram
    BANCO ||--o{ PRESTAMO : otorga
    DEUDOR ||--o{ PRESTAMO : recibe
    PRESTAMO ||--o{ ABONO : "se paga con"
    BANCO { number id PK  varchar nombre }
    DEUDOR { number id PK  varchar nombre  varchar tipo_doc  number numero_doc  char genero }
    PRESTAMO { number id PK  number iddeudor FK  number idbanco FK  date fecha  number valor_otorgado  varchar pagado }
    ABONO { number id PK  number idprestamo FK  date fecha  number valor_abono }
```

## Consultas

- Valor total de préstamos por año y por año-mes de cada banco.
- Saldo de cada préstamo (valor otorgado menos abonos).
- Cantidad y suma de préstamos por deudor.
- Cada consulta se publica como vista (`vista_1` … ) y se otorga `SELECT` sobre tablas y vistas a otro usuario.

## Ejecución (Oracle SQL Developer)

| Orden | Script | Contenido |
|-------|--------|-----------|
| 1 | `sql/01_tablas.sql` | Tablas, llaves y restricciones |
| 2 | `sql/02_datos.sql` | Datos de prueba |
| 3 | `sql/03_consultas_vistas_permisos.sql` | Consultas, vistas y `GRANT` |
| 4 | `sql/04_uso_vistas.sql` | Consulta de las vistas |

La documentación con el modelo y los resultados está en [`docs/documentacion.pdf`](docs/documentacion.pdf).
