-- Fakültələr (8)
INSERT INTO departments (dept_id, dept_name, building) VALUES
    (1, 'Kompüter elmləri', 'A korpusu'),
    (2, 'Riyaziyyat',       'C korpusu'),
    (3, 'İqtisadiyyat',     'B korpusu'),
    (4, 'Fizika',           'D korpusu'),
    (5, 'Kimya',            'D korpusu'),
    (6, 'Biologiya',        'E korpusu'),
    (7, 'Tarix',            'F korpusu'),
    (8, 'Filologiya',       'F korpusu');

-- Müəllimlər (12)
INSERT INTO instructors (instructor_id, full_name, dept_id) VALUES
    (1,  'R. Həsənov',    1),
    (2,  'N. İsmayılov',  1),
    (3,  'L. Əliyeva',    2),
    (4,  'K. Rzayev',     2),
    (5,  'F. Quliyev',    3),
    (6,  'S. Nəbiyeva',   4),
    (7,  'A. Mustafayev', 3),
    (8,  'G. Cəfərova',   5),
    (9,  'E. Babayev',    6),
    (10, 'M. Orucova',    7),
    (11, 'V. Səlimov',    8),
    (12, 'T. Ağayeva',    1);

-- Kurslar (20)
INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
    ('CS101',   'Proqramlaşdırmaya giriş', 4, 1, 1),
    ('CS205',   'Verilənlər bazası',       3, 1, 2),
    ('CS301',   'Alqoritmlər',             5, 1, 1),
    ('MATH101', 'Riyazi analiz',           5, 2, 4),
    ('MATH201', 'Xətti cəbr',              3, 2, 3),
    ('MATH210', 'Ehtimal nəzəriyyəsi',     4, 2, 4),
    ('ECON110', 'Mikroiqtisadiyyat',       3, 3, 5),
    ('ECON120', 'Makroiqtisadiyyat',       3, 3, 5),
    ('PHYS101', 'Ümumi fizika',            4, 4, 6),
    ('PHYS220', 'Kvant fizikası',          4, 4, 6),
    ('CS310',   'Kompüter şəbəkələri',     4, 1, 2),
    ('CS320',   'Əməliyyat sistemləri',    5, 1, 12),
    ('CS330',   'Veb proqramlaşdırma',     3, 1, 12),
    ('MATH220', 'Diskret riyaziyyat',      4, 2, 3),
    ('ECON205', 'Statistika',              4, 3, 7),
    ('CHEM101', 'Ümumi kimya',             4, 5, 8),
    ('CHEM210', 'Üzvi kimya',              5, 5, 8),
    ('BIO101',  'Ümumi biologiya',         3, 6, 9),
    ('HIST101', 'Azərbaycan tarixi',       2, 7, 10),
    ('PHIL101', 'Azərbaycan dili',         2, 8, 11);
