-- Staging: one row per date. When a date has several revisions, keep one.
with ranked as (
    select obs_date::date as obs_date,
           revision,
           prcp::numeric(5,1) as prcp_mm,
           source_line,
           row_number() over (partition by obs_date) as rn
    from {{ source('raw', 'weather_daily') }}
)

select obs_date, revision, prcp_mm, source_line
from ranked
where rn = 1
