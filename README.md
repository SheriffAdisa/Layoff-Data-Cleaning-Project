<<<<<<< HEAD
# Global Layoffs: SQL Data Cleaning & Exploratory Analysis

Cleaning and analysing a real-world dataset of company layoffs using **MySQL**. The project has two parts: turning messy raw data into an analysis-ready table, then exploring it to understand which companies, industries, countries and time periods were most affected.

> This project was built by following the data cleaning and EDA sections of Alex the Analyst's SQL course, then extended with my own independent query practice on the same dataset.

---

## Dataset

- **Source:** Global company layoffs dataset (provided in Alex the Analyst's SQL course)
- **Date range:** [FILL IN – run `SELECT MIN(`date`), MAX(`date`) FROM layoffs_staging2;`]
- **Size:** [FILL IN – rows before cleaning] → [FILL IN – rows after cleaning]
- **Columns:** `company`, `location`, `industry`, `total_laid_off`, `percentage_laid_off`, `date`, `stage`, `country`, `funds_raised_millions`

## Tools

MySQL · MySQL Workbench · Git/GitHub

## Project structure

| File | What it does |
|---|---|
| [FILL IN – cleaning file name] | Data cleaning: duplicates, standardisation, NULLs, column clean-up |
| [FILL IN – EDA file name] | Exploratory data analysis |
| [FILL IN – practice folder] | Independent SQL practice on the cleaned data |

---

## 1. Data cleaning

All cleaning was done on **staging tables**, so the raw data stayed untouched.

**Removing duplicates**
- The table has no primary key, so I used `ROW_NUMBER()` with `PARTITION BY` across all nine columns inside a CTE to flag rows that were exact duplicates.
- Because MySQL can't delete from a CTE directly, I created a second staging table with a `row_num` column, deleted rows where `row_num > 1`, then dropped the helper column.

**Standardising data**
- Trimmed leading/trailing whitespace from company names with `TRIM()`.
- Merged inconsistent industry labels (e.g. "Crypto Currency" → "Crypto").
- Removed trailing full stops from country names (e.g. "United States." → "United States").
- Converted `date` from text to a proper `DATE` type using `STR_TO_DATE()` and `ALTER TABLE`.

**Handling NULL and blank values**
- Converted blank industry values to `NULL`, then used a **self-join** to fill missing industries from other rows for the same company.
- Left other NULLs as they were where the data didn't support a reliable value. Missing information shouldn't be made up.

**Removing unusable rows**
- Deleted rows where **both** `total_laid_off` and `percentage_laid_off` were NULL. These records contain no layoff information, so they can't contribute to the analysis. This was a deliberate decision, not an assumption that every NULL is invalid.

## 2. Exploratory data analysis

Questions explored:
- What was the largest single layoff, and which companies laid off 100% of staff?
- Which **companies**, **industries**, **countries** and **company stages** had the most layoffs?
- How did layoffs change **year by year** and **month by month**?
- What does the **cumulative (rolling) total** of layoffs look like over time?
- Which **top 5 companies** had the most layoffs **each year**?

SQL techniques used: aggregate functions (`SUM`, `MAX`, `MIN`), `GROUP BY`, CTEs, window functions (`SUM() OVER` for rolling totals, `DENSE_RANK()` with `PARTITION BY` for rankings within each year).

## Key findings

[FILL IN – 3–5 bullet points from your own query results, for example:]
- [Company with the most total layoffs, and how many]
- [Industry with the most layoffs]
- [Country with the most layoffs]
- [Year with the most layoffs]
- Industries with the most layoff **events** aren't always the ones with the most **people** laid off. In 2022, Finance had the most events (134), but [FILL IN] had the most people laid off.

## Limitations & assumptions

- Rows with identical values across all nine columns were treated as duplicates.
- Many rows are missing `total_laid_off` or `percentage_laid_off`, so totals are a lower bound on actual layoffs.
- `percentage_laid_off = 1` means 100% of staff were laid off. It doesn't necessarily confirm the company shut down.
- The dataset only includes layoffs that were publicly reported.

## What I learned

- Why you always work on a staging copy rather than the raw data.
- How `ROW_NUMBER()` and `PARTITION BY` can find duplicates when there's no primary key.
- The difference between filtering rows (`WHERE`) and filtering groups (`HAVING`), and when to use `COUNT(*)` vs `COUNT(DISTINCT ...)`.
- How window functions like `DENSE_RANK()` and rolling `SUM() OVER` answer questions that a plain `GROUP BY` can't.
=======
# Layoff-Data-Cleaning-Project
Features me cleaning a messy data set in SQL in stages.
>>>>>>> parent of 2555233 (Add README)
