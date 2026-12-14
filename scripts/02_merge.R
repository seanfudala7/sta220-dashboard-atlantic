# Project:   STA 220 Final Project
# File Name: 01_import.R
# Author:    Sean Fudala

#################################################################
########### Part 2: Merge to make Master Dataset ################
#################################################################

# Prepare for merge
atlantic_towns <- atlantic_towns |>
  rename(town = "NAME")

nj_districts <- nj_districts |>
  rename(district = "NAME")

salary_by_district <- salary_by_district |>
  rename(high_school_district = "high_school") 

# Add percent change column, rename
salary_by_district <- salary_by_district |>
  mutate(pct_change_ba_ma = ((ma_step1 - ba_step1) / ba_step1) * 100) |>
  mutate(pct_change_bamax_ba1 = ((ba_maxstep - ba_step1) / ba_step1) * 100) |>
  rename(`Bachelor's Step 1` = ba_step1) |>
  rename(`Bachelor's Max Step` = ba_maxstep) |>
  rename(`Master's Step 1` = ma_step1) |>
  rename(`Master's salary bonus` = pct_change_ba_ma) |>
  rename(`Bachelor's progression` = pct_change_bamax_ba1)

# Prepare for merge

# Created town to district lookup table by merging the high school to district table using nj_towns and nj_districts

# Merge budget-per-student spending and school district information

atlantic_town_master <- atlantic_towns |>
  left_join(town_district_lookup, by = "town") |>
  left_join(salary_by_district, by = "high_school_district")

# Save cleaned data to app as an RDS to preserve geometry column
write_rds(atlantic_town_master, "app/data/atlantic_town_master.rds")