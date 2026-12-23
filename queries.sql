-- Q1: Bütün tələbələri ada görə sırala (A-Z)
SELECT student_id, full_name, email
FROM students
ORDER BY full_name;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstər
SELECT course_code, title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, title;

-- Q3: Adı A hərfi ilə başlayan tələbələri tap (LIKE)
SELECT student_id, full_name
FROM students
WHERE full_name LIKE 'A%'
ORDER BY full_name;

-- Q4: Bütün qeydiyyatları tələbə adı, kurs adı, semestr və qiymətlə göstər
SELECT s.full_name, c.title, e.semester, e.grade
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_code = e.course_code
ORDER BY s.full_name, e.semester, c.title;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə göstər
SELECT c.course_code, c.title, i.full_name AS instructor, d.dept_name
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.dept_id = c.dept_id
ORDER BY c.course_code;

-- Q6: Hər kursdakı tələbələrin sayını göstər (0 tələbəsi olanlar da daxil)
SELECT c.course_code, c.title, COUNT(DISTINCT e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
ORDER BY student_count DESC, c.course_code;

-- Q7: Ən azı 3 tələbəsi olan hər kursun orta qiymətini göstər
SELECT c.course_code, c.title, ROUND(AVG(e.grade), 2) AS avg_grade
FROM courses c
JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
HAVING COUNT(DISTINCT e.student_id) >= 3
ORDER BY avg_grade DESC;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tap
SELECT s.student_id, s.full_name, COUNT(*) AS course_count
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC, s.full_name;

-- Q9: Orta qiyməti ümumi orta qiymətdən yüksək olan tələbələri tap (alt sorğu)
SELECT s.student_id, s.full_name, ROUND(AVG(e.grade), 2) AS avg_grade
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY avg_grade DESC;

-- Q10: Hər tələbənin Payız 2026-da götürdüyü ümumi krediti çoxdan aza göstər
SELECT s.student_id, s.full_name, COALESCE(SUM(c.credits), 0) AS total_credits
FROM students s
LEFT JOIN enrollments e ON e.student_id = s.student_id
                       AND e.semester = 'Payız 2026'
LEFT JOIN courses c ON c.course_code = e.course_code
GROUP BY s.student_id, s.full_name
ORDER BY total_credits DESC, s.full_name;

-- Q11: UPDATE - S101 tələbəsinin CS101 kursundakı səhv qiymətini düzəlt
UPDATE enrollments
SET grade = 95
WHERE student_id = 'S101'
  AND course_code = 'CS101'
  AND semester = 'Payız 2026';

-- Q12: DELETE - S102 tələbəsi CS205 kursundan çıxır
DELETE FROM enrollments
WHERE student_id = 'S102'
  AND course_code = 'CS205'
  AND semester = 'Payız 2026';
