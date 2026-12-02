-- Exercises to Practice

#View the whole table
SELECT *
FROM layoffs_staging2;

-- Exercise 1: warm-up
-- For the year 2022, show each industry and how many layoff events it had 
-- (count the rows, not the people laid off). 
-- Only show industries with more than 20 events. 
-- Put the industry with the most events at the top.

#EXERCISE 1
SELECT industry, COUNT(*) AS events	#use an alias to avoid repititon
FROM layoffs_staging2
WHERE YEAR(`date`) = 2022 #Everyone from the year 2022
GROUP BY industry	#group by the industry
HAVING events > 20	#where they have more than 20 events
ORDER BY events DESC;	#order by who has the most events

-- Exercise 2
-- For each year in the dataset, show:
# 		the year
# 		the total number of people laid off
#		the number of different companies that had layoffs that year
#		Leave out rows where the year is NULL. Show the years in order, oldest first.

#Select the year, total amount of layoffs and unique companies
SELECT YEAR(`date`) AS years, SUM(total_laid_off) AS total_laid_off, COUNT(DISTINCT company) AS companies
FROM layoffs_staging2
WHERE YEAR(`date`) IS NOT NULL 	#no null values
GROUP BY YEAR(`date`)		
ORDER BY YEAR(`date`) ASC;		#order from lowest year