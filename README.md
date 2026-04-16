# Happiness-MLB-Analysis
World Happiness Report &amp; 1986 MLB batting analysis with MVP recommendation | ALY 6000
**Course:** Introduction to Analytics | **Date:** March 2026  
**Author:** Fatemeh Shahabdehkordi  
**Tools:** R, RStudio, tidyverse, ggplot2, janitor

---

## Project Overview

A two-part data analysis project using R. Part 1 explores the 2015 World 
Happiness Report across 158 countries. Part 2 analyzes 1986 MLB batting 
statistics to identify a Most Valuable Player (MVP) recommendation.

---

## Part 1 — World Happiness Report (2015)

**Dataset:** 158 countries · 12 variables  
**Key variables:** `happiness_score`, `freedom`, `family`, 
`generosity`, `economy_gdp_per_capita`

### Key Findings
- Australia & New Zealand ranked highest in mean happiness (7.28)
- Sub-Saharan Africa had the lowest mean happiness score (4.20)
- 12 countries had critically low freedom scores (below 0.20)
- Western Europe averaged a happiness score of 6.69 with 
strong freedom scores (0.550)
- A custom `gff_stat` metric was created combining family, 
freedom, and generosity to measure broader well-being

---

## Part 2 — 1986 MLB Baseball Analysis

**Dataset:** 771 players · filtered to 726 active batters  
**Award eligible:** 251 players (≥300 at bats OR ≥100 games played)

### Key Findings
- Most players batted between 0.240–0.300 (confirmed by histogram)
- Players exceeding 0.350 BA were identified as elite performers
- Custom metrics calculated: Batting Average (BA) and 
On-Base Percentage (OBP)

### 🏆 MVP Recommendation — Don Mattingly (New York Yankees)

| Statistic | Value | Ranking |
|-----------|-------|---------|
| Batting Average (BA) | 0.352 | Top 2 overall |
| On-Base Percentage (OBP) | 0.399 | Top 10 overall |
| Home Runs (HR) | 31 | Top 10 overall |
| Runs Batted In (RBI) | 113 | Top 5 overall |

Mattingly was the **only player** to appear in the top 10 across 
all three categories — OBP, HR, and RBI — making him the most 
well-rounded offensive player of the 1986 season.

---

## R Packages Used

- `tidyverse` — data manipulation and visualization
- `janitor` — data cleaning and column name standardization
- `ggplot2` — batting average distribution histogram

---

## Files in this Repository

| File | Description |
|------|-------------|
| `Shahabdehkordi_Project2.R` | Full R script with all analysis |
| `Shahabdehkordi_Project2_Report.pdf` | Written report with findings |

---

## Sample Code

```r
# Clean column names
data_2015 % 
  mutate(gff_stat = family + freedom + generosity)

# Regional summary
regional_stats_df %
  group_by(region) %>%
  summarize(country_count = n(),
            mean_happiness = mean(happiness_score),
            mean_freedom = mean(freedom))

# Calculate batting stats
baseball %
  mutate(BA = H / AB,
         OBP = (H + BB) / (AB + BB))

# Find MVP candidates
eligible_df %>%
  arrange(desc(OBP)) %>%
  select(Last, First, HR, RBI, BA, OBP) %>%
  slice(1:10)
```

---

## What I Learned

This project strengthened my ability to use the tidyverse pipeline 
(`%>%`) for real-world data wrangling — selecting, filtering, mutating, 
grouping, and summarizing in sequence. Creating custom metrics like 
`gff_stat` and `OBP` taught me how analysts engineer new variables 
to answer questions that raw data alone cannot answer.
