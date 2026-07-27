-- Library Management System - Sample Data

INSERT INTO students (stu_name, department, year_of_study, phn_no)
VALUES
('NISHA', 'IT', 'IV', '6369944660'),
('DANI', 'CSE', 'I', '9876543212'),
('MELVIN', 'EEE', 'II', '8976657896'),
('TIYANA', 'ECE', 'III', '6576879809');

INSERT INTO books (book_name, author, category, total_copies)
VALUES
('The Alchemist', 'Paulo Coelho', 'Fiction', 5),
('Introduction to Algorithms', 'Cormen', 'Textbook', 3),
('Wings of Fire', 'A.P.J. Abdul Kalam', 'Biography', 4),
('Database System Concepts', 'Silberschatz', 'Textbook', 6),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 2);

INSERT INTO staff (staff_name, staff_phn_no)
VALUES
('Ramesh Kumar', '9845123670'),
('Priya Sharma', '8765432190'),
('Suresh Babu', '7893456712'),
('Anitha Raj', '9988776655'),
('Vikram Singh', '9012345678');

INSERT INTO borrow (student_id, book_id, staff_id, borrow_date, due_date, return_date)
VALUES
(1, 1, 1, '2026-07-01', '2026-07-15', NULL),
(2, 2, 2, '2026-07-03', '2026-07-17', NULL),
(3, 3, 1, '2026-07-05', '2026-07-19', '2026-07-18'),
(4, 4, 3, '2026-07-10', '2026-07-24', NULL),
(1, 5, 2, '2026-07-12', '2026-07-26', NULL);
