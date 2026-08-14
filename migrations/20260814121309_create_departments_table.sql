-- Add migration script here
CREATE TABLE Departments (
	DepartmentId INTEGER CONSTRAINT primary_key  GENERATED ALWAYS AS IDENTITY  NOT NULL PRIMARY KEY,
	DepartmentName VARCHAR(255) NOT NULL,
	DepartmentManager INTEGER,
	DepartmentEmailGroup VARCHAR(255),
	
	CONSTRAINT email check (DepartmentEmailGroup LIKE '%@%.___')	
	
	--CONSTRAINT fk_DepartmentEmployee 
	--FOREIGN KEY DepartmentManager 
	--REFERENCES Employees(EmployeeId) ON DELETE RESRICT,
) INHERITS (AuditableTable)
