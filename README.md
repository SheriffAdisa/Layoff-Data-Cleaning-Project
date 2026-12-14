<<<<<<< HEAD
# Global Layoffs: SQL Data Cleaning & Exploratory Analysis

Cleaning and analysing a real-world dataset of company layoffs using **MySQL**. The project has two parts: turning messy raw data into an analysis-ready table, then exploring it to understand which companies, industries, countries and time periods were most affected.

> This project was built by following the data cleaning and EDA sections of Alex the Analyst's SQL course, then extended with my own independent query practice on the same dataset.

---

## Dataset

- **Source:** Global company layoffs dataset (provided in Alex the Analyst's SQL course)
- **Date range:** 11 March 2020 – 6 March 2023
- **Size:** 2,361 rows raw → 2,356 after removing 5 exact duplicates → **1,995 rows** after removing 361 rows with no layoff data
- **Columns:** `company`, `location`, `industry`, `total_laid_off`, `percentage_laid_off`, `date`, `stage`, `country`, `funds_raised_millions`

## Tools

MySQL · MySQL Workbench · Git/GitHub

## Project structure

| File | What it does |
|---|---|
| `Data Cleaning Project.sql` | Staging table + removing duplicates |
| `Standardising the data.sql` | Trimming, fixing labels, converting dates |
| `Cleaning Null and Blank Values.sql` | Converting blanks to NULL, filling industries via self-join |
| `Removing unnecessary colums and rows.sql` | Deleting rows with no layoff data, dropping the helper column |
| `Exploratory Data Analysis.sql` | EDA queries |
| `Practice Exercises/` | Independent SQL practice on the cleaned data |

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
- Converted blank industry values to `NULL`, then used a **self-join** to fill missing industries from other rows for the same company (Airbnb, Carvana and Juul). Bally's Interactive had no other row to borrow from, so it stayed NULL.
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

- **~384,000 layoffs** were recorded across 1,995 events between March 2020 and March 2023.
- **2022 was the worst full year** (~160,700 layoffs). But 2023 had already reached **~125,700 in just over two months**, the fastest pace in the dataset.
- **Big Tech led individual companies:** Amazon had the most in total (18,150), and Google's 12,000 in January 2023 was the largest single layoff.
- **The United States accounted for about two-thirds** of all layoffs (~256,600), well ahead of India (~36,000) and the Netherlands (~17,200).
- **Consumer (~45,200) and Retail (~43,600)** were the hardest-hit industries overall, and **Post-IPO** companies made up over half of all layoffs (~204,100).
- **Most events ≠ most people.** In 2022, Finance had the most layoff *events* (134), but Retail had the most *people* laid off (~20,900). Lots of smaller finance cuts versus fewer, much larger retail ones.

## Limitations & assumptions

- Rows with identical values across all nine columns were treated as duplicates.
- Many rows are missing `total_laid_off` or `percentage_laid_off`, so totals are a lower bound on actual layoffs.
- `percentage_laid_off = 1` means 100% of staff were laid off. It doesn't necessarily confirm the company shut down.
- The dataset only includes layoffs that were publicly reported.
- 2023 covers only January to early March, so it isn't a full year.
- 19 companies are labelled with more than one industry across their rows (e.g. Bolt: Transportation / Finance), so industry totals depend on how each event was categorised.

## What I learned

- Why you always work on a staging copy rather than the raw data.
- How `ROW_NUMBER()` and `PARTITION BY` can find duplicates when there's no primary key.
- The difference between filtering rows (`WHERE`) and filtering groups (`HAVING`), and when to use `COUNT(*)` vs `COUNT(DISTINCT ...)`.
- How window functions like `DENSE_RANK()` and rolling `SUM() OVER` answer questions that a plain `GROUP BY` can't.
=======
# Layoff-Data-Cleaning-Project
Features me cleaning a messy data set in SQL in stages.
>>>>>>> parent of 2555233 (Add README)
