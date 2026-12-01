# Glossary (plain-language)

A living list of terms used in this project, explained for someone with no data engineering background.
New terms are added as they come up. Each entry has a one-line **interview-ready** way to say it.

## Big ideas

**Data pipeline.** A series of automated steps that takes messy raw data in one end and delivers clean, trustworthy numbers out the other. Think of a factory line.
*Say it:* "I built a pipeline that turns raw usage logs, invoices and survey data into metrics leaders can trust."

**Reproducible.** Someone else can follow your steps and get the same result. Like a recipe that works in any kitchen.

**Fresh clone.** Downloading a project onto a brand-new computer. "Works from a fresh clone" means a stranger can download it, run a few commands, and it works, rather than only working on the author's laptop.

**Synthetic data.** Fake data made up by a program. We use it so no real person's privacy is at risk.

**Seed.** A starting number that makes a random generator repeat the same "random" results every time. It is why our fake data is identical on every run.

## Tools

**Git / repository (repo).** Git is a tool that saves versions of a project folder. A repo is that folder plus its full history.

**GitHub.** A website that stores repos online so others can see them.

**Commit.** A saved snapshot of the project with a label, like "Day 1: scaffold repo". **Push** uploads commits to GitHub.

**Python.** The programming language we use for the data generator, checks and automation.

**Virtual environment (`.venv`).** A private box of Python tools for one project, so versions do not clash with other projects.

**`requirements.txt`.** A shopping list of the tools the project needs, with exact versions.

**Makefile / `make`.** A file of shortcuts, so `make build` runs a long command for you. Like speed dial.

**DuckDB.** A database stored in a single file on your computer. A database is like a powerful spreadsheet you ask questions of using SQL. No server, no cost.

**SQL.** The language used to ask a database questions, such as "how many people used Claude in March?"

**Parquet.** A compact file format for tables of data. Like a zipped spreadsheet that is fast to read.

**dbt (data build tool).** Lets you write each cleaning/calculation step as a SQL file, runs them in the right order, and lets you attach tests. The foreman plus quality inspector of the factory.
*Say it:* "dbt gives me version-controlled, tested transformations instead of ad-hoc scripts."

**`dbt debug`.** A health check: can dbt find its settings and connect to the database?

**Profile (`profiles.yml`).** The settings file that tells dbt where the database is.

**`.gitignore`.** A list of files git should not save, such as large generated files we can recreate.

## The three layers of the pipeline

**Staging.** Step 1, cleaning: fix formats, remove duplicates, rename columns. Washing the vegetables.

**Intermediate.** Step 2, combining and preparing. Chopping and mixing.

**Marts.** Step 3, final report-ready tables that the dashboard and tools read. The plated dish. Only marts are exposed to reports and the MCP server.

**Model (in dbt).** One SQL file that produces one table or view.

**View vs. table.** A view is a saved question that is recalculated each time it is used. A table is a saved answer. Staging uses views, marts use tables.

## Quality and privacy

**Test (in dbt).** An automatic check, such as "this column is never empty" or "invoice totals match seat counts."

**Data quality.** Whether the data is complete, correct and consistent. We deliberately plant problems in the fake data to prove we can catch them.

**Metric definition.** A precise written rule for a number, such as "an active user has 4 or more active days in a month." Without one, two people calculate different answers.

**Small-group suppression.** Hiding any result based on fewer than 5 people, so nobody can be singled out.

**Aggregate.** A summary across many people (a total or average) rather than one person's data.

**Modeled estimate vs. validated.** Modeled = calculated from assumptions. Validated = confirmed by Finance. We label every value number as one or the other.

## Coming later

**MCP server, agent, difference-in-differences, ROI model.** Explained when we reach them (Weeks 2 and 3).
