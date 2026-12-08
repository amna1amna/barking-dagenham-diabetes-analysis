
DROP TABLE IF EXISTS diabetes_2425;
USE bd_diabetes;

CREATE TABLE diabetes_2425 AS
SELECT `AreaName` AS area,
       `Area Code` AS area_code,
       CAST(NULLIF(`Value`, '') AS DECIMAL(10,4)) AS prevalence_pct,
       CAST(NULLIF(`Count`, '') AS DECIMAL(12,0)) AS patients
FROM raw
WHERE `Indicator Name` = 'Diabetes: QOF prevalence';

-- Rank London boroughs by diabetes rate (2024/25)
SELECT
    RANK() OVER (ORDER BY prevalence_pct DESC) AS london_rank,
    area,
    ROUND(prevalence_pct, 1) AS prevalence_pct,
    patients
FROM diabetes_2425
WHERE area_code LIKE 'E09%';


SELECT area, area_code, prevalence_pct, patients
FROM diabetes_2425
WHERE area_code LIKE 'E09%'
ORDER BY prevalence_pct DESC;

--- compare with England
-- How far each London borough is above or below England
SELECT
    area,
    ROUND(prevalence_pct, 1) AS prevalence_pct,
    ROUND(prevalence_pct - (SELECT prevalence_pct
                            FROM diabetes_2425
                            WHERE area = 'England'), 1) AS pts_above_england
FROM diabetes_2425
WHERE area_code LIKE 'E09%'
ORDER BY prevalence_pct DESC;