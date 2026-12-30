USE NetflixDB;
GO

-- 1. Quick Check: Verify all ~8,807 rows loaded
SELECT COUNT(*) AS total_titles FROM cleaned_netflix;
GO

-- 2. View 1: Movies vs. TV Shows Breakdown
CREATE OR ALTER VIEW vw_Content_Type_Share AS
SELECT 
    type,
    COUNT(*) AS total_titles,
    CAST(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM cleaned_netflix) AS DECIMAL(5,2)) AS share_pct
FROM cleaned_netflix
GROUP BY type;
GO

-- 3. View 2: Top 10 Content-Producing Countries
CREATE OR ALTER VIEW vw_Top_Countries AS
SELECT TOP 10 
    country, 
    COUNT(*) AS total_titles
FROM cleaned_netflix
WHERE country <> 'Unknown' AND country NOT LIKE '%,%'
GROUP BY country
ORDER BY total_titles DESC;
GO

-- 4. View 3: Content Release Trend (2010–2021)
CREATE OR ALTER VIEW vw_Release_Trend AS
SELECT 
    release_year,
    type,
    COUNT(*) AS total_titles
FROM cleaned_netflix
WHERE release_year >= 2010
GROUP BY release_year, type;
GO

-- 5. View 4: Audience Ratings Distribution
CREATE OR ALTER VIEW vw_Ratings_Breakdown AS
SELECT 
    rating, 
    COUNT(*) AS total_titles
FROM cleaned_netflix
WHERE rating NOT IN ('Unknown', 'Not Rated')
GROUP BY rating;
GO

-- Preview your results right in SSMS:
SELECT * FROM vw_Content_Type_Share;
SELECT * FROM vw_Top_Countries;
