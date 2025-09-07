SELECT * FROM salaries LIMIT 10;

/* #1. Вивести з/п спеціалістів ML Engineer в 2023 році, 
додати сортування за зростанням з/п.*/

SELECT
	salary_in_usd AS salary
	--, year
	--, job_title
FROM salaries
WHERE 
	year = 2023
	AND job_title = 'ML Engineer'
ORDER BY 1 /*salary_in_usd*/ /*ASC*/ DESC
LIMIT 10;

/* #2. Надати країну (company_location), 
в якій зафіксована найменша з/п спеціаліста в сфері Data Scientist в 2023 році*/

SELECT 
	comp_location
	, salary_in_usd
	,job_title
	,year
FROM salaries
WHERE
	year = 2023
	AND job_title = 'Data Scientist'
ORDER BY 2 ASC
LIMIT 1;

/* #3. Вивести топ 5 з/п серед усіх спеціалістів, 
які працюють повністю віддалено (remote_ratio=100) */

SELECT 
	salary_in_usd AS salary
	, remote_ratio
FROM salaries
WHERE
	remote_ratio = 100
ORDER BY 1 DESC
LIMIT 5;

/* #4. Вивести унікальні значення для колонки. */

SELECT DISTINCT remote_ratio
FROM salaries;

/* #5. Вивести кількість унікальних значень колонки. */

SELECT COUNT(DISTINCT(comp_location))
FROM salaries;

/* #6. Вивести середню, мінімальну та максмальну з/п для 2023 року. */

SELECT
	ROUND(AVG(salary_in_usd),2) AS avg_salary_in_usd
	, MIN(salary_in_usd)        AS min_salary_in_usd
	, MAX(salary_in_usd)        AS max_salary_in_usd
FROM salaries;

/* #7. Вивести 5 найвищих з/п в 2023 році для представників спеціальності ML Engineer у гривні. */

SELECT
	salary_in_usd
	, year
	, job_title
	, (salary_in_usd * 38) AS salary_in_uah
FROM salaries
WHERE
	year = 2023
	AND job_title = 'ML Engineer'
ORDER BY 1 DESC
LIMIT 5;

/* #8. Вивести унікальні значення колонки remote_ratio, 
формат даних має бути дробовим з двома знаками після коми. 
Приклад: значення "50" має відображатись у форматі "0,50". */

SELECT DISTINCT ROUND((remote_ratio/100.0),2) AS remote_frac
FROM salaries;

/* #9. Вивести всі дані таблиці, додавши колонку 'exp_level_full' 
з повною назвою рівнів досвіду працівників відповідно до колонки exp_level. */

SELECT *
	,CASE
		WHEN exp_level = 'EN' THEN 'Entry-level'
		WHEN exp_level = 'MI' THEN 'Mid-level'
		WHEN exp_level = 'SE' THEN 'Senior-level'
		ELSE 'Executive-level' END AS exp_level_full
FROM salaries 
LIMIT 10;

SELECT *
	,CASE
		WHEN salary_in_usd < 50000 THEN 'Category 1'
		WHEN salary_in_usd < 100000 THEN 'Category 2'
		WHEN salary_in_usd < 150000 THEN 'Category 3'
		ELSE 'Category 4' END AS salary_level_category
FROM salaries 
LIMIT 10;

/* #10. Дослідити всі колонки на наявність відсутніх значень*/

SELECT COUNT (*)
FROM salaries;
/*COUNT (*) кількість рядків цієї таблиці і відповідно кожної колонки, 
ми не знаєм чи є там пусті значення а знаємо лише кількість
SELECT COUNT (salary_in_usd)*/
FROM salaries;
/*COUNT колонки рахуватиме тільки наявні значення рядків
тоді буде різна кількість*/

SELECT COUNT (salary_in_usd)
FROM salaries;

SELECT COUNT (*)-COUNT (salary_in_usd)
FROM salaries;

