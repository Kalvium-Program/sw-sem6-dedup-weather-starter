# dbt practice: weather revisions (mentor demo)

Needs Docker Desktop (with Compose), Python 3.12 (the course pins 3.12; see `.python-version`) and Git. Everything runs on your laptop.

```bash
docker compose up -d --wait          # PostgreSQL 16 with the raw table already loaded
python3.12 -m venv .venv          # Windows: py -3.12 -m venv .venv
source .venv/bin/activate            # Windows: .venv\Scripts\activate
pip install -r requirements.txt
export DBT_PROFILES_DIR=.            # Windows PowerShell: $env:DBT_PROFILES_DIR="."
dbt debug                            # should end with "All checks passed!"
dbt build                            # builds stg_weather and runs its tests
docker compose exec db psql -U de -d bikes -f /raw/check.sql
```

Simulate a reload (the same rows, stored in a different order), then rebuild and check again:

```bash
docker compose exec db psql -U de -d bikes -f /raw/reshuffle.sql
dbt build
docker compose exec db psql -U de -d bikes -f /raw/check.sql
```

Start again from fresh data: `docker compose down -v`, then `docker compose up -d --wait`.
