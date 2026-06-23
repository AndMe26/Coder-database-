create database riwi;
use riwi;
-- =========================================================
-- Esquema: Academia de Coders
-- MySQL 8.0.46
-- =========================================================

-- 1. Tabla: tipos_de_documentos
CREATE TABLE tipos_de_documentos (
    id TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    abreviatura VARCHAR(10) NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uq_tipos_documento_nombre (nombre),
    UNIQUE KEY uq_tipos_documento_abreviatura (abreviatura)
);

-- 2. Tabla: indicativos_internacional
CREATE TABLE indicativos_internacional (
    id SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
    codigo VARCHAR(4) NOT NULL,
    pais VARCHAR(100) NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uq_indicativo_pais (pais)
);

-- 3. Tabla: cohortes
CREATE TABLE cohortes (
    id SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    PRIMARY KEY (id)
);

-- 4. Tabla: clanes
CREATE TABLE clanes (
    id SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    PRIMARY KEY (id)
);

-- 5. Tabla: coders (tabla principal, depende de las 4 anteriores)
CREATE TABLE coders (
    id INT NOT NULL AUTO_INCREMENT,
    nombre_completo VARCHAR(255) NOT NULL,
    correo VARCHAR(255) NOT NULL,
    id_tipo_de_documento TINYINT UNSIGNED NOT NULL,
    numero_de_documento VARCHAR(20) NOT NULL,
    id_indicativo_internacional SMALLINT UNSIGNED NOT NULL,
    numero_celular VARCHAR(15) NOT NULL,
    telefono_fijo VARCHAR(15) NULL,
    id_clan SMALLINT UNSIGNED NOT NULL,
    id_cohorte SMALLINT UNSIGNED NOT NULL,
    jornada ENUM('am', 'pm', 'intermedio') NOT NULL,
    genero ENUM('F', 'M', 'Prefiero no decirlo') NOT NULL,
    fecha_de_nacimiento DATE NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uq_coders_correo (correo),
    CONSTRAINT fk_coders_tipo_documento
        FOREIGN KEY (id_tipo_de_documento) REFERENCES tipos_de_documentos (id),
    CONSTRAINT fk_coders_indicativo
        FOREIGN KEY (id_indicativo_internacional) REFERENCES indicativos_internacional (id),
    CONSTRAINT fk_coders_clan
        FOREIGN KEY (id_clan) REFERENCES clanes (id),
    CONSTRAINT fk_coders_cohorte
        FOREIGN KEY (id_cohorte) REFERENCES cohortes (id)
);