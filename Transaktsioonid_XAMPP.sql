CREATE DATABASE IKTpv25_1_Transaktsioonid;
USE IKTpv25_1_Transaktsioonid;

SET SESSION sql_mode = 'STRICT_ALL_TABLES';

CREATE TABLE tblMailingAddress
(
    AddressId INT PRIMARY KEY NOT NULL,
    EmployeeNumber INT,
    HouseNumber VARCHAR(50),
    StreetAddress VARCHAR(50),
    City VARCHAR(10),
    PostalCode VARCHAR(50)
);

CREATE TABLE tblPhysicalAddress
(
    AddressId INT PRIMARY KEY NOT NULL,
    EmployeeNumber INT,
    HouseNumber VARCHAR(50),
    StreetAddress VARCHAR(50),
    City VARCHAR(10),
    PostalCode VARCHAR(50)
);

INSERT INTO tblMailingAddress
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

INSERT INTO tblPhysicalAddress
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

DELIMITER //
CREATE PROCEDURE spUpdateAddress()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        GET DIAGNOSTICS CONDITION 1 @viga = MESSAGE_TEXT;
        SELECT @viga AS Viga;
    END;

    START TRANSACTION;

    UPDATE tblMailingAddress
    SET City = 'LONDON'
    WHERE EmployeeNumber = 101;

    UPDATE tblPhysicalAddress
    SET City = 'LONDON'
    WHERE EmployeeNumber = 101;

    COMMIT;
END //
DELIMITER ;

CALL spUpdateAddress();

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

DROP PROCEDURE IF EXISTS spUpdateAddress;

DELIMITER //
CREATE PROCEDURE spUpdateAddress()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        GET DIAGNOSTICS CONDITION 1 @viga = MESSAGE_TEXT;
        SELECT @viga AS Viga;
    END;

    START TRANSACTION;

    UPDATE tblMailingAddress
    SET City = 'LONDON12'
    WHERE EmployeeNumber = 101;

    UPDATE tblPhysicalAddress
    SET City = 'LONDON LONDON'
    WHERE EmployeeNumber = 101;

    COMMIT;
END //
DELIMITER ;

CALL spUpdateAddress();

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

UPDATE tblMailingAddress
SET City = 'LONDON12'
WHERE EmployeeNumber = 101;

UPDATE tblPhysicalAddress
SET City = 'LONDON LONDON'
WHERE EmployeeNumber = 101;

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

CREATE TABLE tblArveldusarve
(
    KontoId INT PRIMARY KEY NOT NULL,
    KliendiNr INT,
    Omanik VARCHAR(30),
    Saldo DECIMAL(10,2) CHECK (Saldo >= 0)
);

CREATE TABLE tblHoiusarve
(
    KontoId INT PRIMARY KEY NOT NULL,
    KliendiNr INT,
    Omanik VARCHAR(30),
    Saldo DECIMAL(10,2) CHECK (Saldo >= 0)
);

INSERT INTO tblArveldusarve
VALUES (1, 201, 'Mari Maasikas', 500.00);

INSERT INTO tblHoiusarve
VALUES (1, 201, 'Mari Maasikas', 1000.00);

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

DELIMITER //
CREATE PROCEDURE spUlekanne()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        GET DIAGNOSTICS CONDITION 1 @viga = MESSAGE_TEXT;
        SELECT @viga AS Viga;
    END;

    START TRANSACTION;

    UPDATE tblHoiusarve
    SET Saldo = Saldo + 200
    WHERE KliendiNr = 201;

    UPDATE tblArveldusarve
    SET Saldo = Saldo - 200
    WHERE KliendiNr = 201;

    COMMIT;
END //
DELIMITER ;

CALL spUlekanne();

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

DROP PROCEDURE IF EXISTS spUlekanne;

DELIMITER //
CREATE PROCEDURE spUlekanne()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        GET DIAGNOSTICS CONDITION 1 @viga = MESSAGE_TEXT;
        SELECT @viga AS Viga;
    END;

    START TRANSACTION;

    UPDATE tblHoiusarve
    SET Saldo = Saldo + 1000
    WHERE KliendiNr = 201;

    UPDATE tblArveldusarve
    SET Saldo = Saldo - 1000
    WHERE KliendiNr = 201;

    COMMIT;
END //
DELIMITER ;

CALL spUlekanne();

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

UPDATE tblHoiusarve
SET Saldo = Saldo + 1000
WHERE KliendiNr = 201;

UPDATE tblArveldusarve
SET Saldo = Saldo - 1000
WHERE KliendiNr = 201;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

UPDATE tblArveldusarve
SET Saldo = 300.00
WHERE KliendiNr = 201;

UPDATE tblHoiusarve
SET Saldo = 1200.00
WHERE KliendiNr = 201;

DROP PROCEDURE IF EXISTS spUlekanne;

DELIMITER //
CREATE PROCEDURE spUlekanne(IN p_Summa DECIMAL(10,2))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        GET DIAGNOSTICS CONDITION 1 @viga = MESSAGE_TEXT;
        SELECT @viga AS Viga;
    END;

    START TRANSACTION;

    UPDATE tblHoiusarve
    SET Saldo = Saldo + p_Summa
    WHERE KliendiNr = 201;

    UPDATE tblArveldusarve
    SET Saldo = Saldo - p_Summa
    WHERE KliendiNr = 201;

    COMMIT;
END //
DELIMITER ;

CALL spUlekanne(50);

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

CREATE TABLE tblKohad
(
    KohtId INT PRIMARY KEY NOT NULL,
    Rida INT,
    KohaNr INT,
    Staatus VARCHAR(10)
);

CREATE TABLE tblPiletid
(
    PiletId INT PRIMARY KEY NOT NULL,
    KohtId INT,
    Ostja VARCHAR(30) NOT NULL,
    Hind DECIMAL(5,2) CHECK (Hind > 0)
);

INSERT INTO tblKohad VALUES
(1, 1, 1, 'Müüdud'),
(2, 1, 2, 'Müüdud'),
(3, 1, 3, 'Müüdud'),
(4, 1, 4, 'Vaba'),
(5, 1, 5, 'Vaba');

INSERT INTO tblPiletid VALUES
(1, 1, 'Mari Maasikas', 8.50),
(2, 2, 'Jüri Juurikas', 8.50),
(3, 3, 'Kati Karu', 6.00);

SELECT * FROM tblKohad;
SELECT * FROM tblPiletid;

DELIMITER //
CREATE PROCEDURE spMuuPilet(
    IN p_PiletId INT,
    IN p_KohtId INT,
    IN p_Ostja VARCHAR(30),
    IN p_Hind DECIMAL(5,2)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        GET DIAGNOSTICS CONDITION 1 @viga = MESSAGE_TEXT;
        SELECT @viga AS Viga;
    END;

    START TRANSACTION;

    UPDATE tblKohad
    SET Staatus = 'Müüdud'
    WHERE KohtId = p_KohtId;

    INSERT INTO tblPiletid
    VALUES (p_PiletId, p_KohtId, p_Ostja, p_Hind);

    COMMIT;
END //
DELIMITER ;

CALL spMuuPilet(4, 4, 'Mati Mets', 8.50);

SELECT * FROM tblKohad;
SELECT * FROM tblPiletid;

CALL spMuuPilet(5, 5, 'Liis Lepp', -5);

SELECT * FROM tblKohad;
SELECT * FROM tblPiletid;

UPDATE tblKohad
SET Staatus = 'Müüdud'
WHERE KohtId = 5;

INSERT INTO tblPiletid
VALUES (5, 5, 'Liis Lepp', -5);

SELECT * FROM tblKohad;
SELECT * FROM tblPiletid;
