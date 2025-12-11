# Multivariate Analysis: 
library(tidyverse)
library(readxl)

source("R_scripts/0_data_cleaning.R")
source("R_scripts/long_data_frames.R") 


# Figure 7 (wanted to show a connection with rates of student homelessness 
# in a district, i.e. how dark the point is, and crime rates in a neighbhorhood
# in that district, how large the point is, which is proven by the lighter points 
# being bigger. Then, I wanted to show how the bigger and lighter the point is, 
# i.e. the higher the rates of crime and student homelessness, the lower the 
# district performs)

homeless_data_nyc_districts <- homeless_data_nyc |>
  filter(str_detect(`LEA Name`, "DIST")) |> 
  arrange(desc(`Total 2023-24 Unduplicated`)) 

nyc_enrollment <- enrollment_number |>
  filter(str_detect(`District Name`, "NYC GEOG DIST")) |>
  mutate(district_number = as.integer(str_extract(`District Name`, "\\d+"))) |>
  select(district_number, total_enrollment = `PreK-12 Total`)

homeless_clean <- homeless_data_nyc_districts |>
  mutate(district_number = as.integer(str_extract(`LEA Name`, "\\d+")))

achievement_clean <- district_joined |>
  filter(Grade == "All Grades", Year == 2019) |>
  mutate(district_number = as.integer(District)) |>
  select(district_number, pct_level_4 = `% Level 3+4`)

final_df <- homeless_clean |>
  left_join(nyc_enrollment, by = "district_number") |>
  left_join(district_neighborhood_cross, by = "district_number") |>
  left_join(achievement_clean, by = "district_number") |>
  mutate(
    homeless_students = as.numeric(gsub(",", "", `Total 2023-24 Unduplicated`)),
    total_enrollment = as.numeric(gsub(",", "", total_enrollment)),
    pct_homeless = (homeless_students / total_enrollment) * 100
  )

ggplot(
  final_df |> 
    filter(!is.na(neighborhood)) |> # have to use NA because district 75 
    # is for special needs students specifically and therefore doesn't have a
    # neighborhood
    mutate(neighborhood = reorder(neighborhood, -pct_level_4)),
  aes(
    x = pct_level_4,
    y = neighborhood,
    fill = pct_homeless,
    size = crime_rate
  )
) +
  geom_point(shape = 21, color = "black", alpha = 0.8) +
  scale_fill_viridis_c() +
  scale_size_continuous(range = c(2, 10)) +
  labs(
    title = "NYC Districts, Their Crime Rates, Student Homelessness Rate, \n and Performance",
    x = "% of Students at Levels 3 or 4",
    y = "Neighborhood",
    fill = "% Homeless Students",
    size = "Crime Rate"
  )