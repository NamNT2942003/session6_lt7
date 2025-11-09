DROP SCHEMA IF EXISTS lt7 CASCADE;
CREATE SCHEMA lt7;
SET search_path TO lt7;
CREATE TABLE Department (
                            id SERIAL PRIMARY KEY,
                            name VARCHAR(50)
);

CREATE TABLE Employee (
                          id SERIAL PRIMARY KEY,
                          full_name VARCHAR(100),
                          department_id INT REFERENCES Department(id),
                          salary NUMERIC(10,2)
);

INSERT INTO Department (name)
VALUES
    ('Kỹ thuật'),
    ('Kinh doanh'),
    ('Nhân sự'),
    ('Marketing'),
    ('Kế toán');

INSERT INTO Employee (full_name, department_id, salary)
VALUES
    ('Nguyễn Văn A', 1, 65000.00),
    ('Trần Thị B', 2, 58000.00),
    ('Lê Minh C', 1, 70000.00),
    ('Phạm Thị D', 4, 52000.00),
    ('Hoàng Văn E', 3, 55000.00);

SELECT e.full_name,d.name FROM Employee e join Department D on D.id = e.department_id;


SELECT d.name as department_name,avg(e.salary) as avg_salary FROM Employee e join Department D on D.id = e.department_id
group by d.name;

SELECT d.name as department_name,avg(e.salary) as avg_salary FROM Employee e join Department D on D.id = e.department_id
group by d.name
having avg(e.salary) > 10000000
;
SELECT * FROM Department D LEFT JOIN Employee E on D.id = E.department_id
WHERE E.id IS NULL

