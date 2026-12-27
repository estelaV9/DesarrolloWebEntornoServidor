DROP DATABASE IF EXISTS databaseCubeX;
CREATE DATABASE databaseCubeX;
USE databaseCubeX;

CREATE TABLE rol (
    rol_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE usuario (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    dni CHAR(9) NOT NULL UNIQUE,
    direccion VARCHAR(100) NOT NULL,
    imagen VARCHAR(255) DEFAULT NULL,
    password CHAR(32) NOT NULL, -- MD5 OCUPA 32 CARACTERES
    estado BOOLEAN NOT NULL DEFAULT TRUE,
    id_rol INT NOT NULL,
    FOREIGN KEY (id_rol) REFERENCES rol(rol_id)
);

CREATE TABLE time_training (
    time_training_id INT PRIMARY KEY AUTO_INCREMENT,
    scramble TEXT NOT NULL,
    time_in_seconds DECIMAL(7,3) NOT NULL,
    comments TEXT,
    penalty ENUM("none", "DNF", "+2") NOT NULL DEFAULT "none",
    registration_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- PROCEDIMIENTO INTERNO
DELIMITER //
CREATE PROCEDURE procedimiento_insertar_tiempo_entrenamiento(
    IN p_scramble TEXT,
    IN p_time_in_seconds DECIMAL(7,3),
    IN p_comments TEXT,
    IN p_penalty ENUM("none", "DNF", "+2"),
    IN p_registration_date TIMESTAMP
)
BEGIN
    INSERT INTO time_training (scramble, time_in_seconds, comments, penalty, registration_date)
    VALUES (
        p_scramble,
        p_time_in_seconds,
        p_comments,
        IF(p_penalty IS NULL, "none", p_penalty), -- SI ES NULO PONE "NONE", SI NO EL VALOR
        IF(p_registration_date IS NULL, CURRENT_TIMESTAMP, p_registration_date) -- SI ES NULO PONE LA FECHA DE HOY, SI NO EL VALOR
    );
END //
DELIMITER ;


-- INSERTAR VALORES
INSERT INTO rol (nombre) VALUES ('Administrador'), ('Usuario');

INSERT INTO usuario (nombre, apellidos, dni, direccion, password, id_rol)
VALUES ('admin', 'admin', '12345678A', 'direccion', MD5('admin'), 1);

INSERT INTO time_training (scramble, time_in_seconds, penalty, registration_date) VALUES
('R'' U2 F2 D2 U2 L B2 R'' B2 L2 R'' U'' R2 B L U2 R'' B2 U L''', 12.185, 'none', '2023-09-16 11:05:06'),
('F2 L2 B'' R2 D2 B'' R2 F'' L2 F U2 F2 U B'' F R2 U R F2 D''', 19.348, 'none', '2023-11-04 18:22:14'),
('L2 D2 B2 L2 U'' B2 F2 L2 U'' B2 L2 U R'' B'' F2 R2 U2 R2 U B L R''', 16.576, 'none', '2024-01-19 09:41:02'),
('R U F2 D'' F U L B R D2 L2 F D2 B U2 R2 D2 R2 B'' L2 F', 17.288, 'none', '2024-02-28 16:12:39'),
('L U D'' L B L U'' R'' D'' R2 D2 B'' D2 F'' D2 B2 D2 L2 U2 L2 F2', 17.324, 'none', '2024-04-11 20:05:51'),
('B'' L2 U2 B D2 F U2 B'' D2 B2 R2 D'' F L B'' R D2 U B'' R2', 14.520, 'none', '2024-05-23 12:33:18'),
('R'' F B R'' D2 F'' D2 F'' L U L2 U'' F2 U'' F2 L2 F2 U F2 D L2', 19.353, 'none', '2024-07-07 19:48:27'),
('D2 R'' L2 U'' R D2 F D L'' D2 L2 F'' R2 D2 B R2 U2 R2 F'' U2 B', 18.768, 'none', '2024-08-15 10:15:44'),
('D F2 L2 B2 F2 D R2 U2 B2 R2 D U'' R D2 U'' L'' F L D F R', 17.052, 'none', '2024-10-02 21:09:11'),
('R2 B2 U'' B2 R2 F2 R2 U R2 F2 D2 U'' R'' D2 U'' R'' F R D2 L'' D F', 21.049, 'none', '2024-11-29 17:54:03'),
('L2 F2 D2 F'' D2 R2 B U2 R2 B F'' D2 U'' L'' D'' U2 L2 D U2 R2 U''', 18.482, 'none', '2025-01-14 08:27:36'),
('U L'' D F U F2 L'' F R'' F R2 F'' B2 U2 R2 U2 D2 B2 R2 F L2', 14.974, 'none', '2025-03-08 15:19:50'),
('L2 B2 L2 R2 U2 L2 D'' R2 U2 B2 D F2 L'' R F'' U R U'' R F R D''', 16.901, 'none', '2025-04-26 11:44:22'),
('R2 F2 U'' B L F L F2 D F2 D R2 U B2 R2 U2 F2 U', 15.848, 'none', '2025-06-18 19:03:09'),
('D2 U2 L B2 R'' B2 D2 L B2 L D2 R'' D R'' B'' F2 U'' F'' L2 R2 D', 21.714, 'none', '2025-08-05 22:31:47'),
('D2 U2 R2 F'' D2 F'' R2 F2 U2 F'' D2 R'' D'' U F D'' F2 L2 F R U', 18.218, 'none', '2025-09-21 14:16:28'),
('R2 D'' R2 B2 U L2 U'' L2 F2 U'' L2 U R B D2 B R'' B'' R2 F'' L U''', 16.798, 'none', '2025-11-12 18:50:12'),
('B'' U R2 D R2 B2 D'' F'' R'' F2 R2 F U2 B'' U2 R2 F2 D2 R2 F', 12.685, 'none', '2026-02-03 10:08:55'),
('B2 L2 B2 L2 D2 U2 F L2 U2 F L2 B R'' B'' D'' U2 B R'' U'' F D'' R''', 18.132, 'none', '2026-06-19 17:25:41'),
('U2 F L2 U2 L2 B'' L2 F'' R2 U2 L2 F2 L'' R'' F'' D R B D2 U F2 D''', 19.689, 'none', '2026-10-27 20:11:30');