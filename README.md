# AI Productivity Measurement System

A privacy-first system for measuring AI tool **adoption, value and impact** at a fictional
500-person company ("Northwind Health Devices", Jan–Nov 2026), built on Python, DuckDB and dbt Core.

> Status: **in progress** (3-week build, Dec 1–20, 2026).

## The problem

Companies are paying for Claude, Copilot, Glean and ChatGPT seats and leaders want to know:
*Are people using them? Is it worth the spend? Did training help?* Answering that well means
clear metric definitions, tested pipelines, honest handling of data-quality problems, and a
clear line between **modeled estimates** and **finance-validated** value, without turning
measurement into surveillance of individuals.

## Privacy by design

- **All data is synthetic.** No real people or companies.
- **There is no prompt or message content anywhere in the data, on purpose.** Usage is measured
  from counts (sessions, active-minute buckets, feature category), never from what people typed.
- **Aggregates only.** Any reporting cell with fewer than 5 people is suppressed or rolled up.
- The pulse survey is anonymous (no employee ID).

See [`docs/measurement_principles.md`](docs/measurement_principles.md).

## Architecture

_Diagram and screenshots coming in Week 2._

```
generator/ (Python) ──► data/raw/*.parquet ──► DuckDB
                                                │
                              dbt: staging → intermediate → marts
                                                │  (tests, metrics.yml, suppression rule)
                       ┌────────────────────────┼─────────────────────┐
                  dashboard/               mcp_server/             analysis/
                                         (read-only tools)    (ROI, DiD, survey)
                                                │
                                      agent/ monthly workflow
                   checks → anomalies → draft memo → HUMAN APPROVAL → publish
```

## How to run

Requires Python 3.11+ and `make` (on Windows, use Git Bash or WSL, or run the dbt commands directly).

```bash
python -m venv .venv
source .venv/bin/activate        # Windows PowerShell: .venv\Scripts\Activate.ps1
pip install -r requirements.txt

make debug    # dbt debug: checks the DuckDB connection
make data     # generate synthetic raw data        (Day 2–3)
make build    # build dbt models                   (Day 4+)
make test     # run dbt tests                      (Day 8+)
make report   # monthly reporting agent + approval (Day 13+)
```

The dbt profile lives in `dbt_project/profiles.yml`, so no `~/.dbt` setup is needed.
The DuckDB file is written to `data/ai_productivity.duckdb` (gitignored).

## Repo layout

```
docs/          measurement principles, metric definitions, assumptions log
generator/     synthetic data generator (seeded)
data/raw/      generated parquet (gitignored)
dbt_project/   staging → intermediate → marts, tests, metrics.yml
dashboard/     Evidence.dev or Streamlit
analysis/      ROI model, training difference-in-differences, survey themes
mcp_server/    read-only MCP tools over marts
agent/         monthly reporting workflow with human approval
reports/       approved leadership memos
```

## Value numbers

Every ROI or value figure in this repo is labeled **modeled estimate** unless it is explicitly
validated by Finance.
