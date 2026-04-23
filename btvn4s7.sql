create database rest; 
use rest ; 
-- 1. Tạo bảng Khóa học
CREATE TABLE Courses (
    id INT PRIMARY KEY,
    course_name VARCHAR(100)
);

-- 2. Tạo bảng Đăng ký
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    course_id INT -- Cho phép NULL để mô phỏng lỗi hệ thống
);

-- 3. Chèn dữ liệu mẫu
INSERT INTO Courses (id, course_name) VALUES
(1, 'Python Cơ Bản'),
(2, 'Web Django'),
(3, 'Data Science'),
(4, 'SQL Masterclass'); -- Khóa học này CHƯA có ai đăng ký

INSERT INTO Enrollments (enrollment_id, course_id) VALUES
(101, 1), -- Khóa 1 đã có người học
(102, 2), -- Khóa 2 đã có người học
(103, 3), -- Khóa 3 đã có người học
(104, NULL); -- DÒNG RÁC: Gây lỗi cho phép NOT IN 

-- KẾT QUẢ: SQL Masterclass (id: 4)
SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL
); 
-- KẾT QUẢ: SQL Masterclass (id: 4)
SELECT c.*
FROM Courses AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollments AS e
    WHERE e.course_id = c.id
); 