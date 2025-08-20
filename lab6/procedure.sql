CREATE OR ALTER PROCEDURE usp_RefreshBranchReports
AS
BEGIN
    SET NOCOUNT ON;

    -- 0. Create tables if not exist
    IF OBJECT_ID('dbo.TotalBranchesByProvince', 'U') IS NULL
    BEGIN
        CREATE TABLE dbo.TotalBranchesByProvince (
            Province NVARCHAR(100) PRIMARY KEY,
            Total_Branches INT
        );
    END

    IF OBJECT_ID('dbo.AvgPopulationPerBranchByProvince', 'U') IS NULL
    BEGIN
        CREATE TABLE dbo.AvgPopulationPerBranchByProvince (
            Province NVARCHAR(100) PRIMARY KEY,
            Avg_Population_Per_Branch DECIMAL(10,2)
        );
    END

    IF OBJECT_ID('dbo.InconsistentBranchCounts', 'U') IS NULL
    BEGIN
        CREATE TABLE dbo.InconsistentBranchCounts (
            Province NVARCHAR(100),
            District NVARCHAR(100),
            Class_A INT,
            Class_B INT,
            Class_C INT,
            Total INT,
            Computed_Sum INT
        );
    END

    IF OBJECT_ID('dbo.ProvincesWithMoreThan100Branches', 'U') IS NULL
    BEGIN
        CREATE TABLE dbo.ProvincesWithMoreThan100Branches (
            Province NVARCHAR(100) PRIMARY KEY,
            Total_Branches INT
        );
    END

    IF OBJECT_ID('dbo.ProvinceDistrictTypeList', 'U') IS NULL
    BEGIN
        CREATE TABLE dbo.ProvinceDistrictTypeList (
            Name NVARCHAR(100),
            Type NVARCHAR(20)
        );
    END

    IF OBJECT_ID('dbo.HighBranchCountDistricts', 'U') IS NULL
    BEGIN
        CREATE TABLE dbo.HighBranchCountDistricts (
            Province NVARCHAR(100),
            District NVARCHAR(100),
            Class_A INT,
            Class_B INT,
            Class_C INT,
            Total INT,
            Reason NVARCHAR(50)
        );
    END

    IF OBJECT_ID('dbo.DistrictWithHighestPopulation', 'U') IS NULL
    BEGIN
        CREATE TABLE dbo.DistrictWithHighestPopulation (
            Province NVARCHAR(100),
            District NVARCHAR(100),
            Population INT
        );
    END

    IF OBJECT_ID('dbo.Top3DistrictsByBranches', 'U') IS NULL
    BEGIN
        CREATE TABLE dbo.Top3DistrictsByBranches (
            Province NVARCHAR(100),
            District NVARCHAR(100),
            Total_Branches INT
        );
    END

    IF OBJECT_ID('dbo.DistrictStatsByProvince', 'U') IS NULL
    BEGIN
        CREATE TABLE dbo.DistrictStatsByProvince (
            Province NVARCHAR(100),
            Number_of_Districts INT,
            Avg_Population DECIMAL(10,2)
        );
    END

    IF OBJECT_ID('dbo.ProvincesWithHighAvgBranches', 'U') IS NULL
    BEGIN
        CREATE TABLE dbo.ProvincesWithHighAvgBranches (
            Province NVARCHAR(100),
            Number_of_Districts INT,
            Total_Branches INT,
            Avg_Branches_Per_District DECIMAL(10,2)
        );
    END

    -- 1. Truncate all summary tables to refresh data
    TRUNCATE TABLE dbo.TotalBranchesByProvince;
    TRUNCATE TABLE dbo.AvgPopulationPerBranchByProvince;
    TRUNCATE TABLE dbo.InconsistentBranchCounts;
    TRUNCATE TABLE dbo.ProvincesWithMoreThan100Branches;
    TRUNCATE TABLE dbo.ProvinceDistrictTypeList;
    TRUNCATE TABLE dbo.HighBranchCountDistricts;
    TRUNCATE TABLE dbo.DistrictWithHighestPopulation;
    TRUNCATE TABLE dbo.Top3DistrictsByBranches;
    TRUNCATE TABLE dbo.DistrictStatsByProvince;
    TRUNCATE TABLE dbo.ProvincesWithHighAvgBranches;

    -- 2. Insert query results into each table

    -- Query 1: Total Branches by Province
    INSERT INTO dbo.TotalBranchesByProvince (Province, Total_Branches)
    SELECT Province, SUM(Total)
    FROM BranchDistribution
    GROUP BY Province;

    -- Query 2: Average Population per Branch by Province
    INSERT INTO dbo.AvgPopulationPerBranchByProvince (Province, Avg_Population_Per_Branch)
    SELECT Province, ROUND(AVG(Pop_Per_Branch), 2)
    FROM BranchDistribution
    GROUP BY Province;

    -- Query 3: Inconsistent Branch Counts
    INSERT INTO dbo.InconsistentBranchCounts (Province, District, Class_A, Class_B, Class_C, Total, Computed_Sum)
    SELECT Province,
           District,
           COALESCE(Class_A, 0),
           COALESCE(Class_B, 0),
           COALESCE(Class_C, 0),
           Total,
           COALESCE(Class_A, 0) + COALESCE(Class_B, 0) + COALESCE(Class_C, 0)
    FROM BranchDistribution
    WHERE (COALESCE(Class_A, 0) + COALESCE(Class_B, 0) + COALESCE(Class_C, 0)) <> Total;

    -- Query 4: Provinces with More Than 100 Branches
    INSERT INTO dbo.ProvincesWithMoreThan100Branches (Province, Total_Branches)
    SELECT Province, SUM(Total)
    FROM BranchDistribution
    GROUP BY Province
    HAVING SUM(Total) > 100;

    -- Query 5: Provinces and Districts with Type Labels
    INSERT INTO dbo.ProvinceDistrictTypeList (Name, Type)
    SELECT DISTINCT Province, 'Province' FROM BranchDistribution
    UNION
    SELECT District, 'District' FROM BranchDistribution;

    -- Query 6: Districts with High Branch Counts in Class_A > 10 or Class_B > 15
    INSERT INTO dbo.HighBranchCountDistricts (Province, District, Class_A, Class_B, Class_C, Total, Reason)
    SELECT Province, District, Class_A, Class_B, Class_C, Total, 'Class_A > 10'
    FROM BranchDistribution
    WHERE COALESCE(Class_A, 0) > 10
    UNION
    SELECT Province, District, Class_A, Class_B, Class_C, Total, 'Class_B > 15'
    FROM BranchDistribution
    WHERE COALESCE(Class_B, 0) > 15;

    -- Query 7: District with Highest Population in Each Province
    INSERT INTO dbo.DistrictWithHighestPopulation (Province, District, Population)
    SELECT bd.Province, bd.District, bd.Population
    FROM BranchDistribution bd
    INNER JOIN (
        SELECT Province, MAX(Population) AS MaxPopulation
        FROM BranchDistribution
        GROUP BY Province
    ) mp ON bd.Province = mp.Province AND bd.Population = mp.MaxPopulation;

    -- Query 8: Top 3 Districts by Total Branches
    INSERT INTO dbo.Top3DistrictsByBranches (Province, District, Total_Branches)
    SELECT TOP 3 Province, District, Total
    FROM BranchDistribution
    ORDER BY Total DESC;

    -- Query 9: Number of Districts and Average Population per Province
    INSERT INTO dbo.DistrictStatsByProvince (Province, Number_of_Districts, Avg_Population)
    SELECT Province,
           COUNT(District),
           ROUND(AVG(Population), 2)
    FROM BranchDistribution
    GROUP BY Province;

    -- Query 10: Provinces with Average Branches per District > 20
    INSERT INTO dbo.ProvincesWithHighAvgBranches (Province, Number_of_Districts, Total_Branches, Avg_Branches_Per_District)
    SELECT Province,
           COUNT(District),
           SUM(Total),
           CAST(SUM(Total) * 1.0 / COUNT(District) AS DECIMAL(10,2))
    FROM BranchDistribution
    GROUP BY Province
    HAVING CAST(SUM(Total) * 1.0 / COUNT(District) AS DECIMAL(10,2)) > 20;

END;
GO
