# Diabetes in Barking & Dagenham

I work in NHS community services in North East London, and I kept hearing that diabetes was rising fast in Barking & Dagenham. I wanted to see what the data actually said, so I built this project using public NHS data and four tools: SQL, Excel, Power BI and Python.

![Barking & Dagenham vs England](images/bd_trend_chart.png)

## What I wanted to find out

1. How does Barking & Dagenham compare with the rest of London and England?
2. How fast has diabetes grown there, and is it pulling away from the national average?
3. Is the high rate all bad news, or is something else going on?
4. If the trend carries on, where could it be by 2030?

## The data

All the data comes from **OHID Fingertips** (based on NHS England GP records, known as QOF). I used two downloads:

- **Overview.csv**: 8 diabetes indicators for all 153 local authorities in England, for the latest year
- **Trends.csv**: Barking & Dagenham and England over 17 years (2009/10 to 2025/26)

## What I found

**1. Barking & Dagenham has the highest recorded diabetes rate in London.**
10.7% of adults are on a GP diabetes register, compared with 7.9% across England.

**2. It's rising about twice as fast as England.**
Between 2012/13 and 2025/26 the rate went from 6.8% to 10.9% (England went from 6.0% to 8.1%). The number of patients more than doubled, from 10,932 to 23,089, and the gap with England widened from 0.8 to 2.8 percentage points.

**3. Part of the high rate is good news.**
Areas that are better at diagnosing diabetes also record more of it (correlation 0.78). Barking & Dagenham's GPs find around 86% of cases, so its figure is close to reality. Some wealthy central London boroughs look much healthier on paper, but an estimated 40 to 45% of their cases haven't been diagnosed.

![Undiagnosed diabetes](images/undiagnosed_diabetes.png)

**4. A 2013 prediction was passed 12 years early.**
In 2013, experts predicted around 14,000 people with diabetes in the borough by 2030. That number was passed in 2017/18. If the trend continues, it could reach about 26,000 by 2029/30.

![Forecast](images/bd_forecast.png)

**5. The next wave is already visible.**
15.6% of adults are recorded as pre-diabetic, the highest in London. Pre-diabetes was the indicator most closely linked to diabetes across all areas (correlation 0.80), so prevention matters here more than anywhere.

## What I'd recommend

- In Barking & Dagenham, focus on **prevention**, especially for the large pre-diabetic group.
- In areas with low recorded rates but lots of undiagnosed cases, focus on **screening** to find people who don't know they have diabetes.

## How I did it

| Part | Tool | What I did |
|---|---|---|
| 1 | **MySQL** | Imported the data, cleaned it, ranked London boroughs, compared them with England, and used `LAG()` to work out year-on-year growth |
| 2 | **Excel** | Built a trend chart with key findings for a non-technical reader |
| 3 | **Power BI** | Built an interactive dashboard comparing all 33 London boroughs across 8 indicators |
| 4 | **Python** (pandas, seaborn, plotly) | Explored and reshaped the data, looked at correlations and measured undiagnosed diabetes |
| 5 | **Python** (numpy) | Fitted a linear trend and forecast patient numbers to 2029/30 |

![Power BI dashboard](images/bd_dashboard.png)

## Things that went wrong (and what I learned)

- **My first import into MySQL silently dropped 476 of 1,540 rows.** The import wizard guessed some columns were numbers, and rows with blank cells were skipped without a warning. I only noticed because I checked the row count. I fixed it by importing every column as text and converting the numbers in SQL afterwards.
- **My first attempt at measuring hidden diabetes gave impossible answers.** Subtracting recorded diabetes from estimated diabetes came out negative for 92 areas. The two measures were from different years and covered different types of diabetes, so they couldn't be compared directly. I switched to using the diagnosis rate instead.
- **Mixing totals with breakdowns gives wrong numbers.** One indicator had separate rows for men, women and everyone. Leaving all three in would have averaged them quietly, so I kept only the "everyone" figures.

## Caveats

- The figures are based on GP-registered patients, so they depend on how accurately practices code diabetes.
- Indicators come from different years (the diagnosis rate is from 2018), so some comparisons are approximate.
- The forecast is a simple straight line. Prevention programmes, new weight-loss treatments or changes in diagnosis could push the real figure up or down.

## Files

- **Data:** Overview.csv, Trends.csv, chart_data.csv
- **SQL:** 01_london_ranking.sql, 02_trend.sql, bd-diabetes-project.sql
- **Excel:** bd_trend_chart.xlsx
- **Power BI:** bd_dashboard.pbix
- **Python:** 03_python_analysis.ipynb, 04_forecast.ipynb
- **Charts:** the .png files

## About me

I'm Amna Iqbal, an Integrated Care Liaison Officer at NELFT with seven years in the NHS and a Level 4 Data Analyst apprenticeship. Before moving into data, I spent years producing QOF reports in general practice, so I know how this kind of data gets recorded, and where it can go wrong.
