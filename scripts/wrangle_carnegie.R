# Wrangle the Carnegie Student Access and Earnings Data ----
## Coder: Nikhil   Reviewer: Joe
## Keep each institution's 2025 Student Access and Earnings Classification
## (SAEC) and the two ratios behind it. The file's other ~200 columns are the
## inputs Carnegie used to calculate these values.
## Run from the repo's root folder (e.g., open the repo as an RStudio Project).

# Load Packages ----
library(tidyverse)
library(readxl)

# Load Data ----
carnegieRaw <- read_excel(
  path = "data/raw/2025-SAEC-Public-Data-File.xlsx",
  sheet = "All SAEC Data"
)

# Check the Import ----
## Run View() and str() on the raw data in the console; the script itself
## prints nothing so the report renders cleanly.

# Wrangle ----
carnegie <- carnegieRaw |>
  select(UnitID, Access_Ratio, Earnings_Ratio, SAEC25) |>
  rename(
    unitId = UnitID,
    accessRatio = Access_Ratio,
    earningsRatio = Earnings_Ratio,
    saecCategory = SAEC25
  ) |>
  mutate(
    ## Unclassified schools are stored as text, not as missing values
    saecCategory = ifelse(
      test = saecCategory == "Not Classified in SAEC",
      yes = NA,
      no = saecCategory
    ),
    ## Shorten the one long label ("Opportunity Colleges and Universities -
    ## Higher Access, Higher Earnings") so it fits on plots
    saecCategory = ifelse(
      test = grepl(pattern = "Opportunity", x = saecCategory),
      yes = "Higher Access, Higher Earnings",
      no = saecCategory
    ),
    saecCategory = factor(
      ## Store as a factor so categories run from higher to lower access instead
      ## of alphabetically
      saecCategory,
      levels = c(
        "Higher Access, Higher Earnings",
        "Higher Access, Medium Earnings",
        "Higher Access, Lower Earnings",
        "Lower Access, Higher Earnings",
        "Lower Access, Medium Earnings",
        "Lower Access, Lower Earnings"
      )
    )
  )

# Check the Results ----
## Run View() and str() on the result in the console. Target: 3,927 rows.
