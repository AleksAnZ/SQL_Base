--Робота з новими даними--ПЕРШІ КРОКИ
SELECT *
FROM salaries
LIMIT 10;

SELECT COUNT (*)
FROM salaries;

SELECT
	COUNT (*)
	, COUNT(*)-COUNT(salary_in_usd) AS missing_values
FROM salaries; 
--пошук к-і відсутніх значень у певній колонці

SELECT
	job_title
	,COUNT(*)
FROM salaries
GROUP BY 1
ORDER BY 2 DESC
LIMIT 10;
--зробили візуалізацію

SELECT
	job_title
	,exp_level
	,MIN(salary_in_usd)
	,MAX(salary_in_usd)
	,ROUND(AVG(salary_in_usd),2) AS avg
	,stddev(salary_in_usd)--стандартне відхилення, елемент описової статистики
FROM salaries
GROUP BY 1,2;
--ORDER BY 2 DESC
--LIMIT 10;

SELECT
	salary_in_usd
	,COUNT(*)
FROM salaries
GROUP BY 1;

SELECT
	TRUNC(salary_in_usd,-1)--заокруглення на 1 знак
	,COUNT(*)
FROM salaries
GROUP BY 1;

--зробимо категорії--

SELECT
	CASE
		WHEN salary_in_usd <=10000 THEN 'A'
		WHEN salary_in_usd <=20000 THEN 'B'
		WHEN salary_in_usd <=50000 THEN 'C'
		WHEN salary_in_usd <=100000 THEN 'D'
		WHEN salary_in_usd <=200000 THEN 'E'
		ELSE 'F' END AS salary_category
	,COUNT(*)
FROM salaries
GROUP BY 1;

--перевіримо кореляцію даних - чи зміна одних даних впливатиме на зміну інших

SELECT
	corr(remote_ratio,salary_in_usd)
FROM salaries;


