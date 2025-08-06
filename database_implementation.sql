CREATE TABLE Department (
    DNUM INT PRIMARY KEY,
    DName VARCHAR(100),
    Location VARCHAR(100)
);

CREATE TABLE Employee (
    SSN INT PRIMARY KEY,
    Fname VARCHAR(50),
    Lname VARCHAR(50),
    BirthDate DATE,
    Gender CHAR(1),
    DNUM INT,
    FOREIGN KEY (DNUM) REFERENCES Department(DNUM)
);

CREATE TABLE Department_Locations (
    DNUM INT,
    Location VARCHAR(100),
    PRIMARY KEY (DNUM, Location),
    FOREIGN KEY (DNUM) REFERENCES Department(DNUM)
);

CREATE TABLE Project (
    PNUM INT PRIMARY KEY,
    PName VARCHAR(100),
    Location VARCHAR(100),
    City VARCHAR(100),
    DNUM INT,
    FOREIGN KEY (DNUM) REFERENCES Department(DNUM)
);

CREATE TABLE Works_On (
    SSN INT,
    PNUM INT,
    Hours DECIMAL(5,2),
    PRIMARY KEY (SSN, PNUM),
    FOREIGN KEY (SSN) REFERENCES Employee(SSN),
    FOREIGN KEY (PNUM) REFERENCES Project(PNUM)
);

CREATE TABLE Dependent (
    DependentName VARCHAR(50),
    BirthDate DATE,
    Gender CHAR(1),
    SSN INT,
    PRIMARY KEY (DependentName, SSN),
    FOREIGN KEY (SSN) REFERENCES Employee(SSN)
);
