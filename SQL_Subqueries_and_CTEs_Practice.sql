CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name TEXT,
    location TEXT
);

INSERT INTO departments
(dept_id, dept_name, location)
VALUES
(1,'IT','Delhi'),
(2,'HR','Lucknow'),
(3,'Finance','Mumbai'),
(4,'Marketing','Pune'),
(5,'Sales','Kanpur');


CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    name TEXT,
    dept_id INT,
    salary NUMERIC(10,2),
    age INT,
    city TEXT,
    hire_date DATE,
    FOREIGN KEY (dept_id)
    REFERENCES departments(dept_id)
);

INSERT INTO employees
(name, dept_id, salary, age, city, hire_date)
VALUES
('Rahul',1,45000,25,'Delhi','2024-01-15'),
('Priya',2,50000,28,'Lucknow','2023-05-20'),
('Aman',1,40000,22,'Kanpur','2024-03-10'),
('Sneha',3,60000,30,'Mumbai','2022-09-08'),
('Rohit',2,55000,27,'Mumbai','2023-11-01'),
('Anjali',1,48000,24,'Lucknow','2024-02-18'),
('Vikas',3,75000,35,'Kanpur','2021-07-12'),
('Neha',4,65000,29,'Delhi','2022-04-15'),
('Karan',5,58000,31,'Pune','2023-06-09'),
('Sara',4,62000,26,'Lucknow','2024-01-25');


--1. Find employees earning more than the company average salary

SELECT emp_id,name ,salary,dept_id
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

--2. Find the employee with the highest salary

SELECT emp_id,name ,salary,dept_id
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);

--3. Find employees earning more than employee with emp_id = 5

SELECT emp_id,name ,salary,dept_id
FROM employees
WHERE salary > (
    SELECT salary
    FROM employees
    WHERE emp_id = 5
);

--4. Employees in IT or Finance departments

SELECT emp_id,name ,salary,dept_id
FROM employees
WHERE dept_id IN (
    SELECT dept_id
    FROM departments
    WHERE dept_name IN ('IT', 'Finance')
);

--5. Employees NOT in Delhi departments
SELECT emp_id,name ,salary,dept_id,city
FROM employees
WHERE dept_id NOT IN (
    SELECT dept_id
    FROM departments
    WHERE city = 'Delhi'
);

--6. Employees earning more than MINIMUM IT salary

SELECT emp_id,name ,salary,dept_name,city
FROM employees AS e
JOIN departments AS d
ON e.dept_id = d.dept_id
WHERE salary > (
    SELECT MIN(salary)
    FROM employees
    WHERE dept_id = (
        SELECT dept_id
        FROM departments
        WHERE dept_name = 'IT'
    )
);

--7. Employees earning more than EVERY HR employee (above MAX HR salary)

SELECT emp_id,name ,salary,city
FROM employees
WHERE salary > (
    SELECT MAX(salary)
    FROM employees
    WHERE dept_id = (
        SELECT dept_id
        FROM departments
        WHERE dept_name = 'HR'
    )
);

--8. Find employees whose salary is above the average of the top 5 earners
SELECT *
FROM employees
WHERE salary > (
	SELECT AVG(salary) 
	FROM(
	SELECT salary
	FROM employees
	ORDER BY salary DESC
	LIMIT 5
	)
);


--9. Find departments having more employees than the average department size

SELECT *
FROM employees
WHERE dept_id IN (
    SELECT dept_id
    FROM employees
    GROUP BY dept_id
    HAVING COUNT(*) > (
        SELECT AVG(cnt)
        FROM (
            SELECT dept_id, COUNT(*) AS cnt
            FROM employees
            GROUP BY dept_id
        ) AS dept_count
    )
);

--Using CTEs method

WITH avg_count AS (
SELECT AVG(cnt) AS dept_count
	FROM(
		SELECT dept_id, COUNT(*) AS cnt
		FROM employees
		GROUP BY dept_id
) AS subquery)
SELECT *
FROM employees

WHERE dept_id IN (
	SELECT dept_id
	FROM employees
		GROUP BY dept_id
		HAVING COUNT(*) > (SELECT dept_count FROM avg_count)
);
