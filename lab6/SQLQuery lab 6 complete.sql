--1
SELECT 
    Province,
    SUM(Total) AS Total_Branches
FROM 
    BranchDistribution
GROUP BY 
    Province
ORDER BY 
    Total_Branches DESC;
--2
SELECT 
    Province,
    ROUND(AVG(Pop_Per_Branch), 2) AS Avg_Population_Per_Branch
FROM 
    BranchDistribution
GROUP BY 
    Province
ORDER BY 
    Avg_Population_Per_Branch DESC;
--3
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
--3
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

--4
select Province, SUM(Total) AS Total_Branches
from BranchDistribution
where Total > 100;


select * from BranchDistribution;
--3
select Province, sum(Total) AS Total_Branches
from BranchDistribution
where Total > 100
group by province;
--4
SELECT 
    Province,
    sum(Total) AS Total_Branches
FROM 
    BranchDistribution
GROUP BY 
    Province
ORDER BY 
    Total_Branches DESC;
--5
-- Provinces
SELECT DISTINCT
    Province AS Name,
    'Province' AS Type
FROM BranchDistribution

UNION

-- Districts
SELECT
    District AS Name,
    'District' AS Type
FROM BranchDistribution
ORDER BY Name;

--6
-- Districts where Class_A > 10
SELECT 
    Province,
    District,
    Class_A,
    Class_B,
    Class_C,
    Total,
    'Class_A > 10' AS Reason
FROM 
    BranchDistribution
WHERE 
    COALESCE(Class_A, 0) > 10

UNION

-- Districts where Class_B > 15
SELECT 
    Province,
    District,
    Class_A,
    Class_B,
    Class_C,
    Total,
    'Class_B > 15' AS Reason
FROM 
    BranchDistribution
WHERE 
    COALESCE(Class_B, 0) > 15;
--6 alternative
SELECT 
    Province,
    District,
    Class_A,
    Class_B,
    --Class_C,
    Total
FROM 
    BranchDistribution
WHERE 
    COALESCE(Class_A, 0) > 10
    OR COALESCE(Class_B, 0) > 15;

-- 7. District with Highest Population in Each Province: Write a query to find the district(s) with the highest population in every province.
select Province,max(Pop_Per_Branch) as Highest_Population
from BranchDistribution 
group by province;

SELECT 
    bd.Province,
    bd.District,
    bd.Population
FROM 
    BranchDistribution bd
WHERE 
    bd.Population = (
        SELECT MAX(bd2.Population)
        FROM BranchDistribution bd2
        WHERE bd2.Province = bd.Province
    )
ORDER BY 
    bd.Province;

--8
SELECT
    TOP 3
    District,Total
FROM BranchDistribution
ORDER BY Total DESC;

/*SELECT 
    Province,
    District,
    Total AS Total_Branches
FROM 
    BranchDistribution
ORDER BY 
    Total DESC
LIMIT 3;*/
--9
SELECT 
    Province,
    COUNT(District) AS Number_of_Districts,
    ROUND(AVG(Population), 2) AS Avg_Population
FROM 
    BranchDistribution
GROUP BY 
    Province
ORDER BY 
    Province;

--10
SELECT 
    Province,
    COUNT(District) AS Number_of_Districts,
    SUM(Total) AS Total_Branches,
    CAST(SUM(Total) * 1.0 / COUNT(District) AS DECIMAL(10,2)) AS Avg_Branches_Per_District
FROM 
    BranchDistribution
GROUP BY 
    Province
HAVING 
    SUM(Total) * 1.0 / COUNT(District) > 20
ORDER BY 
    Avg_Branches_Per_District DESC;
