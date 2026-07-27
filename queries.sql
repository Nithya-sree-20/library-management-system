-- Library Management System - Practice Queries

-- 1. Students from IT department
SELECT * FROM students WHERE department = 'IT';

-- 2. Books in Textbook category
SELECT * FROM books WHERE category = 'Textbook';

-- 3. Student by phone number
SELECT * FROM students WHERE phn_no = '6369944660';

-- 4. Books not yet returned
SELECT * FROM borrow WHERE return_date IS NULL;

-- 5. Student + book name for every borrow record
SELECT stu_name, book_name, borrow_date, due_date, return_date
FROM borrow
JOIN students ON borrow.student_id = students.id
JOIN books ON borrow.book_id = books.id;

-- 6. Staff + book + student for each borrow
SELECT stu_name, staff_name, book_name
FROM borrow
JOIN students ON borrow.student_id = students.id
JOIN books ON books.id = borrow.book_id
JOIN staff ON staff.id = borrow.staff_id;

-- 7. Books borrowed by a specific student
SELECT * FROM borrow
JOIN students ON borrow.student_id = students.id
JOIN books ON borrow.book_id = books.id
WHERE stu_name = 'NISHA';

-- 8. Count of books borrowed per student
SELECT stu_name, COUNT(*) 
FROM borrow
JOIN students ON borrow.student_id = students.id
GROUP BY students.id;

-- 9. Books currently not returned
SELECT COUNT(*) FROM borrow WHERE return_date IS NULL;

-- 10. Staff who issued the most books
SELECT staff_name, COUNT(*)
FROM borrow
JOIN staff ON borrow.staff_id = staff.id
GROUP BY staff.id
ORDER BY COUNT(*) DESC
LIMIT 1;

-- 11. Total books per category
SELECT category, COUNT(*) FROM books GROUP BY category;

-- 12. Students who borrowed more than 2 books
SELECT stu_name, COUNT(*)
FROM borrow
JOIN students ON borrow.student_id = students.id
GROUP BY students.id
HAVING COUNT(*) > 2;

-- 13. Overdue books (not returned + past due date)
SELECT * FROM borrow
JOIN students ON students.id = borrow.student_id
WHERE return_date IS NULL
AND due_date < CURRENT_DATE;

-- 14. Books returned late
SELECT * FROM borrow
JOIN students ON students.id = borrow.student_id
WHERE return_date IS NOT NULL
AND due_date < return_date;

-- 15. Days each returned book was kept
SELECT stu_name, book_name, return_date - borrow_date AS days_kept
FROM borrow
JOIN students ON students.id = borrow.student_id
JOIN books ON books.id = borrow.book_id
WHERE return_date IS NOT NULL;

-- 16. 3 most recently borrowed books
SELECT * FROM borrow
ORDER BY borrow_date DESC
LIMIT 3;

-- 17. Students sorted alphabetically
SELECT * FROM students ORDER BY stu_name ASC;

-- 18. Students who never borrowed a book
SELECT stu_name FROM students
LEFT JOIN borrow ON borrow.student_id = students.id
WHERE borrow.student_id IS NULL;

-- 19. Book(s) with the highest total_copies
SELECT * FROM books
WHERE total_copies = (SELECT MAX(total_copies) FROM books);

-- 20. Mark a specific borrow record as returned today
UPDATE borrow SET return_date = CURRENT_DATE WHERE id = 2;
