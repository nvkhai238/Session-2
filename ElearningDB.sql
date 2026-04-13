CREATE Database "ElearningDB";

CREATE Schema elearning;

CREATE TABLE elearning.Students (
	student_id Serial Primary key,
	first_name varchar(50) NOT NULL,
	last_name varchar(50) NOT NULL,
	email varchar(255) NOT NULL Unique
);

CREATE TABLE elearning.Instructors (
	instructor_id Serial Primary key,
	first_name varchar(50) NOT NULL,
	last_name varchar(50) NOT NULL,
	email varchar(255) NOT NULL Unique
);

CREATE TABLE elearning.Courses (
	course_id Serial Primary key,
	course_name varchar(100) NOT NULL,
	instructor_id integer References elearning.Instructors(instructor_id)
);

CREATE TABLE elearning.Enrollments (
	enrollment_id Serial Primary key,
	student_id integer References elearning.Students(student_id),
	course_id integer References elearning.Courses(course_id),
	enroll_date date NOT NULL
);

CREATE TABLE elearning.Assignments (
	assignment_id Serial Primary key,
	course_id integer References elearning.Courses(course_id),
	title varchar(100) NOT NULL,
	due_date date NOT NULL
);
CREATE TABLE elearning.Submissions (
	submission_id Serial Primary key,
	assignment_id integer References elearning.Assignments(assignment_id),
	student_id integer References elearning.Students(student_id),
	submission_date date NOT NULL,
	grade Numeric(5,2) Check (grade >= 0 AND grade <= 100)
);

SELECT datname FROM pg_database;

SELECT schema_name 
FROM information_schema.schemata;

SELECT column_name, data_type, character_maximum_length, is_nullable
FROM information_schema.columns
WHERE table_schema = 'elearning' AND table_name = 'submissions';