CREATE TABLE lab5student (
    matricno VARCHAR(10) PRIMARY KEY,
    stuname VARCHAR(50),
    hpno VARCHAR(25),
    cgpa DECIMAL(5,2)
);

CREATE TABLE lab5course (
    courseid VARCHAR(15) PRIMARY KEY,
    cname VARCHAR(50),
    faculty VARCHAR(25),
    credit INT
);

CREATE TABLE lab5enrollment (
    matricno VARCHAR(10),
    courseid VARCHAR(15),
    semester VARCHAR(20),
    result INT,
    grade VARCHAR(5),
    FOREIGN KEY (matricno) REFERENCES lab5student(matricno),
    FOREIGN KEY (courseid) REFERENCES lab5course(courseid)
);

INSERT INTO lab5student VALUES
('S101', 'Aisyah Syafiqah', '0111234567', 3.80),
('S102', 'Farah Nabila', '0139876543', 3.45),
('S103', 'Adam Hakim', '0145566777', 2.95),
('S104', 'Syed Ali', '0192233445', 3.10),
('S105', 'Nur Amirah', '0179988776', 3.65);

INSERT INTO lab5course VALUES
('CSF3402', 'Database Systems', 'FSTP', 3),
('CSF3201', 'Programming I', 'FSTP', 4),
('CSF3303', 'Web Development', 'FSTP', 3),
('CSF3501', 'Computer Networks', 'FSTP', 3),
('CSF3602', 'System Analysis', 'FSTP', 3);

INSERT INTO lab5enrollment VALUES
('S101', 'CSF3402', 'Sem 1 2024', 85, 'A'),
('S102', 'CSF3402', 'Sem 1 2024', 78, 'B+'),
('S103', 'CSF3201', 'Sem 1 2024', 90, 'A+'),
('S104', 'CSF3501', 'Sem 2 2024', 72, 'B'),
('S105', 'CSF3402', 'Sem 1 2024', 88, 'A');

SELECT s.matricno, s.stuname, c.courseid, c.cname
FROM lab5student s
INNER JOIN lab5enrollment e USING (matricno)
INNER JOIN lab5course c USING (courseid)
WHERE c.courseid = 'CSF3402';

