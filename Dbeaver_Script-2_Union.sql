--ВЕРТИКАЛЬНЕ ПОЄДНАННЯ ДАНИХ--

SELECT EMAIL
FROM Customer c
UNION
SELECT EMAIL
FROM Employee e;
-- поєднано емейли замовників і співробітників

SELECT 
	'Customer' AS type
	, EMAIL
FROM Customer c
UNION--повертає лише ті знач які не повторюються
SELECT 
	'Employee' AS type
	,EMAIL
FROM Employee e;


SELECT 
	'Customer' AS type
	, EMAIL
FROM Customer c
UNION ALL--повертає всі знач незалежно чи є дублікати
SELECT 
	'Employee' AS type
	,EMAIL
FROM Employee e;

SELECT 
	'Customer' AS type
	, EMAIL
FROM Customer c
INTERSECT --виволить всі значення 1го запиту з умовою що вони є в 2му запиті
SELECT 
	'Employee' AS type
	,EMAIL
FROM Employee e;

SELECT 
	'Customer' AS type
	, EMAIL
FROM Customer c
EXCEPT --виволить всі значення 1го запиту з умовою що їх нема в 2му запиті
SELECT 
	'Employee' AS type
	,EMAIL
FROM Employee e;

--salaries--приклад

select 
	'min_salary' as parametr
	, MIN(salary_in_usd) as value
from salaries
UNION
select 
	'max_salary' as parametr
	,MAX(salary_in_usd)
from salaries;