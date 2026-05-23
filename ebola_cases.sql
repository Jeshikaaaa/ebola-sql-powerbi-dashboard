CREATE DATABASE Ebola;
USE Ebola;
SELECT * FROM ebola.data_dictionary;
SELECT * FROM ebola.ebola_clinical;
SELECT * FROM ebola.ebola_country_yearly;
SELECT * FROM ebola.ebola_master;
SHOW tables;
DESC ebola_master;
DESC ebola_country_yearly;
DESC ebola_master;
DESC ebola_monthly_trends;
DESC ebola_outbreak_timeline;
DESC ebola_outbreaks;
DESC ebola_transmission_factors;
DESC ebola_virus_facts;
DESC ebola_virus_species;

SELECT *
FROM ebola_country_yearly
LIMIT 10;

#TOTAL EBOLA cases worldwide
SELECT SUM(confirmed_cases) as total_confirmed_cases
FROM ebola_country_yearly;

#total death
SELECT SUM(deaths) as total_deaths
FROM ebola_country_yearly;

#total recoveries
SELECT SUM(recovered) as total_recovered
FROM ebola_country_yearly;

#total countries
SELECT COUNT(distinct country) as total_countries
FROM ebola_country_yearly;

#total years
SELECT MIN(year) as first_year,
		MAX(year) as last_year
FROM ebola_country_yearly;

#yearly cases and death trends
SELECT year,
		SUM(confirmed_cases) as total_cases,
        SUM(deaths) as total_deaths,
        SUM(recovered) as total_recovered
FROM ebola_country_yearly
GROUP BY year
ORDER BY year;

#Worst outbreak year
SELECT year,
		SUM(confirmed_cases) as total_cases
FROM ebola_country_yearly
GROUP BY year
ORDER BY total_cases DESC
LIMIT 1;

#Cases by country
SELECT country,
		SUM(confirmed_cases) as total_cases
FROM ebola_country_yearly
GROUP BY country
ORDER BY total_cases DESC;

#Death by country
SELECT country,
		SUM(deaths) as total_deaths
FROM ebola_country_yearly
GROUP BY country
ORDER BY total_deaths DESC;

#Recovery rate by country
SELECT country,
		ROUND((SUM(recovered) / SUM(confirmed_cases)) * 100,2) as recovery_rate
FROM ebola_country_yearly
group by country
ORDER BY recovery_rate DESC;

# Regional Case and Deaths
SELECT who_region,
		SUM(confirmed_cases) AS total_cases,
        SUM(deaths) as total_deaths
FROM ebola_country_yearly
GROUP BY who_region;

#Regional Fatality Rate
SELECT who_region,
		ROUND((sum(deaths) / SUM(confirmed_cases)) * 100,2) as death_rate
FROM ebola_country_yearly
GROUP BY who_region;

#Highest Fatality Rate
SELECT country,
		year,
        case_fatality_rate
FROM ebola_country_yearly
ORDER BY case_fatality_rate DESC;

# average fatality rate
SELECT ROUND(AVG(case_fatality_rate),2) as avg_fatality_rate
FROM ebola_country_yearly;

#Recovery analysis
#Total recoveries
SELECT SUM(recovered) as total_recoveries
FROM ebola_country_yearly;

#Recovery trend by year
SELECT year,
		SUM(recovered) as total_recoveries
FROM ebola_country_yearly
GROUP BY year 
ORDER BY year;

# total hospitalized cases
SELECT SUM(hospitalized) as avg_hospitalized
FROM ebola_country_yearly;

# Hospitalized cases by country
SELECT country,
       SUM(hospitalized) AS hospitalized_cases
FROM ebola_country_yearly
GROUP BY country
ORDER BY hospitalized_cases DESC;

#Hospitalized Rate
SELECT country,
		ROUND((SUM(hospitalized) / SUM(confirmed_cases)) * 100,2) as hospitalization_rate
FROM ebola_country_yearly
GROUP BY country;

# ICU cases by country
SELECT country,
		SUM(icu_admissions) as total_icu_cases
FROM ebola_country_yearly
GROUP BY country
ORDER BY total_icu_cases DESC;

#ICU rate
SELECT country,
		ROUND((SUM(icu_admissions) / SUM(confirmed_cases)) *100,2) as icu_rate
FROM ebola_country_yearly
GROUP BY country;

#Total Human transmission cases
SELECT SUM(human_to_human_cases) as total_human_transmission
FROM ebola_country_yearly;

#Human transmission by country
SELECT country,
		ROUND((SUM(human_to_human_cases) / SUM(confirmed_cases)) *100,2) as transmission_rate
FROM ebola_country_yearly
GROUP BY country;

#Geographic analysis
SELECT country,
		longitude, latitude,
        confirmed_cases,
        deaths
FROM ebola_country_yearly;

# Ranking Countries by cases
SELECT country,
		SUM(confirmed_cases) as total_cases,
        RANK() OVER(ORDER BY SUM(confirmed_cases) DESC) as ranking
FROM ebola_country_yearly
GROUP BY country;

#Severity Classification
SELECT country,
       year,
       confirmed_cases,
       CASE
           WHEN confirmed_cases > 10000 THEN 'Extreme'
           WHEN confirmed_cases > 1000 THEN 'High'
           WHEN confirmed_cases > 100 THEN 'Medium'
           ELSE 'Low'
       END AS severity_level
FROM ebola_country_yearly;

#Death percentage
SELECT country,
		ROUND((SUM(deaths) / SUM(confirmed_cases)) * 100,2) as death_percentage
FROM ebola_country_yearly
GROUP by country
ORDER BY death_percentage DESC;

CREATE VIEW ebola_dashboard AS
SELECT year,
       country,
       who_region,
       syndrome,
       confirmed_cases,
       deaths,
       recovered,
       hospitalized,
       icu_admissions,
       human_to_human_cases,
       case_fatality_rate
FROM ebola_country_yearly;

COMMIT;