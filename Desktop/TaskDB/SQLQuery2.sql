
SELECT e.name From Employee e
order by e.name ASC

SELECT e.name FROM Employee e
WHERE e.salary > 2000 AND e.months <10
ORDER BY e.employee_id 

SELECT count(*) From CITY c
WHERE c.POPULATION > 100000

SELECT SUM(population) FROM CITY
WHERE District ='California'

SELECT AVG(population) FROM CITY
WHERE District = 'California'

SELECT ROUND(Avg(population),0) FROM CITY