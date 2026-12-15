# Wrangle the College Scorecard Data ----
## Coder: Nikhil   Reviewer: Joe
## Narrow the College Scorecard institution file to currently operating,
## main-campus institutions that predominantly award bachelor's degrees, keep
## the cost, debt, and earnings attributes we need, and create net price,
## school type, and debt-to-earnings case attributes.
## Run from the repo's root folder. ex you can open the root folder in a RStudo proj

# Load Packages ----
library(tidyverse)

# Load Data ----
## Scorecard marks missing and privacy-suppressed values with the codes listed
## in data.yaml ("NULL", "PrivacySuppressed", "NA", "PS"): so we treat all of them as
## NA so the numeric columns stay numeric.
scorecardRaw <- read_csv(
  file = "data/raw/Most-Recent-Cohorts-Institution.csv.gz",
  na = c("", "NA", "NULL", "PrivacySuppressed", "PS")
)

# Check the Import ----
## Run View() and str() on the raw data in the console; the script itself
## prints nothing so the report renders cleanly.

# Wrangle ----
scorecard <- scorecardRaw |>
  filter( # Keep our population of institutions
    PREDDEG == 3, # Predominantly awards bachelor's degrees
    CURROPER == 1, # Currently operating
    MAIN == 1 # Main campus (branch campuses repeat system-level figures)
  ) |>
  select(
    UNITID, INSTNM, STABBR, CONTROL, UGDS, NPT4_PUB, NPT4_PRIV,
    GRAD_DEBT_MDN, MD_EARN_WNE_4YR, C150_4, PCTPELL, PCTFLOAN
  ) |>
  rename(
    unitId = UNITID,
    name = INSTNM,
    state = STABBR,
    control = CONTROL,
    undergrads = UGDS,
    netPricePublic = NPT4_PUB,
    netPricePrivate = NPT4_PRIV,
    medianDebt = GRAD_DEBT_MDN,
    medianEarnings4yr = MD_EARN_WNE_4YR,
    completionRate = C150_4,
    pctPell = PCTPELL,
    pctFedLoan = PCTFLOAN
  ) |>
  mutate(
    ## Public and private schools report net price in separate columns, and
    ## no school fills both, so combine them into one attribute
    netPrice = ifelse(
      test = is.na(netPricePublic),
      yes = netPricePrivate,
      no = netPricePublic
    ),
    schoolType = case_when(
      control == 1 ~ "Public",
      control == 2 ~ "Private nonprofit",
      control == 3 ~ "For-profit"
    ),
    schoolType = factor( 
      ##Store as a factor so tables and plots list school types in this order
      ## instead of alphabetically
      schoolType,
      levels = c("Public", "Private nonprofit", "For-profit")
    ),
    ## Ratio of two medians from different groups (borrowers who completed vs.
    ## graduates who are working)
    debtToEarnings = medianDebt / medianEarnings4yr
  ) |>
  select(-netPricePublic, -netPricePrivate, -control)

# Check the Results ----
## Run View() and str() on the result in the console. 
