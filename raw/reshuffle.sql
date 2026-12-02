-- Simulate a reload: the same rows arrive in a different physical order.
-- Nothing in the data changes; only the order PostgreSQL stores them in.
CREATE TEMP TABLE reshuffle AS SELECT * FROM raw.weather_daily;
TRUNCATE raw.weather_daily;
INSERT INTO raw.weather_daily SELECT * FROM reshuffle ORDER BY source_line DESC;
