# Wrangle the Washington Monthly Rankings Data ----
## Coder: Nikhil   Reviewer: Joe
## Keep the Washington Monthly 2025 ranks and the graduation measures that
## College Scorecard does not provide. Net price, debt, and earnings are left
## out because Washington Monthly already takes them from College Scorecard.
## Run it from the repo's root folder

# Load Packages ----
library(tidyverse)
library(readxl)

# Load Data ----
## The "All" sheet holds every anked school, the other sheets are subsets of it.
rankingsRaw <- read_excel(
  path = "data/raw/Main Rankings 6.12.25.xlsx",
  sheet = "All",
  skip = 1
)

# Check the Import ----
## Run View() and str() on the raw data in the console; the script itself
## prints nothing so the report renders cleanly.

# Wrangle ----
rankings <- rankingsRaw |>
  select(
    UnitID, Rank, `Access rank`, `Affordability rank`, `Outcomes rank`,
    `Service rank`, `8-year graduation rate`,
    `Predicted grad rate based on % of Pell recipients, incoming SATs, etc.`,
    `Pell/non-Pell graduation gap`
  ) |>
  rename(
    unitId = UnitID,
    wmRank = Rank,
    accessRank = `Access rank`,
    affordabilityRank = `Affordability rank`,
    outcomesRank = `Outcomes rank`,
    serviceRank = `Service rank`,
    gradRate8yr = `8-year graduation rate`,
    predictedGradRate =
      `Predicted grad rate based on % of Pell recipients, incoming SATs, etc.`,
    pellGradGap = `Pell/non-Pell graduation gap`
  ) |>
  mutate(
    ## Positive values mean a school graduates more students than predicted
    gradRateVsPredicted = gradRate8yr - predictedGradRate
  )

# Check the Results ----
## Run View() and str() on the result in the console
