SELECT * FROM salaries LIMIT 20;

SELECT *
FROM salaries
WHERE
	year <= 2023 -- <> !=--
LIMIT 20;

SELECT *
FROM salaries
WHERE
	exp_level = 'MI'
LIMIT 20;

SELECT *
FROM salaries
WHERE
	exp_level = 'MI'
	AND exp_level <> 'MI'---OR NOT
LIMIT 20;

SELECT *
FROM salaries
WHERE
	exp_level = 'MI'
	AND exp_level <> 'MI'
	OR exp_level <> 'MI'
LIMIT 20;

SELECT *
FROM salaries
WHERE
	exp_level = 'MI'
	AND (exp_level <> 'MI'
	OR exp_level <> 'MI') --2 взаємовиключні умови--
LIMIT 20;

SELECT *
FROM salaries
WHERE 1=1 -- блок where буде відпрацьовано без фільтрів
LIMIT 20;

SELECT *
FROM salaries
WHERE 1=1
	AND year >= 2020  -- > <2023
	AND year <= 2023
LIMIT 20;

SELECT *
FROM salaries
WHERE 1=1
	AND year NOT BETWEEN 2021 AND 2023
	--AND year >= 2020  -- > <2023
	--AND year <= 2023
LIMIT 20;

SELECT *
FROM salaries
WHERE 1=1
	AND year IN (2020, 2021)
	--AND year >= 2020  -- > <2023
	--AND year <= 2023
LIMIT 20;

SELECT *
FROM salaries
WHERE 1=1
	AND year NOT IN (2020, 2021)
	--AND year >= 2020  -- > <2023
	--AND year <= 2023
LIMIT 20;

SELECT DISTINCT job_title
FROM salaries
WHERE 1=1
	AND job_title IN ('Data Analyst', 'Data Scientist')
	--AND year >= 2020  -- > <2023
	--AND year <= 2023
LIMIT 20;

SELECT DISTINCT job_title
FROM salaries
WHERE 1=1
	AND job_title LIKE ('%Data%')
	--AND year >= 2020  -- > <2023
	--AND year <= 2023
LIMIT 20;

SELECT DISTINCT job_title
FROM salaries
WHERE 1=1
	AND job_title LIKE ('Data Sc%')
	--AND year >= 2020  -- > <2023
	--AND year <= 2023
LIMIT 20;

SELECT DISTINCT job_title
FROM salaries
WHERE 1=1
	AND job_title LIKE ('Data_A%') -- символ _ це один б-я символ, % б-я -ть символів
	--AND year >= 2020  -- > <2023
	--AND year <= 2023
LIMIT 20;

SELECT DISTINCT job_title
FROM salaries
WHERE 1=1
	AND job_title NOT LIKE ('Data_A%') --LIKE чутливий до регістру
LIMIT 20;

SELECT DISTINCT job_title
FROM salaries
WHERE 1=1
	AND job_title NOT LIKE ('_ata_A%')
LIMIT 20;

SELECT DISTINCT job_title
FROM salaries
WHERE 1=1
	AND job_title iLIKE ('_ata_A%') --iLIKE не чутливий до регістру
LIMIT 20;

--ПОШУК ПУСТИХ ЗНАЧЕНЬ

SELECT *
FROM salaries
WHERE 1=1
	AND year IS NULL
LIMIT 20;
--ПОШУК НЕ ПУСТИХ ЗНАЧЕНЬ
SELECT *
FROM salaries
WHERE 1=1
	AND year IS NOT NULL
LIMIT 20;

--РАХУЄМО КІЛЬКІСТЬ РЯДКІВ КОЛОНКИ year де значення не пусті

SELECT COUNT(*)
FROM salaries
WHERE 1=1
	AND year IS NOT NULL
LIMIT 20;

SELECT COUNT(year)
FROM salaries
WHERE 1=1
	--AND year IS NOT NULL не треба впроваджувати
	--оскільки COUNT і так порахує лише не пусті значення бо рахує по колонці
LIMIT 20;


