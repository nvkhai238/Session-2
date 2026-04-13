CREATE Database "LibraryDB";
CREATE Schema library;

-- Drop table library.Books
CREATE TABLE library.Books (
	book_id Serial Primary key,
	title varchar(100) NOT NULL,
	author varchar(50) NOT NULL,
	published_year integer,
	price Numeric(10,2)
);

SELECT datname FROM pg_database

SELECT schema_name 
FROM information_schema.schemata;

SELECT column_name, data_type, character_maximum_length, is_nullable
FROM information_schema.columns
WHERE table_schema = 'library' AND table_name = 'books';