# sta220-dashboard-atlantic

This dashboard aims to help newly certified high school teachers in Atlantic County determine the most ideal high school to work in, factoring in starting salary, salary progression, and budget per student allocated by the district.

- Access the dashboard here: <https://seanfudala7.shinyapps.io/dashboard-atlantic/>

# Data

This project examines data of school districts with public, non-technical high schools in Atlantic County, New Jersey. The school districts used are the following:

- Atlantic City School District

- Buena Regional School District

- Egg Harbor City School District

- Greater Egg Harbor Regional High School School District

- Hammonton Town School District

- Mainland Regional School District

- Pleasantville City School District

Source 1: New Jersey Department of Education, Taxpayers’ Guide to Education Spending, "Total Spending Per Pupil", 2023-2024

- Compiled from: <https://www.nj.gov/education/guide/2025tges.shtml>

- Out: data/spending_per_student.xlsx

Source 2: U.S. Census Bureau, cartographic boundary files (1:500,000). tigris downloads them. Counties, towns (county subdivisions), and school districts: 2022.

- Compiled from: <https://www.census.gov/geographies/mapping-files/time-series/geo/cartographic-boundary.html>

- Out: data/boundaries/nj_counties.gpkg, nj_towns.gpkg, nj_school_districts.gpkg

- Borrowed from Zachary Kline's STA 220 workbook for module 3.3. Find the original: zdk15001/STA220/3.3/scripts/02_import.R

Source 3: Handwritten lookup table of Atlantic County towns, high schools, and school districts

- Out: data/town_district_lookup.xlsx

Source 4: Handwritten table of salary progressions as per Teacher's Education Association agreements

Teacher salaries follow a ladder-like progression where teachers begin at step 1 and climb each next step the longer they work. Each step has its own salary. There are separate progressions for having a bachelor's, master's, and doctorate, and each school has their own number of steps (some schools have 12 steps, some have 15 steps). The information pulled from each source is just salaries for bachelor's step 1, bachelor's maximum step, and master's step 1.

- Compiled from:

  - Hammonton: <https://www.perc.state.nj.us/publicsectorcontracts.nsf/3efe43d612f7eb5285256f9400714ad6/1cf174cf5cd306b485258e58006c0408/$FILE/Hammonton%20BE%20and%20Hammonton%20EA%202021.pdf>

  - Pleasantville: <https://drive.google.com/file/d/1GU8fhDwfW8iqhT-tfHUSWVQrXq0ZSKrR/view>

  - Greater Egg Harbor: <https://drive.google.com/file/d/1zLMOPoURUR_bmcmmZwm_ghlLhZ2S0dms/view>

  - Egg Harbor City: <https://www.perc.state.nj.us/publicsectorcontracts.nsf/3efe43d612f7eb5285256f9400714ad6/3e7648cd4d4e3be285258c19005a43a7/$FILE/Egg%20Harbor%20City%20BE%20and%20Egg%20Harbor%20City%20EA%202022.pdf>

  - Atlantic City: <https://www.perc.state.nj.us/publicsectorcontracts.nsf/3efe43d612f7eb5285256f9400714ad6/e826256fdbd1afc885258c11004e8fde/$FILE/AC%20BE%20and%20AC%20EA%202022.pdf>

  - Buena Regional and Mainland Regional have not published official salary guide tables for the 2023-2024 school year.

- Out: data/atl_district_salaries.xlsx

# Scripts / How to run it

Clone or download this project on your machine. Open RStudio and click `sta220-dashboard-atlantic.Rproj`.

1.  `01_import_and_clean.R` imports all data sources and cleans each.
2.  `02_merge.R` merges the tables into a single data frame.
3.  `03_visualize.R` creates visualizations of the data and saves them to the /output folder.

Run each script from 01-03 to recreate the data frame and visualizations. Then, run `app.R` to launch the dashboard with Shiny.

# What is in each folder?

- /app: code for RShiny app

  -  Cleaned data sources found inside /data

- /data: contains all data sources

- /output: contains all saved data visualizations, nothing used in the code itself

- /scripts: contains all code to import, clean, and produce visualizations

# Dashboard

This dashboard was made using R Shiny. It is hosted on shinyapps.io and can be accessed at the following link: <https://seanfudala7.shinyapps.io/dashboard-atlantic/>

# Author

Sean Fudala, student at The College of New Jersey. Made for the final project for STA 220. Last updated December 14th, 2025.
