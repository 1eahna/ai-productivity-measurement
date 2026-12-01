# Daily summaries ("In your own words")

One entry per day: what was done, why, and how to talk about it. Written for someone with no data engineering background. See [glossary.md](glossary.md) for terms.

---

## Day 1: Tue Dec 1, 2026: Set up the foundation

### The big picture
Companies pay for AI tools and leaders ask, "Is anyone using them? Is it worth it?" Answering with trustworthy numbers needs a **data pipeline**, a factory line that takes raw, messy data in and delivers clean, checked numbers out. Today I built the empty building: rooms, power and front door. No products yet.

### What I did
1. Created a project folder (repo) with a room for each stage of the pipeline.
2. Installed DuckDB (the database) and dbt (the tool that cleans and calculates), and pinned exact versions so it keeps working.
3. Pointed dbt at a database file and ran `dbt debug`, a health check. Result: **All checks passed.**
4. Saved a snapshot (commit) and pushed it to GitHub.
5. Wrote the README with the privacy rule: **we never store what people type into AI tools, only counts like number of sessions.**

### Why these choices (and the alternatives)
- **DuckDB, not a cloud warehouse (Snowflake etc.).** It is one file, free, and nothing to set up, so anyone can run the project. The skills transfer to bigger systems.
- **dbt, not just scripts.** It gives tests, order of operations and documentation built in, which is what "governed, tested pipelines" means.
- **Settings file kept inside the repo.** So a stranger can download and run it with no extra setup. Safe here because DuckDB has no password.
- **Pinned versions.** dbt changes often. Pinning means it builds the same way next month.
- **Raw data not committed to git.** It can be regenerated from a seed, and committing generated data causes drift.
- **Makefile.** One simple entry point (`data`, `build`, `test`, `report`).
- **Privacy rule written first.** It is a design constraint, not an afterthought.

### What I ran myself
`dbt debug` on my Windows laptop, and `git push` to publish the repo. I hit a real portability issue: Windows has no `make` built in.

### 30-second interview version
"I set up the foundation for a data pipeline: a database, a transformation tool called dbt, and a folder structure that mirrors the stages data moves through. I made it so anyone can download it and run it with a few commands. And I decided up front that the project never touches what people type into AI tools, only usage counts, because measuring productivity should not become surveillance."

### Likely question
**"Why dbt instead of pandas?"** Pandas can do the work, but dbt gives lineage, tests and documentation as part of the workflow. For numbers leaders rely on, governance matters more than flexibility.

### Do not overclaim yet
Today was setup. There is no data, model or dashboard yet.
