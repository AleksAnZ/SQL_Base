--ВКЛАДЕНІ ЗАПИТИ--
SELECT * FROM salaries LIMIT 20;
/* Вивести всіх спец-в у яких з/п вище середньої в таблиці*/
SELECT * 
FROM salaries 
WHERE salary_in_usd>AVG(salary_in_usd)
--не м викор ф агрегації у блоці WHERE
-- м лише порівняти якусь колонку з якимось значенням
-- а не з ф я ка буде це знач розраховувати
SELECT * 
FROM salaries 
WHERE salary_in_usd>AVG(salary_in_usd);

SELECT AVG(salary_in_usd)
FROM salaries;

--Вкладений запит

SELECT * 
FROM salaries 
WHERE salary_in_usd>
(
	SELECT AVG(salary_in_usd)
		--,MAX (salary_in_usd)
		--підзапит повинен повертати лише один стовпець
	FROM salaries
);

SELECT * 
FROM salaries 
WHERE salary_in_usd>  --порівняння з сер зп
(
	SELECT AVG(salary_in_usd)
	FROM salaries
	WHERE year=2023
)
	AND year=2023;

/* Вивести всіх спеціалістів, 
які живуть в країнах, де середня з/п вища 
за серердню серед усіх країн*/
--1. Пошук сер зп
--2. По кожній країні - сер зп
--3. Порівняти 1 і 2, виводимо перелік країн за умовою
--4. Спеціалісти які прож в цих країнах
*/

SELECT  AVG(salary_in_usd)
FROM salaries;

SELECT
	comp_location
	--, AVG(salary_in_usd) можна і прибрати
FROM salaries
WHERE year=2023
GROUP BY 1
HAVING AVG(salary_in_usd)>
(
SELECT  AVG(salary_in_usd)
FROM salaries
	WHERE year=2023
);

SELECT *
FROM salaries
WHERE emp_location IN ('CA','USA');

SELECT *
FROM salaries
WHERE emp_location IN 
(
SELECT
	comp_location
FROM salaries
WHERE year=2023
GROUP BY 1
HAVING AVG(salary_in_usd)>
(
SELECT  AVG(salary_in_usd)
FROM salaries
	WHERE year=2023
)
);

/* Знайти мінімальну зп 
серед максимальних зп по країнах в 2023*/

--1. Максимальних зп по країнах в 2023
--2. Знайти мін зп

SELECT 
	comp_location
	, MAX (salary_in_usd)
FROM salaries
GROUP BY 1;

SELECT MIN(t.salary_in_usd)
FROM
(
	SELECT 
	comp_location
	, MAX (salary_in_usd) AS salary_in_usd
FROM salaries
GROUP BY 1
) AS t; --застосовуємо псевдонім

--2 спосіб--

SELECT 
	comp_location
	, MAX (salary_in_usd) AS salary_in_usd
FROM salaries
GROUP BY 1
ORDER BY 2 ASC
LIMIT 1;

/*
По кожній професії вивести різницю між середньою з/п
та максимальною з/п усіх спеціалістів
*/
--макс зп
--табл професій і сер зп
--Результат

SELECT job_title
	, (AVG(salary_in_usd))-(MAX(salary_in_usd)) AS rizn
FROM salaries
GROUP BY job_title; ---///різн між сер зп і макс 1 профеії

SELECT 
	job_title
	, AVG(salary_in_usd) -
	(
		SELECT MAX(salary_in_usd)
		FROM salaries
	) AS diff
FROM salaries
GROUP BY job_title;--та максимальною з/п усіх спеціалістів

/*
Вивести дані по співробітнику, 
який отримує 2гу по розміру зп в таблиці
*/

SELECT *
FROM
(
	SELECT
		*
	FROM salaries
	ORDER BY salary_in_usd DESC
	LIMIT 2
	) AS t
ORDER BY salary_in_usd ASC
LIMIT 1;

--2 спосіб з викор просунутого функціоналу блоку LIMIT

SELECT
		*
	FROM salaries
	ORDER BY salary_in_usd DESC
	LIMIT 1 OFFSET 1;