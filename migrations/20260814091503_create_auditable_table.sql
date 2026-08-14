-- Add migration script here
CREATE TABLE AuditableTable(
	CreatedDate TIMESTAMP WITH TIME ZONE,
	CreateUser integer,
	UpdateDate TIMESTAMP WITH TIME ZONE,
	UpdateUser integer,

	CONSTRAINT fk_CreateUser
	FOREIGN KEY (CreateUser)
	REFERENCES Users(UserId),
	
	CONSTRAINT fk_UpdateUser
	FOREIGN KEY (UpdateUser)
	REFERENCES Users(UserId)
)
