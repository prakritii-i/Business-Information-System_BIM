CREATE TABLE BranchDistribution (
    Province VARCHAR(50),
    District VARCHAR(50),
    Class_A INT,
    Class_B INT,
    Class_C INT,
    Total INT,
    Population INT,
    Pop_Per_Branch INT
);
--1
select * from BranchDistribution;

SELECT 
    COLUMN_NAME, 
    DATA_TYPE
FROM 
    INFORMATION_SCHEMA.COLUMNS
WHERE 
    TABLE_NAME = 'BranchDistribution';

SELECT 
    Province,
    SUM(Total) AS Total_Branches
FROM 
    BranchDistribution
GROUP BY 
    Province
ORDER BY 
    Total_Branches DESC;

SELECT 
    Province,
    ROUND(AVG(Pop_Per_Branch), 2) AS Avg_Population_Per_Branch
FROM 
    BranchDistribution
GROUP BY 
    Province
ORDER BY 
    Avg_Population_Per_Branch DESC;

SELECT 
    Province,
    District,
    COALESCE(Class_A, 0) AS Class_A,
    COALESCE(Class_B, 0) AS Class_B,
    COALESCE(Class_C, 0) AS Class_C,
    Total,
    (COALESCE(Class_A, 0) + COALESCE(Class_B, 0) + COALESCE(Class_C, 0)) AS Computed_Sum
FROM 
    BranchDistribution
WHERE 
    (COALESCE(Class_A, 0) + COALESCE(Class_B, 0) + COALESCE(Class_C, 0)) <> Total;

    SELECT 
    Province, District, Class_A, Class_B, Class_C, Total,
    (COALESCE(Class_A,0) + COALESCE(Class_B,0) + COALESCE(Class_C,0)) AS Computed_Sum
FROM BranchDistribution
WHERE (COALESCE(Class_A,0) + COALESCE(Class_B,0) + COALESCE(Class_C,0)) <> Total

--UNION ALL;

SELECT 
    '✅ No inconsistent data found' AS Province,
    '' AS District,
    NULL AS Class_A,
    NULL AS Class_B,
    NULL AS Class_C,
    NULL AS Total,
    NULL AS Computed_Sum
WHERE NOT EXISTS (
    SELECT 1
    FROM BranchDistribution
    WHERE (COALESCE(Class_A,0) + COALESCE(Class_B,0) + COALESCE(Class_C,0)) <> Total
);

SELECT 
    Province,
    District,
    COALESCE(Class_A, 0) AS Class_A,
    COALESCE(Class_B, 0) AS Class_B,
    COALESCE(Class_C, 0) AS Class_C,
    Total,
    (COALESCE(Class_A, 0) + COALESCE(Class_B, 0) + COALESCE(Class_C, 0)) AS Computed_Sum
FROM 
    BranchDistribution
WHERE 
    (COALESCE(Class_A, 0) + COALESCE(Class_B, 0) + COALESCE(Class_C, 0)) <> Total;

    SELECT COUNT(*)
    FROM BranchDistribution

   SELECT 
    diSTINCT (Province)
    FROM BranchDistribution


select Province, SUM(Total) AS Total_Branches
from BranchDistribution
where Total > 100;