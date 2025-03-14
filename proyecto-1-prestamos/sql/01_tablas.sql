-- creacion de tabla banco
CREATE TABLE banco (
    id     NUMBER(10, 0)
        GENERATED ALWAYS AS IDENTITY,
    nombre VARCHAR2(50) NOT NULL,
    CONSTRAINT banco_pk PRIMARY KEY ( id )
);

-- creacion de tabla deudor
CREATE TABLE deudor (
    id         NUMBER(10, 0)
        GENERATED ALWAYS AS IDENTITY,
    nombre     VARCHAR2(50) NOT NULL,
    tipo_doc   VARCHAR2(2) NOT NULL,
    numero_doc NUMBER(10, 0) NOT NULL,
    genero     CHAR(1) NOT NULL CHECK ( genero IN ( 'm', 'f' ) ),
    CONSTRAINT deudor_pk PRIMARY KEY ( id ),
    CONSTRAINT deduor_docs_u UNIQUE ( tipo_doc,
                                      numero_doc )
);

-- creacion de tabla prestamo
CREATE TABLE prestamo (
    id             NUMBER(10, 0)
        GENERATED ALWAYS AS IDENTITY,
    iddeudor       NUMBER(10, 0) NOT NULL,
    idbanco        NUMBER(10, 0) NOT NULL,
    fecha          DATE DEFAULT sysdate NOT NULL,
    valor_otorgado NUMBER(15, 2) DEFAULT 0 NOT NULL CHECK ( valor_otorgado >= 0 ),
    pagado         VARCHAR2(2) DEFAULT 'no' NOT NULL CHECK ( pagado IN ( 'si', 'no' ) ),
    CONSTRAINT prestamo_pk PRIMARY KEY ( id ),
    CONSTRAINT prestamo_deudor_fk FOREIGN KEY ( iddeudor )
        REFERENCES deudor ( id ),
    CONSTRAINT prestamo_banco_fk FOREIGN KEY ( idbanco )
        REFERENCES banco ( id ),
    CONSTRAINT prestamo_id_u UNIQUE ( idbanco,
                                      iddeudor,
                                      fecha )
);

-- creacion de tabla abono
CREATE TABLE abono (
    id          NUMBER(10, 0)
        GENERATED ALWAYS AS IDENTITY,
    idprestamo  NUMBER(10, 0) NOT NULL,
    fecha       DATE DEFAULT sysdate NOT NULL,
    valor_abono NUMBER(15, 2) DEFAULT 0 NOT NULL CHECK ( valor_abono >= 0 ),
    CONSTRAINT abono_pk PRIMARY KEY ( id ),
    CONSTRAINT abono_prestamo_fk FOREIGN KEY ( idprestamo )
        REFERENCES prestamo ( id )
);