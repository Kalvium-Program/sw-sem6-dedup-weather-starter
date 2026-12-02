CREATE SCHEMA raw;

-- Every weather record we received, in the order it arrived.
CREATE TABLE raw.weather_daily (
    obs_date    text,
    revision    integer,      -- 1 = first report, 2 = correction, ...
    prcp        text,         -- mm
    received_at text,         -- when our loader got it (UTC)
    source_line integer       -- line in the landed file
);

INSERT INTO raw.weather_daily VALUES
 ('2026-03-01', 1, '4.0', '2026-03-02T06:00:00Z', 2),
 ('2026-03-02', 1, '0.3', '2026-03-03T06:00:00Z', 3),
 ('2026-03-03', 1, '1.2', '2026-03-04T06:00:00Z', 4),
 ('2026-03-02', 2, '6.4', '2026-03-04T06:00:00Z', 5),
 ('2026-03-04', 1, '0.0', '2026-03-05T06:00:00Z', 6);
