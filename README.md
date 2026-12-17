# Does Paying More for College Pay Off?

An exploratory data analysis of whether U.S. four-year colleges that cost more deliver better outcomes for their graduates, comparing public, private nonprofit, and for-profit schools.

## Overview

College is one of the largest purchases most families make, yet price and payoff are rarely compared side by side. Using the U.S. Department of Education's College Scorecard, enriched with the Washington Monthly 2025 College Rankings and the Carnegie 2025 Student Access and Earnings Classification, we compare 1,760 main-campus, currently operating institutions that predominantly award bachelor's degrees. We focus on three questions:

1. How does average net price relate to graduates' median earnings four years after completion, and to completion rates?
2. How does graduates' median debt compare to their earnings?
3. Do schools that rank higher, or that Carnegie classifies as higher access and higher earnings, leave graduates with less debt relative to their earnings?

The final product is a reproducible Quarto report rendered to PDF (`FinalProjectStat184.qmd`). The report rebuilds every table and plot from the raw data files in this repo.

### Interesting Insight

Paying more barely changes what graduates earn, but it lines up strongly with whether students finish. At public and private nonprofit schools, the median completion rate climbs with net price, from about 40 to 46% at schools under $10,000 per year to 74% at private nonprofits charging over $40,000. For-profit schools have the lowest completion rate at every price.

![Line chart of median completion rate across five net price bands for each school type. Public and private nonprofit completion rises with price; for-profit completion stays lowest at every price.](images/completionPrice.png)

Higher-priced schools also tend to be more selective, so this pattern shows that price and completion go together, not that price causes completion.

## Data Sources and Acknowledgements

- **College Scorecard**, U.S. Department of Education. Most-Recent-Cohorts-Institution file and data dictionary (`data.yaml`), October 2026 release. <https://collegescorecard.ed.gov/data/>
- **Washington Monthly 2025 College Rankings**, full data set (`Main Rankings 6.12.25.xlsx`). <https://washingtonmonthly.com/2025-college-guide/>
- **Carnegie Classifications 2025 Student Access and Earnings Classification**, public data file (`2025-SAEC-Public-Data-File.xlsx`). American Council on Education. Licensed under CC BY-NC-SA 4.0. <https://carnegieclassifications.acenet.edu/resource/2025-student-access-and-earnings-public-data-file/>

The College Scorecard file is stored gzipped (`.csv.gz`) to stay within GitHub's file size limits; `read_csv` reads it directly. The three data sets are joined by each institution's IPEDS ID (`UNITID`).

We thank Neil Hatfield and the Stat 184 course team for the project template, citation style files, and lint settings.

## Current Plan

See [Course Project Plan.docx](Course%20Project%20Plan.docx) for our goals, needs, and steps, including who leads each step and where it stands.

## Repo Structure

```
├── data/
│   ├── raw/                     Original downloads, never edited
│   │   ├── Most-Recent-Cohorts-Institution.csv.gz   College Scorecard (gzipped)
│   │   ├── data.yaml                                College Scorecard data dictionary
│   │   ├── Main Rankings 6.12.25.xlsx               Washington Monthly 2025 rankings
│   │   └── 2025-SAEC-Public-Data-File.xlsx          Carnegie 2025 SAEC
│   └── clean/
│       └── collegeData.csv      Joined data: 1,760 schools, one row per school
├── scripts/
│   ├── wrangle_scorecard.R      Filters schools; creates net price, school type, debt-to-earnings
│   ├── wrangle_rankings.R       Keeps Washington Monthly ranks and graduation measures
│   ├── wrangle_carnegie.R       Keeps Carnegie access ratio, earnings ratio, and category
│   └── join_data.R              Runs the three scripts, joins them, saves collegeData.csv
├── images/                      Static images, such as the plot in this README
├── FinalProjectStat184.qmd      The report (sources scripts/join_data.R)
├── Course Project Plan.docx     Project plan
├── apa7.csl, MLA9.csl           Citation styles
├── .lintr, linting_script.R     Code style rules and the script that checks them
└── WiP_Presentation/            Work-in-progress presentation
```

To reproduce the report, open the repo folder as an RStudio Project and render `FinalProjectStat184.qmd`. All file paths assume the repo root is the working directory.

## Authors

- Joe Everett: jbe5346@psu.edu
- Nikhil Mangat: nsm5498@psu.edu
- Sidharth Rojinedar: shr@psu.edu

Questions about the project can be directed to any of the authors above.
