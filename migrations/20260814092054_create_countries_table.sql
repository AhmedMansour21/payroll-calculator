-- Add migration script here
CREATE TABLE Countries(
	CountryId INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL,
	CountryName VARCHAR(255) NOT NULL,
	CountryDialCode VARCHAR(5)
) INHERITS (AuditableTable)
