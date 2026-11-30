-- 1. Overall session funnel
SELECT
    COUNT(DISTINCT CASE WHEN event_type = 'view'     THEN user_session END) AS viewed_sessions,
    COUNT(DISTINCT CASE WHEN event_type = 'cart'     THEN user_session END) AS carted_sessions,
    COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_session END) AS purchased_sessions
FROM read_csv_auto('data/2019-Oct.csv');

-- 2. Funnel by price band
SELECT
    CASE
        WHEN price < 5          THEN '01. Under $5'
        WHEN price < 15         THEN '02. $5 - $15'
        WHEN price < 30         THEN '03. $15 - $30'
        WHEN price < 60         THEN '04. $30 - $60'
        ELSE                         '05. $60+'
    END AS price_band,
    COUNT(DISTINCT CASE WHEN event_type = 'view'     THEN user_session END) AS viewed_sessions,
    COUNT(DISTINCT CASE WHEN event_type = 'cart'     THEN user_session END) AS carted_sessions,
    COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_session END) AS purchased_sessions
FROM read_csv_auto('data/2019-Oct.csv')
WHERE price > 0
GROUP BY 1
ORDER BY 1;

-- 3. Funnel by hour of day
SELECT
    EXTRACT(HOUR FROM event_time) AS hour_of_day,
    COUNT(DISTINCT CASE WHEN event_type = 'view'     THEN user_session END) AS viewed_sessions,
    COUNT(DISTINCT CASE WHEN event_type = 'cart'     THEN user_session END) AS carted_sessions,
    COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_session END) AS purchased_sessions
FROM read_csv_auto('data/2019-Oct.csv')
GROUP BY 1
ORDER BY 1;
