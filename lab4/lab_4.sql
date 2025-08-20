--1 data type checking 
/*SELECT 
    COLUMN_NAME, 
    DATA_TYPE
FROM 
    INFORMATION_SCHEMA.COLUMNS
WHERE 
    TABLE_NAME = 'LAB4_sourcedata';
*/

--Drop table Province_population

--- Province_population
CREATE TABLE Province_population (
    province NVARCHAR(100) PRIMARY KEY,
    population NVARCHAR(100)
);

--select * from Province_population

INSERT INTO Province_population (province,population)
SELECT 
    SUM(CAST(population AS INT)) AS population,
    province
FROM 
    LAB4_sourcedata
GROUP BY 
    province;


    --Drop table Province

--3  identify prvince 
CREATE TABLE province (
    province NVARCHAR(100) PRIMARY KEY
);

INSERT INTO province (province)
SELECT DISTINCT province
FROM LAB4_sourcedata;


--select * from Province_population

select * from MonthlyStatistics