SELECT * FROM salaries LIMIT 20;
/*
Для кожної професії та відповідного рівня досвіду навести:
-кількість в таблиці
-сер з/п
*/
SELECT DISTINCT job_title
FROM salaries
GROUP BY job_title; 
--LIMIT 20;

SELECT 
	job_title
	, COUNT (*) AS job_nmb
	, ROUND( AVG (salary_in_usd*41), 2) AS salary_avg
FROM salaries
GROUP BY job_title
ORDER BY 2 DESC; 

SELECT 
	job_title
	, exp_level
	, COUNT (*) AS job_nmb
	, ROUND( AVG (salary_in_usd*41), 2) AS salary_avg
FROM salaries
WHERE year=2023
GROUP BY job_title, exp_level
ORDER BY 1,2; 

/*
Для професій які зустрічаються лише 1 раз, навести з/п
*/

SELECT 
	job_title
	--, COUNT (*) AS job_nmb
	, ROUND( AVG (salary_in_usd*41), 2) AS salary_avg
	--агрегація не має сенсу оскільки проф зустр 1 раз
	--але якще не писати агр то не спрацює групування
FROM salaries
WHERE year=2023
--AND COUNT(*)=1 в блоці WHERE не можна викор функцію агрегації
GROUP BY job_title
HAVING COUNT (*)=1
ORDER BY 2 ASC; 

/* 2 рази*/

SELECT 
	job_title
	, ROUND( AVG (salary_in_usd*41), 2) AS salary_avg
FROM salaries
WHERE year=2023
GROUP BY job_title
HAVING COUNT (*)=2
ORDER BY 2 ASC; 

SELECT 
	job_title
	, ROUND( AVG (salary_in_usd*41), 2) AS salary_avg
FROM salaries
WHERE year=2023
GROUP BY job_title
HAVING 
	COUNT (*)=2
	AND ROUND( AVG (salary_in_usd*41), 2) >4000000
ORDER BY 2 ASC; 
-----------------
https://www.sqlzoo.net/wiki/The_JOIN_operation
-----------
1
SELECT matchid, player FROM goal 
  WHERE player LIKE '%Bender' or teamid = 'GER'
2
SELECT id,stadium,team1,team2
  FROM game
JOIN goal on game.id = goal.matchid
WHERE player LIKE '%Bender'
3
SELECT player, teamid, stadium, mdate
  FROM game JOIN goal ON (id=matchid)
  WHERE teamid = 'GER'
  
4
SELECT  team1, team2, player
  FROM game JOIN goal ON (id=matchid)
  WHERE player LIKE 'Mario%'
5
SELECT player, teamid, coach, gtime
  FROM goal
  JOIN eteam on teamid=id
 WHERE gtime<=10
6
SELECT mdate, teamname
  FROM game
  JOIN eteam on (game.team1=eteam.id)
  where coach='Fernando Santos'
7
SELECT player
  FROM game
  JOIN goal on (id=matchid)
  where stadium='National Stadium, Warsaw'
8
SELECT DISTINCT player
  FROM game JOIN goal ON matchid = id 
    WHERE (team1='GER' OR team2='GER') AND NOT teamid='GER'
9
SELECT teamname, COUNT(*)
  FROM eteam JOIN goal ON id=teamid
  GROUP BY teamname
 10
SELECT stadium, COUNT(1)
FROM game
JOIN goal ON id=matchid
GROUP BY stadium
11
SELECT matchid, mdate, COUNT(teamid)
  FROM game JOIN goal ON matchid = id 
  WHERE (team1 = 'POL' OR team2 = 'POL')
GROUP BY matchid, mdate

12
SELECT matchid, mdate, COUNT(teamid)
  FROM game JOIN goal ON matchid = id 
  WHERE teamid= 'GER'
GROUP BY matchid, mdate

13
SELECT mdate,
  team1,
  SUM(CASE WHEN teamid=team1 THEN 1 ELSE 0 END) score1,
  team2,
  SUM(CASE WHEN teamid=team2 THEN 1 ELSE 0 END) score2
  FROM game 
  LEFT JOIN goal ON matchid = id
GROUP BY mdate, matchid, team1, team2
ORDER BY mdate;