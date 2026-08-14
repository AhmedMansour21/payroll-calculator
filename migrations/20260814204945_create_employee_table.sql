-- Add migration script here

create table Employees(
 	EmployeeId INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL,
	FirstName VARCHAR(255) NOT NULL,
	MidName VARCHAR(255),
	LastName VARCHAR(255) NOT NULL,
	HiringDate TIMESTAMP WITH TIME ZONE NOT NULL,
	--ContractDuration INTEGER NOT NULL,
	CountryId INTEGER,
	City VARCHAR(100),
	District VARCHAR(100),
	Street VARCHAR(255),
	Salary NUMERIC(11,4),
	ContractDuration INTEGER NOT NULL,
	Possition VARCHAR(255),
	PhoneNum VARCHAR(30),
	EmployeeEmail VARCHAR(255) NOT NULL,
	DepartmentId INTEGER NOT NULL,
	ManagerId INTEGER NOT NULL,
	PaidVactionDays INTEGER, 

	CONSTRAINT email CHECK (EmployeeEmail LIKE '%@&.___'),  
	
	CONSTRAINT fk_EmployeeCountry
	FOREIGN KEY (CountryId)
	REFERENCES Countries(CountryId) ON DELETE RESTRICT,
	
	CONSTRAINT fk_EmployeeDepartment
	FOREIGN KEY (DepartmentId)
	REFERENCES Departments(DepartmentId) ON DELETE RESTRICT,

	CONSTRAINT fk_EmployeeManager
	FOREIGN KEY (ManagerId)
	REFERENCES Employees(EmployeeId)
) INHERITS (AuditableTable)
