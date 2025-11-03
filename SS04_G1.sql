-- Tạo bảng STUDENTS (Sinh viên)
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    major VARCHAR(50),
    gpa DECIMAL(3,2)
);

-- Tạo bảng SCHOLARSHIPS (Học bổng)
CREATE TABLE scholarships (
    id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(id),
    name VARCHAR(50),
    amount DECIMAL(10,2),
    year INT
);

-- Chèn dữ liệu vào bảng STUDENTS
INSERT INTO students (name, age, major, gpa) VALUES
    ('An', 20, 'CNTT', 3.5),
    ('Bình', 21, 'Toán', 3.2),
    ('Cường', 22, 'CNTT', 3.8),
    ('Dương', 20, 'Vật lý', 3.0),
    ('Em', 21, 'CNTT', 2.9);

-- Chèn dữ liệu vào bảng SCHOLARSHIPS
INSERT INTO scholarships (student_id, name, amount, year) VALUES
    (1, 'Học bổng xuất sắc', 1000, 2025),
    (3, 'Học bổng xuất sắc', 1200, 2025),
    (2, 'Học bổng khuyến khích', 500, 2025),
    (4, 'Học bổng khuyến khích', 400, 2025);

-- 1. Thêm học bổng mới cho sinh viên "Em" với tên "Học bổng khuyến khích" và giá trị 450 cho năm 2025
INSERT INTO scholarships(student_id, name, amount, year)
    VALUES (5,'Học bổng khuyến khích', 450, 2025);

-- 2. Cập nhật GPA của sinh viên có học bổng "Học bổng xuất sắc" lên 4.0
UPDATE students s
    SET gpa = 4.0
    FROM scholarships sc
WHERE s.id = sc.student_id AND
      sc.name = 'Học bổng xuất sắc';
select * from students;

-- 3. Xóa các học bổng của sinh viên có GPA < 3.0
DELETE FROM scholarships sc
USING students s
WHERE s.id = sc.student_id
AND s.gpa < 3.0;

-- 4. Liệt kê tên sinh viên, chuyên ngành, tên học bổng và số tiền của các học bổng năm 2025, sắp xếp theo số tiền giảm dần
SELECT s.name, s.major, sc.name as "Ten Hoc Bong", sc.amount
    FROM scholarships sc
JOIN students s on sc.student_id = s.id
ORDER BY sc.amount DESC;

-- 5.Liệt kê các sinh viên có nhiều hơn 1 học bổng (sử dụng GROUP BY và HAVING)
SELECT s.name, COUNT(sc.id) as "SoLuongHocBong"
FROM scholarships sc
         JOIN students s on sc.student_id = s.id
GROUP BY s.name
HAVING COUNT(sc.id) > 1;

-- 6.Liệt kê sinh viên có tên chứa chữ 'C' và nhận học bổng > 1000
SELECT s.name as student_name, sc.name as hoc_bong
    FROM scholarships sc
JOIN students s on s.id = sc.student_id
WHERE s.name ilike '%C%' AND sc.name like 'Học bổng xuất sắc';

-- 7. Hiển thị 2 sinh viên đầu tiên theo GPA giảm dần, sử dụng LIMIT/OFFSET
SELECT name, gpa
    FROM students
ORDER BY gpa DESC
LIMIT 2;
