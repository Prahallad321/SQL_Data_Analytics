SELECT*FROM employee3;

SELECT first_name, salary, (salary*0.10) AS Bonus FROM employee3;

--CALCULATE NEW SALARY
SELECT first_name, last_name, salary,
       (salary*12) AS Annual_Salary,
	   (salary*0.05) AS increment_salary,
	   (salary + salary*0.05) AS new_salary,
	   (salary*1.05) AS new_salary2
FROM employee3;	   
	   














