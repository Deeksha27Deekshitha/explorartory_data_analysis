-- EDA -- 

-- Here we are jsut going to explore the data and find trends or patterns or anything interesting like outliers

-- normally when you start the EDA process you have some idea of what you're looking for

-- with this info we are just going to look around and see what we find!

SELECT * 
FROM layoffs_staging2;

-- EASIER QUERIES

SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM layoffs_staging2;

select * from layoffs_staging2
where percentage_laid_off=1
order by total_laid_off desc;

select company , sum(total_laid_off) as SUM
from layoffs_staging2
group by company
order by 2 DESC;

select min(`date`) , max(`date`)
from layoffs_staging2;

SELECT YEAR(date), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR(date)
ORDER BY 1 ASC;

SELECT stage, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY stage
ORDER BY 2 DESC;


SELECT country, SUM(percentage_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC;

--- only month
select substring(`date` , 6 , 2) as  MONTH
from layoffs_staging2;

select substring(`date` , 1 , 7) as  MONTH , sum(total_laid_off)
from layoffs_staging2
where substring(`date` , 1 , 7) is not null
group by MONTH
order by 1 asc;

with ROlling_Total as(
select substring(`date` , 1 , 7) as  `MONTH` , sum(total_laid_off) as total_off
from layoffs_staging2
where substring(`date` , 1 , 7) is not null
group by MONTH
order by 1 asc
)
select `MONTH` ,total_off, sum(total_off)
over( order by `MONTH`) rolling_total
from ROlling_Total;

with Company_Year(comapny , year ,  total_laid_off) as
(
SELECT company, YEAR(date) AS year, SUM(total_laid_off) AS total_laid_off
  FROM layoffs_staging2
  GROUP BY company, YEAR(date)
  ),company_year_ranking as 
  (
  select * ,dense_rank() over(partition by year order by total_laid_off desc) as ranking
  from Company_Year
  where year is not null
  )
  select * from company_year_ranking
  where ranking >=  5;

