/*
Bilal Elayan
Project StartDate 12-02-23
Project Revision 12-04-23
Project Revision 12-05-23
Project Revision 12-06-23
Project Revision 12-08-23
Project 2
Query 1
*/

USE master;

IF DB_ID('TesfayeAgencyOfTravel') IS NULL    --Creating Database TesfayeAgencyOfTravel if not yet exists
    CREATE DATABASE TesfayeAgencyOfTravel
GO

IF DB_ID('TesfayeAgencyOfTravel') IS NOT NULL    --Using TesfayeAgencyOfTravel if it exists
   USE TesfayeAgencyOfTravel
GO

while(exists(select 1 from INFORMATION_SCHEMA.TABLE_CONSTRAINTS where CONSTRAINT_TYPE='FOREIGN KEY'))
  begin
	declare @sql nvarchar(2000)
	SELECT TOP 1 @sql=('Alter Table ' + TABLE_SCHEMA + 
	  '.[' + TABLE_NAME + '] Drop Constraint [' + CONSTRAINT_NAME + ']')
	FROM information_schema.table_constraints
	WHERE CONSTRAINT_TYPE = 'FOREIGN KEY'
	exec (@sql)
  end


IF OBJECT_ID('Invoice') IS NOT NULL     --Dropping Invoice Table if Exists
    DROP TABLE Invoice

IF OBJECT_ID('Equipment') IS NOT NULL   --Dropping Equipment Table if Exists
    DROP TABLE Equipment

IF OBJECT_ID('Flight') IS NOT NULL      --Dropping Flight Table if Exists
    DROP TABLE Flight    

IF OBJECT_ID('Aircraft') IS NOT NULL    --Dropping Aircraft Table if Exists
    DROP TABLE Aircraft    

IF OBJECT_ID('Airline') IS NOT NULL     --Dropping Airline Table if Exists
    DROP TABLE Airline

IF OBJECT_ID('Agency') IS NOT NULL      --Dropping Agency Table if Exists
    DROP TABLE Agency    

IF OBJECT_ID('Customers') IS NOT NULL   -- Dropping Customers Table if Exists
    DROP TABLE Customers

IF OBJECT_ID('Employees') IS NOT NULL   --Dropping Employees Table if Exists
    DROP TABLE Employees    
GO


--Creating the Employees Table
CREATE TABLE Employees
(
    "EmployeeID"        CHAR(3)         not NULL Primary Key,
    "EmployeeFirstName" VARCHAR(50) NOT NULL,
                        CHECK(EmployeeFirstName LIKE '%[A-Z]%' AND EmployeeFirstName LIKE '%[a-z]%'),
    "EmployeeLastName"  VARCHAR(50) not NULL,
                        CHECK(EmployeeLastName LIKE '%[A-Z]%' AND EmployeeLastName LIKE '%[a-z]%'),
    "EmployeeGender"    CHAR(1)     not NULL,
                        CHECK(Upper(EmployeeGender) LIKE '[M]' OR Upper(EmployeeGender) LIKE '[F]'),
    "EmployeeHireDate"  DATETIME    not Null,
    "EmployeeJobTitle"  VARCHAR(40) not NULL,
    "EmployeeBirthDate" DATETIME    not NULL,
    "EmployeePhone"     VARCHAR(25) not NULL,
                        CHECK(EmployeePhone LIKE '[0-9][0-9][0-9]-[0-9][0-9][0-9]-[0-9][0-9][0-9][0-9]'),
    "EmployeeTitle"     VARCHAR(10) not null,
    "EmployeeLocation"  VARCHAR(30) not NULL,
                        CHECK(EmployeeLocation LIKE '%[A-Z]%' AND EmployeeLocation LIKE '%[a-z]%'),
    "TicketSold"        INT         NULL,
    "AgencyID"          CHAR(3)      NULL,

)

--Creating the Customers Table
CREATE TABLE Customers
(
    "CustomerID"        CHAR(3)         Not NULL  PRIMARY KEY,
    "CustomerGender"    VARCHAR(10)  not NULL,
                        CHECK(Upper(CustomerGender) LIKE '[M]' OR Upper(CustomerGender) LIKE '[F]'),
    "CustomerFirstName" VARCHAR(30)  not NULL,
                        CHECK(CustomerFirstName LIKE '%[A-Z]%' AND CustomerFirstName LIKE '%[a-z]%'),
    "CustomerLastName"  VARCHAR(30)  NOT NULL,
                        CHECK(CustomerLastName LIKE '%[A-Z]%' AND CustomerLastName LIKE '%[a-z]%'),
    "CustomerState"     VARCHAR(30) Not Null,
                        CHECK(CustomerState LIKE '%[A-Z]%' AND CustomerState LIKE '%[a-z]%'),
    "CustomerCity"      VARCHAR(30) Not Null,
                        CHECK(CustomerCity LIKE '%[A-Z]%' AND CustomerCity LIKE '%[a-z]%'),
    "CustomerAddress"   VARCHAR(30) not NULL,
                        CHECK(CustomerAddress LIKE '%[A-Z]%' AND CustomerAddress LIKE '%[a-z]%' AND CustomerAddress LIKE '%[0-9]%'),
    "CustomerZip"       INT         not NULL,
                        CHECK(CustomerZip LIKE '[0-9][0-9][0-9][0-9][0-9]'),
    "CustomerCountry"   VARCHAR(30) not NULL,
                        CHECK(CustomerCountry LIKE '%[A-Z]%' AND CustomerCountry LIKE '%[a-z]%'),
    "CustomerPhone"     VARCHAR(15) not NULL,
                        CHECK(CustomerPhone LIKE '[0-9][0-9][0-9]-[0-9][0-9][0-9]-[0-9][0-9][0-9][0-9]'),
    "CustomerDateOfBirth"   DATETIME    Not NULL,

    "NumberOfTickets"   INT             NULL,

    "TicketPurchased"   VARCHAR(3)      NOT NULL,
                        Check(TicketPurchased LIKE '[Yes]' OR TicketPurchased LIKE '[No]'),
    "AgencyID"          CHAR(3)         NULL,
    "EmployeeID"        CHAR(3)         NULL
)

--Creating the Agency Table
CREATE TABLE Agency
(
    "AgencyID"      CHAR(3)         NOT NULL PRIMARY KEY,
                    CHECK(AgencyID LIKE '[0-9]'),
    "AgencyName"    VARCHAR(30) not NULL,
                    CHECK(AgencyName LIKE '%[A-Z]%' AND AgencyName LIKE '%[a-z]%'),
    "AgencyCountry" VARCHAR(30) not NULL,
                    CHECK(AgencyCountry LIKE '%[A-Z]%' AND AgencyCountry LIKE '%[a-z]%'),
    "AgencyFax"     VARCHAR(15) not null,
                    CHECK(AgencyFax LIKE '%[0-9]%'),
    "AgencyCity"    VARCHAR(20) not null,
                    CHECK(AgencyCity LIKE '%[A-Z]%' AND AgencyCity LIKE '%[a-z]%'),
    "AgencyState"   VARCHAR(25) not null,
                    CHECK(AgencyState LIKE '%[A-Z]%' AND AgencyState LIKE '%[a-z]%'),
    "AgencyAddress" VARCHAR(30) not NULL,
                    CHECK(AgencyAddress LIKE '%[A-Z]%' AND AgencyAddress LIKE '%[a-z]%' AND AgencyAddress LIKE '%[0-9]%'),
    "AgencyZip"     INT         not NULL,
                    CHECK(AgencyZip LIKE '[0-9][0-9][0-9][0-9][0-9]'),
    "AgencyPhone"   VARCHAR(30) not NULL,
                    CHECK(AgencyPhone LIKE '[0-9][0-9][0-9]-[0-9][0-9][0-9]-[0-9][0-9][0-9][0-9]'),
     "EmployeeID"   CHAR(3)      NULL
)


--Creating the Airline Table
CREATE TABLE Airline
(
    "AirlineID"     CHAR(3)         Not NULL PRIMARY KEY,
                    CHECK(AirlineID LIKE '[0-9][0-9][0-9]'),
    "AirlineName"   VARCHAR(30)     Not NULL
                    CHECK(AirlineName LIKE '%[A-Z]%' AND AirlineName LIKE '%[a-z]%'),    
    "AgencyID"      CHAR(3)         NOT NULL REFERENCES Agency(AgencyID)           
)

--Creating the Aircraft Table
CREATE TABLE Aircraft
(
    "AircraftID"        CHAR(3)         Not NULL PRIMARY Key,
    "AircraftYear"      VARCHAR(4)  Not NULL,
                        CHECK(AircraftYear LIKE '[0-9] [0-9] [0-9] [0-9]'),
    "AircraftModel"     VARCHAR(20) Not NULL,
                        CHECK(AircraftModel LIKE '%[A-Z]%' AND AircraftModel LIKE '%[a-z]%' AND AircraftModel LIKE '%[0-9]%'),
    "AircraftType"      VARCHAR(20) Not Null
                        CHECK(AircraftType LIKE '%[A-Z]%' AND AircraftType LIKE '%[a-z]%' AND AircraftType LIKE '%[0-9]%'),
    "AirlineID"         CHAR(3)     NOT NULL REFERENCES Airline(AirlineID)
)

--Creating the Flight Table
CREATE TABLE Flight
(
    "FlightID"              CHAR(5)             NOT NULL PRIMARY KEY,
                            CHECK(FlightID LIKE '[A-Z][A-Z][0-9][0-9][0-9]'),
    "FlightDeptTime"        TIME                Not NULL,
    "FlightArrivalTime"     TIME                not NULL,
    "FlightDestination"     VARCHAR(30)         Not Null,
                            CHECK(FlightDestination LIKE '%[A-Z]%' AND FlightDestination LIKE '%[a-z]%'),
    "FlightDate"            DATETIME            not Null,
    "AircraftID"            CHAR(3)             not NULL References Aircraft(AircraftID),
    "AirlineID"             CHAR(3)             NOT NULL REFERENCES Airline(AirlineID)
)

--Creating the Invoices Table
CREATE TABLE Invoice
(
    "InvoiceID"             CHAR(3)             NOT NULL PRIMARY KEY,
                            CHECK(InvoiceID LIKE '[0-9][0-9][0-9]'),
    "InvoiceDate"           DATETIME        not NULL,
    "InvoiceDueDate"        DATETIME        not Null,
    "InvoiceTotal"          money           not Null,
                            CHECK(InvoiceTotal LIKE '$'),
    "InvoiceCreditTotal"    money           not NULL,
    "CustomerID"            CHAR(3)         NOT NULL REFERENCES Customers(CustomerID),
    "AgencyID"              CHAR(3)         NOT NULL REFERENCES Agency(AgencyID)
)

--Creating the Equipment Table
CREATE TABLE Equipment
(
    "EquipmentID"           CHAR(3)             NOT NULL PRIMARY KEY,
    "EquipmentAmount"       money           NOT NULL,
    "EquipmentDescription"  VARCHAR(100)     NOT NULL,
                            CHECK(EquipmentDescription LIKE '%[A-Z]%' AND EquipmentDescription LIKE '%[a-z]%'),
    "EquipmentPayment"      money           NOT NULL,
    "AgencyID"              CHAR(3)         NOT NULL REFERENCES Agency(AgencyID),
    "EmployeeID"            CHAR(3)         NOT NULL REFERENCES Employees(EmployeeID)
)


-- Adding Foreign Keys into the Agency Table
ALTER TABLE Agency 
ADD CONSTRAINT FK_Agency_Employee
FOREIGN KEY (EmployeeID)  REFERENCES Employees
GO

-- Adding Foreign Keys into the Employees Table
ALTER TABLE Employees
ADD CONSTRAINT FK_Employee_Agency
FOREIGN KEY (AgencyID) REFERENCES Agency

-- Adding Foreign Keys into the Customers Table
ALTER TABLE Customers
ADD CONSTRAINT FK_Customer_Employee
FOREIGN KEY (EmployeeID) REFERENCES Employees

ALTER TABLE Customers
ADD CONSTRAINT FK_Customer_Agency
FOREIGN KEY (AgencyID) REFERENCES Agency
GO


--Adding Values for Employees
ALTER TABLE "Employees" NOCHECK CONSTRAINT ALL
GO
INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('1', 'Abel', 'Tesfaye', 'M', '2020/11/07', 'Owner', '1990/02/17', '313-877-9080', 'Mr', 'Michigan', 0, '1')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('2', 'Aubrey', 'Graham', 'M', '2021/10/07', 'Branch Manager', '1990/11/17', '313-555-2873', 'Mr', 'Michigan', 10, '1')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('3', 'Tyrone', 'Jones', 'M', '2022/2/07', 'Branch Manager', '2004/04/20', '734-231-9989', 'Mr', 'Ohio', 9, '2')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('4', 'Zak', 'Musa', 'M', '2019/3/18', 'Travel Agent', '1999/12/17', '313-997-2345', 'Mr', 'Ohio', 3, '1')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('5', 'Dale', 'Grzch', 'M', '2023/11/01', 'Travel Agent', '1990/01/20', '313-452-1178', 'Mr', 'Ohio', 3, '1')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('6', 'Laura', 'Lungu', 'F', '2018/04/07', 'Travel Agent', '2002/08/21', '313-877-9002', 'Ms', 'Ohio', 7, '1')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('7', 'Billy', 'Elayan', 'M', '2023/02/01', 'Travel Agent', '2004/02/05', '313-703-9483', 'Mr', 'Ohio', 0, '2')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('8', 'Luc', 'Hund', 'M', '2019/03/08', 'Travel Agent', '2003/10/31', '313-121-1212', 'Mr', 'Ohio', 0, '2')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('9', 'Jordyn', 'Jones', 'F', '2021/09/01', 'Travel Agent', '2003/01/29', '313-999-7777', 'Ms', 'Michigan', 11, '2')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('10', 'Samer', 'Ayache', 'M', '2022/10/12', 'Travel Agent', '2004/11/24', '313-341-1111', 'Mr', 'Michigan', 0, '2')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('11', 'Nadine', 'Elayan', 'F', '2017/02/18', 'Travel Agency', '1999/02/18', '313-614-9965', 'Ms', 'Michigan', 1, '1')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('1.1', 'Adam', 'Elayan', 'M', '2020/11/07', 'Administrative Assisstant', '2000/10/21', '313-703-9442', 'Mr', 'Michigan', 4, '1')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('2.2', 'Mazen', 'Elayan', 'M', '2021/01/07', 'Administrative Assisstant', '2003/12/03', '313-776-8879', 'Mr', 'Ohio', 12, '2')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('3.3', 'Dana', 'Elayan', 'F', '2020/01/08', 'Administrative Assisstant', '2011/08/07', '313-359-0520', 'Ms', 'Michigan', 0, '2')

INSERT INTO "Employees"
("EmployeeID", "EmployeeFirstName", "EmployeeLastName", "EmployeeGender", "EmployeeHireDate", "EmployeeJobTitle", "EmployeeBirthDate", "EmployeePhone", "EmployeeTitle", "EmployeeLocation", "TicketSold", "AgencyID")
VALUES
('12', 'Eren', 'Yeager', 'M', '2019/01/21', 'Travel Agent', '1999/09/11', '313-703-9442', 'Mr', 'Michigan', 4, '1')
GO

--Adding Data into Customer Table
-- No Checking Constraints so I can alter Foreign Keys
ALTER TABLE "Customers" NOCHECK CONSTRAINT ALL
GO
INSERT INTO Customers
("CustomerID", "CustomerGender", "CustomerFirstName", "CustomerLastName", "CustomerState", "CustomerCity", "CustomerAddress", "CustomerZip", "CustomerCountry", "CustomerPhone", "CustomerDateOfBirth", "NumberOfTickets",  "TicketPurchased", "EmployeeID", "AgencyID")
VALUES
('A', 'M', 'Ead', 'Elayan', 'MI', 'Dearborn Heights', '7433 Amboy', '48127', 'US', '313-304-5417', '1968/11/17', 9, 'Yes', '3', '1')

INSERT INTO Customers
("CustomerID", "CustomerGender", "CustomerFirstName", "CustomerLastName", "CustomerState", "CustomerCity", "CustomerAddress", "CustomerZip", "CustomerCountry", "CustomerPhone", "CustomerDateOfBirth", "NumberOfTickets", "TicketPurchased", "EmployeeID", "AgencyID")
VALUES
('B', 'F', 'Eman', 'Carter', 'MI', 'Oakland', '7726 Cookie', '48127', 'US', '221-304-5554', '1976/11/28', 1 ,'Yes', '11', '1')

INSERT INTO Customers
("CustomerID", "CustomerGender", "CustomerFirstName", "CustomerLastName", "CustomerState", "CustomerCity", "CustomerAddress", "CustomerZip", "CustomerCountry", "CustomerPhone", "CustomerDateOfBirth", "NumberOfTickets", "TicketPurchased", "EmployeeID", "AgencyID")
VALUES
('C', 'F', 'Iman', 'Tote', 'MI', 'Dearborn Heights', '27315 Lawrence', '48127', 'US', '313-584-6605', '1971/10/11', 4,'Yes', '12', '1')

INSERT INTO Customers
("CustomerID", "CustomerGender", "CustomerFirstName", "CustomerLastName", "CustomerState", "CustomerCity", "CustomerAddress", "CustomerZip", "CustomerCountry", "CustomerPhone", "CustomerDateOfBirth", "TicketPurchased", "EmployeeID", "AgencyID")
VALUES
('D', 'M', 'Zyad', 'Hooper', 'MI', 'Dearborn', '9987 Battleship', '48126', 'US', '734-221-5864', '1970/11/30', 'No', '2', '1')

INSERT INTO Customers
("CustomerID", "CustomerGender", "CustomerFirstName", "CustomerLastName", "CustomerState", "CustomerCity", "CustomerAddress", "CustomerZip", "CustomerCountry", "CustomerPhone", "CustomerDateOfBirth", "NumberOfTickets", "TicketPurchased", "EmployeeID", "AgencyID")
VALUES
('E', 'F', 'Jamilia', 'Smith', 'MI', 'Inkster', '99001 Pasta', '48128', 'US', '248-555-5410', '1938/07/20', 3 ,'Yes', '4', '2')

INSERT INTO Customers
("CustomerID", "CustomerGender", "CustomerFirstName", "CustomerLastName", "CustomerState", "CustomerCity", "CustomerAddress", "CustomerZip", "CustomerCountry", "CustomerPhone", "CustomerDateOfBirth", "NumberOfTickets", "TicketPurchased", "EmployeeID", "AgencyID")
VALUES
('F', 'M', 'Mustafa', 'Elabd', 'OH', 'Westlake', '3060 Meadow Ln', '66562', 'US', '216-491-5117', '2004/07/21', 4, 'Yes', '5', '1')

INSERT INTO Customers
("CustomerID", "CustomerGender", "CustomerFirstName", "CustomerLastName", "CustomerState", "CustomerCity", "CustomerAddress", "CustomerZip", "CustomerCountry", "CustomerPhone", "CustomerDateOfBirth", "TicketPurchased", "EmployeeID", "AgencyID")
VALUES
('G', 'M', 'Jamil', 'James', 'OH', 'North Olmsted', '3121 Lepart', '66561', 'US', '216-455-5227', '2000/04/21', 'No', '6', '1')

INSERT INTO Customers
("CustomerID", "CustomerGender", "CustomerFirstName", "CustomerLastName", "CustomerState", "CustomerCity", "CustomerAddress", "CustomerZip", "CustomerCountry", "CustomerPhone", "CustomerDateOfBirth", "NumberOfTickets", "TicketPurchased", "EmployeeID", "AgencyID")
VALUES
('H', 'F', 'Yasmine', 'Harden', 'OH', 'Lakewood', '6672 Artist', '66521', 'US', '222-212-5107', '2002/01/21', 9, 'Yes', '3', '2')

INSERT INTO Customers
("CustomerID", "CustomerGender", "CustomerFirstName", "CustomerLastName", "CustomerState", "CustomerCity", "CustomerAddress", "CustomerZip", "CustomerCountry", "CustomerPhone", "CustomerDateOfBirth", "TicketPurchased", "EmployeeID", "AgencyID")
VALUES
('I', 'F', 'Dena', 'Wahdan', 'OH', 'North Olmsted', '2732 Pill', '60573', 'US', '209-491-5011', '2000/02/21', 'No' ,'7', '2')

INSERT INTO Customers
("CustomerID", "CustomerGender", "CustomerFirstName", "CustomerLastName", "CustomerState", "CustomerCity", "CustomerAddress", "CustomerZip", "CustomerCountry", "CustomerPhone", "CustomerDateOfBirth", "TicketPurchased", "EmployeeID", "AgencyID")
VALUES
('J', 'F', 'Ayah', 'Norlock', 'OH', 'Utopia', '2232 Robinson', '66272', 'US', '299-411-5217', '1992/09/11', 'No', '8', '2')


--Adding Data into Agency Table
INSERT INTO Agency
("AgencyID", "AgencyName", "AgencyCountry", "AgencyFax", "AgencyCity", "AgencyState", "AgencyAddress", "AgencyZip", "AgencyPhone", "EmployeeID")
VALUES
('1', 'WeekndAgency', 'US', '99988821', 'Detroit', 'MI', '26622 King Blvd', '48122', '313-111-1001', '1')

INSERT INTO Agency
("AgencyID", "AgencyName", "AgencyCountry", "AgencyFax", "AgencyCity", "AgencyState", "AgencyAddress", "AgencyZip", "AgencyPhone", "EmployeeID")
VALUES
('2', 'HarrisonAgency', 'US', '99988822', 'Cleveland', 'OH', '77627 James St', '88726', '216-999-1011', '3')


--Adding Data into Airline Table
ALTER TABLE "Airline" NOCHECK CONSTRAINT ALL
GO  
INSERT INTO Airline
("AirlineID", "AirlineName", "AgencyID")
VALUES
('101', 'Dash Airlines', '1')

INSERT INTO Airline
("AirlineID", "AirlineName", "AgencyID")
VALUES
('102', 'Ciao Airlines', '1')

INSERT INTO Airline
("AirlineID", "AirlineName", "AgencyID")
VALUES
('103', 'Fresh Airlines', '1')

--Adding Data into Aircraft Table
ALTER TABLE "Aircraft" NOCHECK CONSTRAINT ALL
GO
INSERT INTO Aircraft
("AircraftID", "AircraftYear", "AircraftModel", "AircraftType", "AirlineID")
VALUES
('AAA', '2010', 'XL-2010', 'Glider', '101')

INSERT INTO Aircraft
("AircraftID", "AircraftYear", "AircraftModel", "AircraftType", "AirlineID")
VALUES
('AAB', '2005', 'NexousTravel-2005', 'Airbus A380', '101')

INSERT INTO Aircraft
("AircraftID", "AircraftYear", "AircraftModel", "AircraftType", "AirlineID")
VALUES
('BBA', '2009', 'Gravity-2009', 'Airship', '102')

INSERT INTO Aircraft
("AircraftID", "AircraftYear", "AircraftModel", "AircraftType", "AirlineID")
VALUES
('BBB', '2014', 'Sea-2014', 'Boeing 747-8', '102')

INSERT INTO Aircraft
("AircraftID", "AircraftYear", "AircraftModel", "AircraftType", "AirlineID")
VALUES
('CCA', '2019', 'Expedition-2019', 'Airship', '103')

INSERT INTO Aircraft
("AircraftID", "AircraftYear", "AircraftModel", "AircraftType", "AirlineID")
VALUES
('CCB', '2020', 'Fusion-2010', 'Rotorcraft', '103')


--Adding Data into Flight Table
ALTER TABLE "Aircraft" NOCHECK CONSTRAINT ALL
GO

INSERT INTO Flight
("FlightID", "FlightDeptTime", "FlightArrivalTime", "FlightDestination", "FlightDate", "AircraftID", "AirlineID")
VALUES
('AA111', '11:00AM', '4:00AM', 'Los Angeles, California', getdate(), 'AAA', '101')

INSERT INTO Flight
("FlightID", "FlightDeptTime", "FlightArrivalTime", "FlightDestination", "FlightDate", "AircraftID", "AirlineID")
VALUES
('AA112', '7:00AM', '11:00AM', 'Houston, Texas', getdate(), 'AAB', '101')

INSERT INTO Flight
("FlightID", "FlightDeptTime", "FlightArrivalTime", "FlightDestination", "FlightDate", "AircraftID", "AirlineID")
VALUES
('BB111', '3:00PM', '5:00PM', 'Detroit, Michigan', getdate(), 'BBA', '102')

INSERT INTO Flight
("FlightID", "FlightDeptTime", "FlightArrivalTime", "FlightDestination", "FlightDate", "AircraftID", "AirlineID")
VALUES
('BB112', '1:00PM', '7:00PM', 'Denver, Colorado', getdate(), 'BBB', '102')

INSERT INTO Flight
("FlightID", "FlightDeptTime", "FlightArrivalTime", "FlightDestination", "FlightDate", "AircraftID", "AirlineID")
VALUES
('CC111', '2:00', '6:00PM', 'Cleveland, Ohio', getdate(), 'CCA', '103')

INSERT INTO Flight
("FlightID", "FlightDeptTime", "FlightArrivalTime", "FlightDestination", "FlightDate", "AircraftID", "AirlineID")
VALUES
('CC112', '12:00AM', '2:00AM', 'Washington DC', getdate(), 'CCB', '103')

--Adding Data into Invoice Table
ALTER TABLE "Invoice" NOCHECK CONSTRAINT ALL
GO
INSERT INTO Invoice
("InvoiceID", "InvoiceDate", "InvoiceDueDate", "InvoiceTotal", "InvoiceCreditTotal", "CustomerID", "AgencyID")
VALUES
('999', '2019-01-02', '2019-03-02', 200, 20, 'A', '1')

INSERT INTO Invoice
("InvoiceID", "InvoiceDate", "InvoiceDueDate", "InvoiceTotal", "InvoiceCreditTotal", "CustomerID", "AgencyID")
VALUES
('998', '2019-05-12', '2019-08-12', 50, 0, 'B', '1')

INSERT INTO Invoice
("InvoiceID", "InvoiceDate", "InvoiceDueDate", "InvoiceTotal", "InvoiceCreditTotal", "CustomerID", "AgencyID")
VALUES
('997', '2020-01-01', '2020-03-01', 450, 100, 'C', '1')

INSERT INTO Invoice
("InvoiceID", "InvoiceDate", "InvoiceDueDate", "InvoiceTotal", "InvoiceCreditTotal", "CustomerID", "AgencyID")
VALUES
('996', '2018-12-10', '2019-02-10', 30, 0, 'D', '1')

INSERT INTO Invoice
("InvoiceID", "InvoiceDate", "InvoiceDueDate", "InvoiceTotal", "InvoiceCreditTotal", "CustomerID", "AgencyID")
VALUES
('995', '2020-10-31', '2020-12-31', 500, 150, 'E', '2')

INSERT INTO Invoice
("InvoiceID", "InvoiceDate", "InvoiceDueDate", "InvoiceTotal", "InvoiceCreditTotal", "CustomerID", "AgencyID")
VALUES
('994', '2022-07-21', '2022-10-21', 900, 300, 'F', '1')

INSERT INTO Invoice
("InvoiceID", "InvoiceDate", "InvoiceDueDate", "InvoiceTotal", "InvoiceCreditTotal", "CustomerID", "AgencyID")
VALUES
('993', '2021-01-11', '2021-04-11', 1000, 200, 'G', '1')

INSERT INTO Invoice
("InvoiceID", "InvoiceDate", "InvoiceDueDate", "InvoiceTotal", "InvoiceCreditTotal", "CustomerID", "AgencyID")
VALUES
('992', '2019-06-13', '2020-03-13', 650, 100, 'H', '2')

INSERT INTO Invoice
("InvoiceID", "InvoiceDate", "InvoiceDueDate", "InvoiceTotal", "InvoiceCreditTotal", "CustomerID", "AgencyID")
VALUES
('991', '2018-02-02', '2018-04-02', 50, 0, 'I', '2')

INSERT INTO Invoice
("InvoiceID", "InvoiceDate", "InvoiceDueDate", "InvoiceTotal", "InvoiceCreditTotal", "CustomerID", "AgencyID")
VALUES
('990', '2022-12-10', '2022-09-10', 400, 0, 'J', '2')

--Adding Data into the Equipment's Table
INSERT INTO Equipment
("EquipmentID", "EquipmentAmount", "EquipmentDescription", "EquipmentPayment", "AgencyID", "EmployeeID")
VALUES
('COM', 1000, 'Computer to review order details', 1000, 1, 1)

INSERT INTO Equipment
("EquipmentID", "EquipmentAmount", "EquipmentDescription", "EquipmentPayment", "AgencyID", "EmployeeID")
VALUES
('CO2', 1000, 'Computer to review order details for Agency 2', 1000, 2, 1)

INSERT INTO Equipment
("EquipmentID", "EquipmentAmount", "EquipmentDescription", "EquipmentPayment", "AgencyID", "EmployeeID")
VALUES
('TAB', 400, 'Tables for Funiture', 0, 1, 1)

INSERT INTO Equipment
("EquipmentID", "EquipmentAmount", "EquipmentDescription", "EquipmentPayment", "AgencyID", "EmployeeID")
VALUES
('TA2', 400, 'Tables for Funiture for Agency 2', 0, 2, 1)

INSERT INTO Equipment
("EquipmentID", "EquipmentAmount", "EquipmentDescription", "EquipmentPayment", "AgencyID", "EmployeeID")
VALUES
('CHA', 200, 'Chairs for Funiture', 0, 1, 1)

INSERT INTO Equipment
("EquipmentID", "EquipmentAmount", "EquipmentDescription", "EquipmentPayment", "AgencyID", "EmployeeID")
VALUES
('CH2', 200, 'Chairs for Funiture for Agency 2', 0, 2, 2)
GO

IF OBJECT_ID('PurchaseHistory') IS NOT NULL
     DROP VIEW PurchaseHistory
GO

--Created View to display Customer Purchase History with their name, If they bought Airplane tickets, # of tickets purchased, Airline Name, Date and Time of Flight, and the type of Aircraft, and Destination
CREATE VIEW PurchaseHistory AS  
    SELECT CustomerFirstName + ' ' + CustomerLastName AS [Customer Full Name], TicketPurchased, NumberOfTickets, FlightDeptTime, FlightArrivalTime, Aircraft.AircraftID, AirlineName, AircraftType, FlightDestination
    FROM Customers JOIN Airline ON Customers.AgencyID = Airline.AgencyID
    JOIN 
    Aircraft ON Airline.AirlineID = Aircraft.AirlineID
    JOIN
    Flight ON Flight.AircraftID = Aircraft.AircraftID
    WHERE TicketPurchased = 'Yes'
GO

SELECT *
FROM PurchaseHistory

IF OBJECT_ID('SalesPerEmployeeReport') IS NOT NULL
    DROP PROC SalesPerEmployeeReport;
GO

CREATE PROCEDURE SalesPerEmployeeReport
AS
BEGIN
    -- Print a message to indicate the start of the procedure
    PRINT 'Executing SalesPerEmployeeReport procedure...';

    -- Select relevant columns from Employee, Invoices, and Customer tables
    SELECT
        Employees.EmployeeID, Employees.EmployeeFirstName, Employees.EmployeeLastName, Employees.EmployeeJobTitle, Invoice.InvoiceID,
            Invoice.InvoiceDate, Invoice.InvoiceTotal, Customers.CustomerID, Customers.CustomerFirstName, Customers.CustomerLastName,
                Customers.CustomerAddress, Customers.CustomerCity, Customers.CustomerCountry, Customers.CustomerZip, Customers.CustomerDateOfBirth,
                    Customers.CustomerPhone, Customers.TicketPurchased
    FROM
        Employees
    JOIN
        Agency ON Employees.AgencyID = Agency.AgencyID
    JOIN
        Invoice ON Agency.AgencyID = Invoice.AgencyID
    JOIN
        Customers ON Invoice.AgencyID = Customers.AgencyID;

    -- Print a message to indicate the end of the procedure
    PRINT 'SalesPerEmployeeReport procedure execution completed.';
END;

/*
Tried to incorporate Procedure but it did not work.
*/

/*
Could not get Trigger to work
*/