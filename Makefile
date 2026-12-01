# Day 1 stub. Each target is filled in on the day noted.
# Run from the repo root inside the virtualenv.

DBT = cd dbt_project && dbt
DBT_FLAGS = --profiles-dir .

.PHONY: setup data build test report debug clean

setup:            ## Install Python dependencies
	pip install -r requirements.txt

debug:            ## Check the dbt + DuckDB connection
	$(DBT) debug $(DBT_FLAGS)

data:             ## Generate synthetic raw parquet (Day 2-3)
	@echo "TODO (Day 2-3): python generator/generate.py --seed 42"

build:            ## Build dbt models (Day 4+)
	$(DBT) build $(DBT_FLAGS)

test:             ## Run dbt tests (Day 8+)
	$(DBT) test $(DBT_FLAGS)

report:           ## Run the monthly reporting agent (Day 13+)
	@echo "TODO (Day 13): python agent/monthly_report.py"

clean:
	rm -rf dbt_project/target dbt_project/logs data/*.duckdb
