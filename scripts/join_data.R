# Join the Three Data Sets ----
## Coder: Nikhil  Reviewer: Joe
## A left join keeps all of our Scorecard schools,
## schools that are not ranked or not classified get NA in those columns.
## Run from the repo root folder 

# Wrangle Each Data Set ----
source("scripts/wrangle_scorecard.R")
source("scripts/wrangle_rankings.R")
source("scripts/wrangle_carnegie.R")

# Join ----
collegeData <- scorecard |>
  left_join(rankings, by = join_by(unitId)) |>
  left_join(carnegie, by = join_by(unitId))

# Summarize the Matches ----
## How many of our schools each source covers, by school type. Carnegie counts
## only classified schools, unclassified schools are NA after wrangling.
matchSummary <- collegeData |>
  group_by(schoolType) |>
  summarize(
    schools = n(),
    inRankings = sum(!is.na(wmRank)),
    carnegieClassified = sum(!is.na(saecCategory)),
    rankedAndClassified = sum(!is.na(wmRank) & !is.na(saecCategory)),
    .groups = "drop"
  )

# Save the Joined Data To a Excel File----
write_csv(x = collegeData, file = "data/clean/collegeData.csv")

# Check the Results ----
## Run View() and str() on collegeData and matchSummary in the console.

