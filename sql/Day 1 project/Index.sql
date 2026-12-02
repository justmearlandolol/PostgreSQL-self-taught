--- SQL Syntax explaination is in explaination.md
DROP TABLE IF EXISTS CERTIFICATION;
DROP TABLE IF EXISTS MECHANIC;
DROP TABLE IF EXISTS CUSTOMER;
DROP TABLE IF EXISTS PEOPLE;
DROP TABLE IF EXISTS PEOPLE CASCADE;

CREATE TABLE CUSTOMER (
    CustomerID INTEGER PRIMARY KEY,
    CustomerName CHAR(30),
    StreetAddr CHAR(30),
    City CHAR(25),
    States CHAR(2),
    PostalCode CHAR(10),
    ContactName CHAR(30)
);

CREATE TABLE MECHANIC (
EmployeeID INTEGER PRIMARY KEY,
FirstName CHAR(15),
LastName CHAR(20),
StreetAddr CHAR(30),
City CHAR(25),
States CHAR (2),
PostalCode CHAR (10),
JobTitle CHAR (30)
);

CREATE TABLE PEOPLE (
    personid INTEGER PRIMARY KEY,
    firstname CHAR(15),
    lastname CHAR(20),
    streetaddr CHAR(30),
    city CHAR(25),
    states CHAR (2),
    postalcode CHAR (10)
);
INSERT INTO PEOPLE VALUES
(1, 'Andi', 'Saputra', 'Jl. Kenanga 10', 'JAKARTA', 'JK', '10220'),
(2, 'Rudi', 'Hartono', 'Jl. Melati 7', 'BDN', 'JB', '40115'),
(3, 'Budi', NULL, 'Jl. Merdeka 1', 'JAKARTA', 'JK', '10110'),
(4, 'Diddy', NULL, 'Jl. IB Gede No 5', 'JAKARTA', 'JK', '40111'),
(5, 'Bobby', 'Fischer', 'Maple St 3', 'ALBERTA', 'CA', '27850');
ALTER TABLE certification
  ADD COLUMN person_id integer
  REFERENCES people(personid);

INSERT INTO MECHANIC VALUES
(1, 'Andi', 'Saputra', 'Jl. Kenanga 10', 'Jakarta', 'JK', '10220', 'Senior Mechanic'),
(2, 'Rudi', 'Hartono', 'Jl. Melati 7', 'Bandung', 'JB', '40115', 'Technician');

SELECT * FROM MECHANIC;

INSERT INTO CUSTOMER VALUES
(1, 'Budi', 'Jl. Merdeka 1', 'Jakarta', 'JK', '10110', 'Siti'),
(2, 'Diddy', 'Jl. IB Gede No 5', 'Jakarta', 'JK', '40111', 'Epstein'),
(3, 'Bobby Fischer', 'Maple St 3', 'Alberta', 'CA', '27850', 'Charlsen Magnus');

SELECT * FROM CUSTOMER;

CREATE Table CERTIFICATION (
    CertificationNo INTEGER PRIMARY KEY,
    CertName CHAR(30),
    Expires DATE
);

INSERT INTO CERTIFICATION VALUES
(1, 'ASE', '2025-12-31'),
(2, 'ASE', '2025-12-31'),
(3, 'ASE', '2025-12-31');

SELECT * FROM CERTIFICATION;
