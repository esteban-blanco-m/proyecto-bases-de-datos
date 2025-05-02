# Proyecto 2 – Agencia de rentas de propiedades

Modelo completo en Oracle 21c para una agencia que alquila propiedades: usuarios y clientes, visitas, solicitudes de renta, contratos con servicios, comisiones e impuestos, y pagos con tarjeta o bono. Se diseñó con Oracle SQL Developer Data Modeler (modelo entidad-relación → relacional → físico) e incluye datos de prueba y consultas de reportes.

![Modelo físico](modelo/fisico.png)

```mermaid
erDiagram
    USUARIO ||--|| CLIENTE : es
    CLIENTE }o--o{ PROPIEDAD : "visita (LISTA_VISITAS)"
    UBICACION ||--o{ PROPIEDAD : ubica
    AGENCIA ||--o{ PROPIEDAD : registra
    CLIENTE ||--o{ SOLICITUD_RENTA : solicita
    PROPIEDAD ||--o{ SOLICITUD_RENTA : recibe
    SOLICITUD_RENTA ||--|| CONTRATO : autoriza
    CONTRATO ||--|| INQUILINO : tiene
    CONTRATO }o--o{ SERVICIO : incluye
    CONTRATO }o--o{ COMISION : genera
    CONTRATO }o--o{ IMPUESTO : aplica
    CONTRATO ||--o{ PAGO : recibe
    TARJETA ||--o{ PAGO : paga
    BONO ||--o| PAGO : paga
```

## Reportes

1. Propiedades rentadas por cliente y período (mes, año).
2. Total pagado a los dueños por período.
3. Suma y cantidad de rentas por cliente y período.
4. Rentas por país, departamento y ciudad.
5. Impuestos a pagar por renta y período.
6. Tipos de propiedad más rentados.
7. Totales de rentas con impuestos y comisiones pagadas por período.

## Ejecución (Oracle SQL Developer)

| Orden | Script | Contenido |
|-------|--------|-----------|
| 1 | `sql/01_modelo.ddl` | Tablas y restricciones generadas por Data Modeler |
| 2 | `sql/02_datos.sql` | Datos de prueba (ficticios) |
| 3 | `sql/03_consultas.sql` | Consultas de reportes |
| 4 | `sql/04_vistas.sql` | Vistas |

Los modelos están en [`modelo/`](modelo) y el diccionario de datos y los resultados en [`docs/`](docs).
