-- consulta 1
-- ¿Cuál es el valor total de préstamos por año? La vista debe tener el año y el valor total de
-- préstamos.
-- • Utilice la opción EXTRACT(year from fecha) para extraer el año
-- • También puede usar para procesar fechas la función TO_CHAR o TO DATE
-- • Asegúrese que en el resultado aparezcan filas de diferentes años

CREATE OR REPLACE VIEW vista_1 AS
    SELECT
        EXTRACT(YEAR FROM fecha) anio,
        SUM(valor_otorgado)      valor_total_prestamos
    FROM
        prestamo
    GROUP BY
        EXTRACT(YEAR FROM fecha)
    ORDER BY
        anio ASC;

-- consulta 2
-- ¿Cuál es el valor total de los préstamos de un año, mes para los bancos? La vista debe tener las
-- columnas nombre banco, año, mes, valor total préstamos otorgados

CREATE OR REPLACE VIEW vista_2 AS
    SELECT
        banco.nombre                       nombre_banco,
        EXTRACT(YEAR FROM prestamo.fecha)  anio,
        EXTRACT(MONTH FROM prestamo.fecha) mes,
        SUM(prestamo.valor_otorgado)       valor_total_prestamos_otorgados
    FROM
             prestamo
        JOIN banco ON prestamo.idbanco = banco.id
    GROUP BY
        banco.nombre,
        EXTRACT(YEAR FROM prestamo.fecha),
        EXTRACT(MONTH FROM prestamo.fecha)
    ORDER BY
        anio ASC,
        mes ASC;

-- consulta 3
-- ¿Cuál es el saldo de cada préstamo? La vista debe tener nombre del deudor, valor otorgado, valor
-- abonado, saldo (diferencia de las anteriores).

CREATE OR REPLACE VIEW vista_3 AS
    SELECT
        deudor.nombre                                   nombre_deudor,
        prestamo.valor_otorgado                         valor_otorgado,
        abono.valor_abono                               valor_abonado,
        ( prestamo.valor_otorgado - abono.valor_abono ) saldo
    FROM
             prestamo
        JOIN deudor ON prestamo.iddeudor = deudor.id
        JOIN abono ON prestamo.id = abono.idprestamo
    ORDER BY
        deudor.nombre ASC;

-- consulta 4
-- Produzca un listado que contenga nombre y cedula del deudor, nombre del banco, fecha y valor del
-- préstamo, ordenado por tipo y numero de documento. 

CREATE OR REPLACE VIEW vista_4 AS
    SELECT
        deudor.nombre     nombre_deudor,
        deudor.tipo_doc   tipo_documento,
        deudor.numero_doc numero_documento,
        banco.nombre      nombre_banco,
        prestamo.fecha,
        prestamo.valor_otorgado
    FROM
             prestamo
        JOIN deudor ON prestamo.iddeudor = deudor.id
        JOIN banco ON prestamo.idbanco = banco.id
    ORDER BY
        deudor.nombre;

-- consulta 5
-- ¿Cuántos préstamos tiene cada deudor? Liste el nombre del deudor, suma total de préstamos.
-- Los deudores que aún no tengan préstamos deben aparecer en el resultado con 0.

CREATE OR REPLACE VIEW vista_5 AS
    SELECT
        deudor.nombre      nombre_deudor,
        COUNT(prestamo.id) AS total_prestamos
    FROM
        deudor
        LEFT JOIN prestamo ON deudor.id = prestamo.iddeudor
    GROUP BY
        deudor.nombre;

-- consulta 6
-- ¿Cuál es el valor total de préstamos por año? Liste el año y el valor total de préstamos. En una
--última fila debe aparecer el valor total de todos los préstamos, esto es, la suma de préstamos de
--todos los años.
CREATE OR REPLACE VIEW vista_6 AS
    SELECT
        EXTRACT(YEAR FROM fecha) AS anio,
        SUM(valor_otorgado)      AS total_prestamos
    FROM
        prestamo
    GROUP BY
        EXTRACT(YEAR FROM fecha)
    UNION ALL
    SELECT
        NULL                AS anio,
        SUM(valor_otorgado) AS total_prestamos
    FROM
        prestamo
    ORDER BY
        anio ASC;

-- consulta 7
-- ¿Qué deudor ha tenido prestamos en todos los bancos que existen? Liste el nombre del deudor.
-- • Asegúrese que en el resultado aparezcan filas
CREATE OR REPLACE VIEW vista_7 AS
    SELECT
        deudor.nombre nombre_deudor
    FROM
             deudor
        JOIN prestamo ON deudor.id = prestamo.iddeudor
    GROUP BY
        deudor.nombre
    HAVING
        COUNT(DISTINCT prestamo.idbanco) = (
            SELECT
                COUNT(*)
            FROM
                banco
        );
                                            
--consulta 8
--¿Cuáles son los bancos que tienen un promedio de préstamos por año mayor al promedio de
--préstamos general por año? Liste el nombre del banco, el año, el promedio general del año
--y el promedio del banco en ese año.
CREATE OR REPLACE VIEW vista_8 AS
    SELECT
        prom_banco.nombre_banco,
        prom_banco.anio,
        round(prom_general.promedio_general, 2) AS promedio_general,
        round(prom_banco.promedio_banco, 2)     AS promedio_banco
    FROM
             (
            SELECT
                banco.nombre                      AS nombre_banco,
                EXTRACT(YEAR FROM prestamo.fecha) AS anio,
                AVG(prestamo.valor_otorgado)      AS promedio_banco
            FROM
                     prestamo
                JOIN banco ON prestamo.idbanco = banco.id
            GROUP BY
                banco.nombre,
                EXTRACT(YEAR FROM prestamo.fecha)
        ) prom_banco
        JOIN (
            SELECT
                EXTRACT(YEAR FROM fecha) AS anio,
                AVG(valor_otorgado)      AS promedio_general
            FROM
                prestamo
            GROUP BY
                EXTRACT(YEAR FROM fecha)
        ) prom_general ON prom_banco.anio = prom_general.anio
    WHERE
        prom_banco.promedio_banco > prom_general.promedio_general
    ORDER BY
        anio ASC;
--Consulta 9 
--Actualice la columna PAGADO de PRESTAMO teniendo en cuenta que se debe asignar ‘SI’ a la
--columna si:
--• Ya se ha pagado totalmente el préstamo, o sea, la suma de los abonos es mayor o igual al
--  valor otorgado.
UPDATE prestamo
SET
    pagado = 'si'
WHERE
    prestamo.id IN (
        SELECT
            abono.idprestamo
        FROM
            abono
        GROUP BY
            abono.idprestamo
        HAVING
            SUM(abono.valor_abono) >= (
                SELECT
                    prestamo.valor_otorgado
                FROM
                    prestamo
                WHERE
                    prestamo.id = abono.idprestamo
            )
    );

CREATE OR REPLACE VIEW vista_9 AS
    SELECT
        *
    FROM
        prestamo;
-- consulta 10
-- Produzca la siguiente tabla que muestra el valor total de los préstamos por año y mes genero del
-- deudor:
--• La última fila tiene los totales de las columnas
--• La última columna tiene los totales por fila

CREATE OR REPLACE VIEW vista_10 AS
    (
        SELECT
            EXTRACT(YEAR FROM prestamo.fecha)  anio,
            EXTRACT(MONTH FROM prestamo.fecha) mes,
            (
                SELECT
                    COUNT(*)
                FROM
                         prestamo pf
                    JOIN deudor df ON pf.iddeudor = df.id
                WHERE
                        df.genero = 'f'
                    AND EXTRACT(YEAR FROM pf.fecha) = EXTRACT(YEAR FROM prestamo.fecha)
                    AND EXTRACT(MONTH FROM pf.fecha) = EXTRACT(MONTH FROM prestamo.fecha)
            )                                  femenino,
            (
                SELECT
                    COUNT(*)
                FROM
                         prestamo pm
                    JOIN deudor dm ON pm.iddeudor = dm.id
                WHERE
                        dm.genero = 'm'
                    AND EXTRACT(YEAR FROM pm.fecha) = EXTRACT(YEAR FROM prestamo.fecha)
                    AND EXTRACT(MONTH FROM pm.fecha) = EXTRACT(MONTH FROM prestamo.fecha)
            )                                  masculino,
            (
                SELECT
                    COUNT(*)
                FROM
                         prestamo pt
                    JOIN deudor dt ON pt.iddeudor = dt.id
                WHERE
                        EXTRACT(YEAR FROM pt.fecha) = EXTRACT(YEAR FROM prestamo.fecha)
                    AND EXTRACT(MONTH FROM pt.fecha) = EXTRACT(MONTH FROM prestamo.fecha)
            )                                  total
        FROM
            prestamo
        GROUP BY
            EXTRACT(YEAR FROM prestamo.fecha),
            EXTRACT(MONTH FROM prestamo.fecha)
    )
    UNION ALL
    (
        SELECT
            NULL AS anio,
            NULL AS mes,
            (
                SELECT
                    COUNT(*)
                FROM
                    prestamo,
                    deudor
                WHERE
                        prestamo.iddeudor = deudor.id
                    AND deudor.genero = 'f'
            )    femenino,
            (
                SELECT
                    COUNT(*)
                FROM
                    prestamo,
                    deudor
                WHERE
                        prestamo.iddeudor = deudor.id
                    AND deudor.genero = 'm'
            )    masculino,
            (
                SELECT
                    COUNT(*)
                FROM
                    prestamo,
                    deudor
                WHERE
                    prestamo.iddeudor = deudor.id
            )    total
        FROM
            prestamo
        WHERE
            ROWNUM = 1
    )
    ORDER BY
        anio,
        mes;
--Permisos
GRANT SELECT ON prestamo TO jpalacio;

GRANT SELECT ON abono TO jpalacio;

GRANT SELECT ON deudor TO jpalacio;

GRANT SELECT ON banco TO jpalacio;

GRANT SELECT ON vista_1 TO jpalacio;

GRANT SELECT ON vista_2 TO jpalacio;

GRANT SELECT ON vista_3 TO jpalacio;

GRANT SELECT ON vista_4 TO jpalacio;

GRANT SELECT ON vista_5 TO jpalacio;

GRANT SELECT ON vista_6 TO jpalacio;

GRANT SELECT ON vista_7 TO jpalacio;

GRANT SELECT ON vista_8 TO jpalacio;

GRANT SELECT ON vista_9 TO jpalacio;

GRANT SELECT ON vista_10 TO jpalacio;