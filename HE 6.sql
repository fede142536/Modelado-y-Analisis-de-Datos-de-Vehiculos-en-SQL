create database HE6;
use he6;

-- Inserción de tablas --

CREATE TABLE MARCA
(
  ID_marca INT NOT null auto_increment,
  Nombre VARCHAR(100) NOT NULL,
  PRIMARY KEY (ID_marca)
);

CREATE TABLE COMBUSTIBLE
(
  ID_combustible INT NOT null auto_increment,
  Tipo VARCHAR(100) NOT NULL,
  PRIMARY KEY (ID_combustible)
);

CREATE TABLE CARROCERIA
(
  ID_carroceria INT NOT null auto_increment,
  Nombre_carroceria VARCHAR(100) NOT NULL,
  Asientos INT NOT NULL,
  ID_marca INT NOT NULL,
  PRIMARY KEY (ID_carroceria),
  FOREIGN KEY (ID_marca) REFERENCES MARCA(ID_marca)
);

CREATE TABLE MOTOR
(
  ID_motor INT NOT null auto_increment,  
  Nombre_motor VARCHAR(100) NOT NULL,
  Potencia INT NOT NULL,
  CC INT NOT NULL,
  ID_marca INT NOT NULL,
  ID_combustible int not null,
  PRIMARY KEY (ID_motor),
  FOREIGN KEY (ID_marca) REFERENCES MARCA(ID_marca),
  FOREIGN KEY (ID_combustible) REFERENCES COMBUSTIBLE(ID_combustible)
);

CREATE TABLE CHASIS
(
  ID_chasis INT NOT null auto_increment,
  Nombre_chasis VARCHAR(100) NOT NULL,
  Ejes INT NOT NULL,
  PRIMARY KEY (ID_chasis)
);

CREATE TABLE VEHICULO
(
  ID_vehiculo INT NOT null auto_increment,
  Nombre_vehiculo VARCHAR(100) NOT NULL,
  Anio INT NOT NULL, 
  ID_carroceria INT NOT NULL,
  ID_motor INT NOT NULL,
  ID_chasis INT NOT NULL,
  ID_marca INT NOT NULL,
  PRIMARY KEY (ID_vehiculo),
  FOREIGN KEY (ID_carroceria) REFERENCES CARROCERIA(ID_carroceria),
  FOREIGN KEY (ID_motor) REFERENCES MOTOR(ID_motor),
  FOREIGN KEY (ID_chasis) REFERENCES CHASIS(ID_chasis),
  FOREIGN KEY (ID_marca) REFERENCES MARCA(ID_marca)
);



-- Ejercicio 2: Ingreso de datos --

insert into marca (nombre) values
('CUMMINS'),
('CHEVROLET'),
('TOYOTA'),
('FORD'),
('IVECO'),
('MERCEDES'),
('PEUGEOT'),
('RENAULT'),
('PENTAPOL'),
('MWM');

insert into COMBUSTIBLE (Tipo) values
('NAFTA'),
('GASOIL');

insert into carroceria (Nombre_carroceria, Asientos, ID_marca) values 
('HATCHBACK 5 PUERTAS', 3, 2),
('SEDAN 5 PUERTAS', 3, 3),
('UTILITARIO', 3, 7),
('PICK-UP CABINA DOBLE', 3, 3),
('PICK-UP CABINA DOBLE', 3,3),
('PICK-UP CABINA SIMPLE', 2,3),
('CHASIS CON CABINA', 1, 6),
('CHASIS CON CABINA', 2,4),
('PICK-UP CABINA SIMPLE', 2,2),
('FURGON', 5,6),
('HATCHBACK 5 PUERTAS', 3,8),
('FURGON', 2,5);



insert into chasis (Nombre_chasis, Ejes) values 
('ORIGINAL', 2),
('ORIGINAL', 2),
('ORIGINAL', 2),
('ORIGINAL', 2),
('ORIGINAL', 2),
('ORIGINAL', 2),
('LARG. PARALELOS', 3),
('BARANDA BAJA', 3),
('ORIGINAL', 2),
('ORIGINAL', 2),
('ORIGINAL', 2),
('UTILITARIO', 3);

insert into motor (Nombre_motor, CC, Potencia, ID_marca, ID_combustible) values
('1.4 8V', 1398, 95, 2,1 ),
('1.8 VVTI', 1799, 25, 3,1),
('1.9 DCI', 1899, 115, 7,2),
('3.0 TD', 2992, 145, 3,2),
('2.8 TDI', 2799, 170, 3,2),
('2.8 TDI', 2799, 170, 3,2),
('OM 352', 5675, 140, 6,2),
('ISBE P5', 5800, 220, 4,2),
('2.8 TDCI', 2860, 180, 2,2),
('2.2 CDI', 2193, 132, 6,2),
('1.6 16V', 1599, 115, 8,1),
('2.5 TD', 2489, 150, 5,2);

insert into vehiculo (Nombre_vehiculo, anio, ID_carroceria, ID_chasis, ID_motor, ID_marca) values
('ONIX LTZ', 2012, 3, 2,2,2),
('COROLLA XLI', 1999, 6, 3, 3, 3),
('PARTNER FURGON', 1999, 7, 3, 7, 7),
('HILUX SRV 4X4', 1995, 4, 3, 3, 3),
('HILUX SRX 4X4', 2008, 4,3,3,3),
('HILUX SR 4X2', 2008, 5,3,3,3),
('LS1114/36', 1971, 1,2,1,6),
('CARGO 1730', 1992, 1,1,1,4),
('S10 CD', 1995, 5,3,10,2),
('SPRINTER 515 CDI-CH', 2000, 2,3,6,6),
('SANDERO EXPRESSION', 2016, 3,3,8,8),
('TURBO DAILY', 1998, 2,4,5,5);

-- Tabla general (Imagen) --

SELECT 
    V.ID_vehiculo AS id_modelo_vehiculo,
    V.Nombre_vehiculo AS nombre_modelo,
    V.Anio AS año,
    CA.Nombre_carroceria AS nombre_carroceria,
    CA.Asientos AS asientos,
    V.ID_carroceria AS id_carroceria,
    V.ID_chasis AS id_chasis,
    CH.Nombre_chasis AS nombre_chasis,
    CH.Ejes AS ejes,
    M.Nombre_motor AS nombre_motor,
    M.CC AS cilindrada,
    M.Potencia AS potencia,
    CO.Tipo AS combustible,
    CA.ID_marca AS id_marca_carroceria,
    M.ID_marca AS id_marca_motor,
    V.ID_marca AS id_marca_vehiculo
FROM VEHICULO V
INNER JOIN CARROCERIA CA ON V.ID_carroceria = CA.ID_carroceria
INNER JOIN CHASIS CH ON V.ID_chasis = CH.ID_chasis
INNER JOIN MOTOR M ON V.ID_motor = M.ID_motor
INNER JOIN COMBUSTIBLE CO ON M.ID_combustible = CO.ID_combustible
ORDER BY V.ID_vehiculo;

-- Ejercicio 3 --

-- a) Obtener el nombre del modelo junto al nombre del motor y el combustible de aquellos vehículos lanzados después del año 2000.

SELECT V.Nombre_vehiculo, M.Nombre_motor, C.Tipo AS Combustible
FROM VEHICULO V
INNER JOIN MOTOR M ON V.ID_motor = M.ID_motor
INNER JOIN COMBUSTIBLE C ON M.ID_combustible = C.ID_combustible
WHERE V.Anio > 2000;

-- b) Obtener una lista con los nombres de los modelos y su potencia de aquellos vehículos que tengan chasis original,
-- ordenados de manera ascendente según dicha potencia.

select v.Nombre_vehiculo as Modelo, M.Potencia as Potencia_Ascendente
from vehiculo V
inner join motor M on V.ID_motor = M.ID_motor
inner join chasis C on V.ID_chasis = C.ID_chasis
WHERE C.Nombre_chasis = 'ORIGINAL'
ORDER BY M.Potencia ASC;

-- c) Obtener el promedio de cilindradas de los motores agrupados por su tipo de combustible.

SELECT CO.Tipo AS Tipo_Combustible, AVG(M.CC) AS Promedio_Cilindrada
FROM MOTOR M
INNER JOIN COMBUSTIBLE CO ON M.ID_combustible = CO.ID_combustible
GROUP BY CO.ID_combustible, CO.Tipo;

-- d) Actualizar el nombre del combustible GASOIL por DIESEL.

UPDATE combustible
SET Tipo = 'DIESEL'
WHERE Tipo = 'GASOIL';

select * from combustible;

-- e) Eliminar los modelos de vehículo con mayor y con menor potencia registrados.

DELETE FROM VEHICULO
WHERE ID_motor IN (
    SELECT ID_motor FROM MOTOR 
    WHERE Potencia = (SELECT MAX(Potencia) FROM MOTOR)
       OR Potencia = (SELECT MIN(Potencia) FROM MOTOR)
);
select * from vehiculo;
