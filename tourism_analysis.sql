
WITH monthly_data AS (
    SELECT
        a.month,
        a.year,
        a.country,
        a.country_code,
        a.visitors,
        f.local_per_usd,

        LAG(a.visitors, 12) OVER (
            PARTITION BY a.country_code
            ORDER BY a.month
        ) AS visitors_last_year,

        LAG(f.local_per_usd, 12) OVER (
            PARTITION BY a.country_code
            ORDER BY a.month
        ) AS fx_last_year

    FROM arrivals AS a
    JOIN fx_monthly AS f
        ON a.month = f.month
        AND a.country_code = f.country_code
)

SELECT
    month,
    country,
    visitors,
    local_per_usd,

    ROUND(
        (visitors - visitors_last_year)
        / NULLIF(visitors_last_year, 0) * 100, 2
    ) AS visitors_yoy_pct,

    ROUND(
        (local_per_usd - fx_last_year)
        / NULLIF(fx_last_year, 0) * 100, 2
    ) AS fx_yoy_pct



FROM monthly_data
WHERE year = 2019
   OR year BETWEEN 2024 AND 2025
ORDER BY country, month;

  
