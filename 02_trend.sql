USE bd_diabetes;

DROP TABLE IF EXISTS trend;

CREATE TABLE trend AS
SELECT
    `Time period` AS period,
    MAX(CASE WHEN AreaName = 'Barking and Dagenham' THEN CAST(NULLIF(`Count`, '') AS UNSIGNED) END) AS bd_patients,
    MAX(CASE WHEN AreaName = 'Barking and Dagenham' THEN CAST(NULLIF(`Value`, '') AS DECIMAL(6,2)) END) AS bd_pct,
    MAX(CASE WHEN AreaName = 'England' THEN CAST(NULLIF(`Value`, '') AS DECIMAL(6,2)) END) AS england_pct
FROM trends_raw
WHERE `Parent Code` = 'E92000001'
GROUP BY `Time period`
ORDER BY `Time period`;

SELECT * FROM trend;





