/*select*
from layoffs;

-- 1. Remove Duplicates
-- 2.Standardize the data
-- 3.Null values or blank values
-- 4.Remove columns or rows

create table layoffs_staging
like layoffs;

select*
from layoffs_staging;

Insert layoffs_staging
select*
from layoffs;

SELECT COUNT(*)
FROM layoffs_staging;

# drop table layoffs_staging;

select*
from layoffs;

select*,
row_number() over(
PARTITION BY company,industry,total_laid_off,percentage_laid_off,`date`) as row_num
from layoffs_staging;

with duplicate_cte as  
(
 select*,
row_number() over(
PARTITION BY company,industry,location,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as row_num
from layoffs_staging
)
/*select*
from duplicate_cte 
where row_num>1;

select*
from layoffs_staging
where company='oda'; 

select*
from layoffs_staging
where company='casper'; */

/*delete
from duplicate_cte 
where row_num>1;*/


/*CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;*/

/*USE world_layoffs;
SHOW TABLES;*/

/*select*
from layoffs_staging2;*/

insert into layoffs_staging2
select*,
row_number() over(
PARTITION BY company,industry,location,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as row_num
from layoffs_staging;

select*
from layoffs_staging2;


delete 
from layoffs_staging2
where row_num>1;


select* 
from layoffs_staging2
where row_num>1;


-- Standardizing data

/*select company,trim(company)
from layoffs_staging2;

update layoffs_staging2
set company=trim(company);

select distinct industry
from layoffs_staging2
order by 1;

select* 
from layoffs_staging2
where industry like 'crypto%';

update layoffs_staging2
set industry='crypto'
where industry like 'Crypto%';

select distinct industry
from layoffs_staging2;

select *
from layoffs_staging2
where country like 'united states%'
order by 1;

select distinct country,Trim(Trailing'.' From country)
from layoffs_staging2
order by 1;

update layoffs_staging2
set country = trim(Trailing'.'From country)
where country='United States%';

select `date`,
str_to_date(`date`,'%m%d%Y')
from layoffs_staging2;

select `date`
from layoffs_staging2;

alter table layoffs_staging2
modify column `date` Date;*/

/*select*
from layoffs_staging2;*/

select*
from layoffs_staging2
where total_laid_off IS NULL;

select*
from layoffs_staging2
where industry IS NULL
OR industry='';

select*
from layoffs_staging2
where company like 'Bally%'; 

/*select*
from layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company=t2.company
    and t1.location=t2.location
where t1.industry IS NULL
AND t2.industry IS NOT NULL */

select t1.industry,t2.industry
from layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company=t2.company
where (t1.industry IS NULL OR t1.industry='')
AND t2.industry IS NOT NULL;

  
update layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company=t2.company
set t1.industry=t2.industry
where t1.industry IS NULL
AND t2.industry IS NOT NULL;  

/*update layoffs_staging2
set industry = NULL
where industry='';*/

select*
from layoffs_staging2;

select*
from layoffs_staging2
where total_laid_off IS NULL
AND percentage_laid_off IS NULL;

 DELETE	
 from layoffs_staging2
where total_laid_off IS NULL
AND percentage_laid_off IS NULL;

select*
from layoffs_staging2;

Alter table layoffs_staging2
drop column row_num;