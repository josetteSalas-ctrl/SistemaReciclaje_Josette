CREATE DATABASE SISTEMAUH;
GO

USE SISTEMAUH;
GO

CREATE TABLE tipo
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);
GO

CREATE TABLE usuario
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    usuario VARCHAR(50) NOT NULL,
    clave VARCHAR(50) NOT NULL,
    nombre VARCHAR(100) NOT NULL
);
GO

CREATE TABLE reciclaje
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    idUsuario INT NOT NULL,
    casa INT NOT NULL DEFAULT 0,
    cantidad FLOAT NOT NULL DEFAULT 0,
    tipo INT NOT NULL,

    CONSTRAINT FK_Reciclaje_Usuario
        FOREIGN KEY (idUsuario) REFERENCES usuario(id),

    CONSTRAINT FK_Reciclaje_Tipo
        FOREIGN KEY (tipo) REFERENCES tipo(id)
);
GO

INSERT INTO tipo (nombre)
VALUES
('Plástico'),
('Vidrio'),
('Papel'),
('Cartón');
GO

INSERT INTO usuario (usuario, clave, nombre)
VALUES
('josette', '1234', 'Josette Salas');
GO

CREATE PROCEDURE sp_listatipos
AS
BEGIN
    SELECT id, nombre
    FROM tipo;
END
GO

CREATE PROCEDURE sp_agregartipo
    @descripcion VARCHAR(50)
AS
BEGIN
    INSERT INTO tipo(nombre)
    VALUES (@descripcion);
END
GO

CREATE PROCEDURE sp_borrartipo
    @id INT
AS
BEGIN
    DELETE FROM tipo
    WHERE id = @id;
END
GO

CREATE PROCEDURE sp_validarusuario
    @usuario VARCHAR(50),
    @clave VARCHAR(50)
AS
BEGIN
    SELECT id, usuario, clave, nombre
    FROM usuario
    WHERE usuario = @usuario
      AND clave = @clave;
END
GO

CREATE PROCEDURE sp_agregarreciclaje
    @idUsuario INT,
    @casa INT,
    @cantidad FLOAT,
    @tipo INT
AS
BEGIN
    INSERT INTO reciclaje (idUsuario, casa, cantidad, tipo)
    VALUES (@idUsuario, @casa, @cantidad, @tipo);
END
GO

CREATE PROCEDURE sp_listarreciclajes
AS
BEGIN
    SELECT 
        r.id AS ID,
        u.nombre AS Usuario,
        r.casa AS Casa,
        r.cantidad AS Cantidad,
        t.nombre AS Material
    FROM reciclaje r
    INNER JOIN usuario u
        ON r.idUsuario = u.id
    INNER JOIN tipo t
        ON r.tipo = t.id
    ORDER BY r.id DESC;
END
GO

CREATE PROCEDURE sp_reportepormaterial
AS
BEGIN
    SELECT 
        t.nombre AS Material,
        SUM(r.cantidad) AS [Total (kg)]
    FROM reciclaje r
    INNER JOIN tipo t
        ON r.tipo = t.id
    GROUP BY t.nombre
    ORDER BY [Total (kg)] DESC;
END
GO