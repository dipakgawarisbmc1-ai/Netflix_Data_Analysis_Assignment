-- This is SQL Queries file for the assignment

--Q-1) How has the mix of Movies vs TV Shows changed over time?

SELECT
    EXTRACT(
        YEAR FROM TO_DATE(date_added, 'Month DD, YYYY')
    ) AS year_added,
    type,
    COUNT(*) AS total_titles
FROM customer
WHERE date_added IS NOT NULL
  AND date_added <> 'Unknown'
GROUP BY year_added, type
ORDER BY year_added, type;


--Q-2) Which countries contribute the most content, and how does content diversity differ by country?

SELECT
    TRIM(country_name) AS country,
    COUNT(*) AS total_titles
FROM customer
CROSS JOIN LATERAL
     UNNEST(STRING_TO_ARRAY(country, ',')) AS country_name
WHERE country IS NOT NULL
  AND country <> 'Unknown'
  AND country <> ''
  AND TRIM(country_name) <> ''
GROUP BY TRIM(country_name)
ORDER BY total_titles DESC;

--Q-3) Is there a gap between content release year and the year it was added to the platform?

SELECT
    EXTRACT(
        YEAR FROM TO_DATE(date_added, 'Month DD, YYYY')
    ) AS added_year,
    release_year,
    EXTRACT(
        YEAR FROM TO_DATE(date_added, 'Month DD, YYYY')
    ) - release_year AS year_gap,
    COUNT(*) AS total_titles
FROM customer
WHERE date_added IS NOT NULL
  AND date_added <> 'Unknown'
  AND date_added ~ '^[A-Za-z]+ [0-9]{1,2}, [0-9]{4}$'
  AND release_year IS NOT NULL
GROUP BY
    EXTRACT(YEAR FROM TO_DATE(date_added, 'Month DD, YYYY')),
    release_year
ORDER BY year_gap DESC;



--Q-4) How does content rating distribution differ between Movies and TV Shows?

SELECT
    type,
    rating,
    COUNT(*) AS total_titles,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY type),
        2
    ) AS percentage_share
FROM customer
WHERE type IS NOT NULL
  AND rating IS NOT NULL
  AND rating <> 'Unknown'
  AND rating <> ''
GROUP BY type, rating
ORDER BY type, percentage_share DESC;



--Q-5) Which genres are growing fastest in recent years?


WITH genre_expanded AS (
    SELECT
        EXTRACT(
            YEAR FROM TO_DATE(date_added, 'Month DD, YYYY')
        ) AS added_year,
        TRIM(genre) AS genre
    FROM customer
    CROSS JOIN LATERAL
         UNNEST(STRING_TO_ARRAY(listed_in, ',')) AS genre
    WHERE date_added IS NOT NULL
      AND date_added <> 'Unknown'
      AND date_added ~ '^[A-Za-z]+ [0-9]{1,2}, [0-9]{4}$'
      AND listed_in IS NOT NULL
      AND listed_in <> ''
),
genre_yearly AS (
    SELECT
        genre,
        added_year,
        COUNT(*) AS titles_added
    FROM genre_expanded
    WHERE genre <> ''
    GROUP BY genre, added_year
),
genre_growth AS (
    SELECT
        genre,
        added_year,
        titles_added,
        LAG(titles_added) OVER (
            PARTITION BY genre
            ORDER BY added_year
        ) AS previous_year_titles
    FROM genre_yearly
)
SELECT
    genre,
    added_year,
    titles_added,
    previous_year_titles,
    (titles_added - previous_year_titles) AS year_on_year_growth
FROM genre_growth
WHERE previous_year_titles IS NOT NULL
ORDER BY year_on_year_growth DESC;





