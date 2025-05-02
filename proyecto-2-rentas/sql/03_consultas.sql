--Consulta 1
--Cantidad Total de propiedades rentadas por cliente por períodos (mes, año)
CREATE OR REPLACE VIEW vista_1 AS
    SELECT
        u.nombre union u.APELLIDO AS cliente,
    EXTRACT(YEAR FROM c.FECHA_INICIO) AS año,
    EXTRACT(MONTH FROM c.FECHA_INICIO) AS mes,
    COUNT(*) AS propiedades_rentadas
FROM 
    USUARIO u
JOIN 
    CLIENTE cl ON u.ID_USUARIO = cl.ID_USUARIO
JOIN 
    SOLICITUD_RENTA sr ON cl.ID_USUARIO = sr.ID_USUARIO
JOIN 
    CONTRATO c ON sr.ID_SOLICITUD = c.ID_SOLICITUD_RENTA
WHERE 
    sr.ESTADO_SOLICITUD = 'Aprobado'
GROUP BY 
    u.NOMBRE, u.APELLIDO, EXTRACT(YEAR FROM c.FECHA_INICIO), EXTRACT(MONTH FROM c.FECHA_INICIO)
ORDER BY 
    año, mes, cliente;
    
--Consulta 2 
--Suma total pagada a los dueños por las rentas de sus propiedades (suma del valor de renta
--estipulado) por períodos
create or replace view VISTA_2 as   
SELECT 
    u.NOMBRE union u.APELLIDO AS dueño,
    EXTRACT(YEAR FROM c.FECHA_INICIO) AS año,
    EXTRACT(MONTH FROM c.FECHA_INICIO) AS mes,
    SUM(c.VTR) AS total_pagado_a_dueño
FROM 
    USUARIO u
JOIN 
    PROPIEDAD p ON u.ID_USUARIO = p.ID_USUARIO
JOIN 
    SOLICITUD_RENTA sr ON p.ID_PROPIEDAD = sr.ID_PROPIEDAD
JOIN 
    CONTRATO c ON sr.ID_SOLICITUD = c.ID_SOLICITUD_RENTA
WHERE 
    sr.ESTADO_SOLICITUD = 'Aprobado'
GROUP BY 
    u.NOMBRE, u.APELLIDO, EXTRACT(YEAR FROM c.FECHA_INICIO), EXTRACT(MONTH FROM c.FECHA_INICIO)
ORDER BY 
    año, mes, dueño;
    
--Consulta 3
--Suma y cantidad de rentas por cliente, por período.
create or replace view VISTA_3 as  
SELECT 
    u.NOMBRE union u.APELLIDO AS cliente,
    EXTRACT(YEAR FROM c.FECHA_INICIO) AS año,
    EXTRACT(MONTH FROM c.FECHA_INICIO) AS mes,
    COUNT(*) AS cantidad_rentas,
    SUM(c.VTP) AS total_pagado
FROM 
    USUARIO u
JOIN 
    CLIENTE cl ON u.ID_USUARIO = cl.ID_USUARIO
JOIN 
    SOLICITUD_RENTA sr ON cl.ID_USUARIO = sr.ID_USUARIO
JOIN 
    CONTRATO c ON sr.ID_SOLICITUD = c.ID_SOLICITUD_RENTA
WHERE 
    sr.ESTADO_SOLICITUD = 'Aprobado'
GROUP BY 
    u.NOMBRE, u.APELLIDO, EXTRACT(YEAR FROM c.FECHA_INICIO), EXTRACT(MONTH FROM c.FECHA_INICIO)
ORDER BY 
    año, mes,
cliente;
    
--Consulta 4
--Número total de rentas por país, departamento, municipio y ubicación (location)
CREATE OR REPLACE VIEW vista_4 AS
    SELECT
        u.pais,
        u.departamento,
        u.ciudad,
        COUNT(*) AS total_rentas
    FROM
             ubicacion u
        JOIN propiedad       p ON u.id_ubicacion = p.id_ubicacion
        JOIN solicitud_renta sr ON p.id_propiedad = sr.id_propiedad
        JOIN contrato        c ON sr.id_solicitud = c.id_solicitud_renta
    WHERE
        sr.estado_solicitud = 'Aprobado'
    GROUP BY
        u.pais,
        u.departamento,
        u.ciudad
    ORDER BY
        u.pais,
        u.departamento,
        u.ciudad;
    
--Consulta 5
--Reporte por periodos (año, mes) de Impuestos que se deben pagar por cada renta. 
CREATE OR REPLACE VIEW vista_5 AS
    SELECT
        c.id_contrato,
        EXTRACT(YEAR FROM c.fecha_inicio)       AS año,
        EXTRACT(MONTH FROM c.fecha_inicio)      AS mes,
        i.tipo_impuesto,
        i.porcentaje_impuesto,
        ( c.vtr * i.porcentaje_impuesto / 100 ) AS valor_impuesto
    FROM
             contrato c
        JOIN contrato_impuesto ci ON c.id_contrato = ci.id_contrato
        JOIN impuesto          i ON ci.id_impuesto = i.id_impuesto
    ORDER BY
        año,
        mes,
        c.id_contrato;
    
--Consulta 6
--¿Cuáles son los tipos de propiedades más rentadas?
CREATE OR REPLACE VIEW vista_6 AS
    SELECT
        p.tipo_propiedad,
        COUNT(*) AS cantidad_rentas
    FROM
             propiedad p
        JOIN solicitud_renta sr ON p.id_propiedad = sr.id_propiedad
    WHERE
        sr.estado_solicitud = 'Aprobado'
    GROUP BY
        p.tipo_propiedad
    ORDER BY
        cantidad_rentas DESC;

--Conulsta 7
--Totales de rentas por periodo con impuestos.
CREATE OR REPLACE VIEW vista_7 AS
    SELECT
        EXTRACT(YEAR FROM c.fecha_inicio)  AS año,
        EXTRACT(MONTH FROM c.fecha_inicio) AS mes,
        COUNT(*)                           AS cantidad_rentas,
        SUM(c.vtr)                         AS total_rentas,
        SUM(c.vtp - c.vtr)                 AS total_impuestos
    FROM
        contrato c
    GROUP BY
        EXTRACT(YEAR FROM c.fecha_inicio),
        EXTRACT(MONTH FROM c.fecha_inicio)
    ORDER BY
        año,
        mes;
--Consulta 8
--Totales de comisiones pagadas por periodo 
CREATE OR REPLACE VIEW vista_8 AS
    SELECT
        EXTRACT(YEAR FROM c.fecha_inicio)         AS año,
        EXTRACT(MONTH FROM c.fecha_inicio)        AS mes,
        co.tipo_comision,
        SUM(co.porcentaje_comision * c.vtr / 100) AS total_comision
    FROM
             contrato c
        JOIN contrato_comision cc ON c.id_contrato = cc.id_contrato
        JOIN comision          co ON cc.id_comision = co.id_comision
    GROUP BY
        EXTRACT(YEAR FROM c.fecha_inicio),
        EXTRACT(MONTH FROM c.fecha_inicio),
        co.tipo_comision
    ORDER BY
        año,
        mes,
        co.tipo_comision;
