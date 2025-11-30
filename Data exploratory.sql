

SELECT company , SUM(total_laid_off)
FROM layoffs_stagging2
GROUP BY company
ORDER BY 2 DESC;

SELECT industry , SUM(total_laid_off)
FROM layoffs_stagging2
GROUP BY industry
ORDER BY 2 DESC;

SELECT country , SUM(total_laid_off)
FROM layoffs_stagging2
GROUP BY country
ORDER BY 2 DESC;

SELECT YEAR(`date`) , SUM(total_laid_off)
FROM layoffs_stagging2
GROUP BY YEAR(`date`) 
ORDER BY 1 DESC;

SELECT stage , SUM(total_laid_off)
FROM layoffs_stagging2
GROUP BY stage
ORDER BY 1 DESC;

SELECT SUBSTRING(`date` , 1,7) AS `year` , SUM(total_laid_off)
FROM layoffs_stagging2
WHERE SUBSTRING(`date` , 1,7) IS NOT NULL
GROUP BY `year` 
ORDER BY 1 ASC; 

WITH rolling_total AS
(
SELECT SUBSTRING(`date` , 1,7) AS `year` , SUM(total_laid_off) AS total_off
FROM layoffs_stagging2
WHERE SUBSTRING(`date` , 1,7) IS NOT NULL
GROUP BY `year` 
ORDER BY 1 ASC
)
SELECT `year` , total_off, SUM(total_off) OVER(ORDER BY `year`) AS rolling
FROM rolling_total;

SELECT company ,YEAR(`date`), SUM(total_laid_off)
FROM layoffs_stagging2
GROUP BY company ,YEAR(`date`)
ORDER BY company ASC;

WITH company_year  (company , years , total_laid_off) AS
(
SELECT company ,YEAR(`date`), SUM(total_laid_off)
FROM layoffs_stagging2
GROUP BY company ,YEAR(`date`)
), Company_rank AS
(
SELECT *,
DENSE_RANK() 
OVER(PARTITION BY years ORDER BY total_laid_off DESC) AS Ranking
FROM company_year
WHERE years IS NOT NULL
ORDER BY Ranking ASC
)
SELECT *
FROM Company_rank
WHERE Ranking <= 5;
