create table Salary (
       salary_id serial primary key ,
       full_name varchar(100) not null,
       salary_department varchar(150) not null,
       salary_position varchar(200) not null,
       salary int ,
       bonus int ,
       year int
);
INSERT INTO Salary (full_name, salary_department,salary_position , salary, bonus, year) VALUES
                   ('Nguyễn Văn Huy', 'IT', 'Developer', 18000000, 1000000, 2021),
                   ('Trần Thị Mai', 'HR', 'Recruiter', 12000000, NULL, 2020),
                   ('Lê Quốc Trung', 'IT', 'Tester', 15000000, 800000, 2023),
                   ('Nguyễn Văn Huy', 'IT', 'Developer', 18000000, 1000000, 2021),
                   ('Phạm Ngọc Hân', 'Finance', 'Accountant', 14000000, NULL, 2019),
                   ('Bùi Thị Lan', 'HR', 'HR Manager', 20000000, 3000000, 2018),
                   ('Đặng Hữu Tài', 'IT', 'Developer', 17000000, NULL, 2022);
--Xóa các bản ghi trùng nhau hoàn toàn về tên, phòng ban và vị trí
DELETE FROM Salary a
    USING Salary b
WHERE a.salary_id > b.salary_id
  AND a.full_name = b.full_name
  AND a.salary_department = b.salary_department
  AND a.salary_position = b.salary_position;
--Tăng 10% lương cho những nhân viên làm trong phòng IT có mức lương dưới 18,000,000
UPDATE Salary
SET salary = salary * 1.1
WHERE salary_department = 'IT' AND salary < 18000000;
--Với nhân viên có bonus IS NULL, đặt giá trị bonus = 500000
UPDATE Salary
SET bonus = 500000
WHERE bonus IS NULL;
---Hiển thị danh sách nhân viên thuộc phòng IT hoặc HR, gia nhập sau năm 2020, và có tổng thu nhập (salary + bonus) lớn hơn 15,000,000
--Chỉ lấy 3 nhân viên đầu tiên sau khi sắp xếp giảm dần theo tổng thu nhập
SELECT *
FROM Salary
WHERE (salary_department = 'IT' OR salary_department = 'HR')
  AND year > 2020
  AND (salary + bonus) > 15000000
ORDER BY (salary + bonus) DESC
LIMIT 3;
--Tìm tất cả nhân viên có tên bắt đầu bằng “Nguyễn” hoặc kết thúc bằng “Hân”
SELECT *
FROM Salary
WHERE full_name LIKE 'Nguyễn%'
   OR full_name LIKE '%Hân';
--Liệt kê các phòng ban duy nhất có ít nhất một nhân viên có bonus IS NOT NULL
SELECT DISTINCT salary_department
FROM Salary
WHERE bonus IS NOT NULL;
--Hiển thị nhân viên gia nhập trong khoảng từ 2019 đến 2022 (BETWEEN)
SELECT *
FROM Salary
WHERE year BETWEEN 2019 AND 2022;