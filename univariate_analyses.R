# Univariate Analyses: 

# Figure 1 (I wanted to arrange the districts by how many students were 
# economically disadvantaged): 

student_econ |>
  ggplot(aes(x = Pct_EconNeed, y = fct_reorder(District, Pct_EconNeed))) + 
  geom_col(fill = "skyblue") + 
  scale_y_discrete(limits = rev) + 
  labs(
    x = "Percentage of Students With Economic Need Status", 
    y = "District"
  ) 

# Figure 2 (wanted to show which districts faced the highest budget cut changes): 

budget_cuts_sliced <- which(budget_cuts$`Row Labels` == "District")

budget_cuts <- budget_cuts |>
  mutate(`Budget Change %` = as.numeric(`Budget Change %`))

budget_cuts |> 
  slice(budget_cuts_sliced:n()) |> 
  filter(`Row Labels` != "Grand Total",
         `Row Labels` != "District", 
         `Row Labels` != "75") |>
  ggplot(aes(x = fct_reorder(`Row Labels`, `Budget Change %`, .desc = TRUE), y = `Budget Change %`)) + 
  geom_col(fill = "#C3B1E1") +
  scale_y_continuous(limits = c(0, .10)) + 
  coord_flip() + 
  labs(y = "Budget Change %", x = "Districts")

# Figures 3 & 4 (wanted to illustrate test score discrepancies): 

district_ela_all |> 
  filter(Year == 2019, Grade == "All Grades") |>
  ggplot(aes(x = reorder(District, -`% Level 3+4`), y = `% Level 3+4`)) +
  geom_col(fill = "#BF2F13") +
  coord_flip() + 
  labs(x = "District", y = "% of Students in Levels 3 or 4") 

district_math_all |> 
  filter(Year == 2019, Grade == "All Grades") |>
  ggplot(aes(x = reorder(District, -`% Level 3+4`), y = `% Level 3+4`)) +
  geom_col(fill = "#117DD1") +
  coord_flip() +
  labs(x = "District", y = "% of Students in Levels 3 or 4") 

# Figure 6 (wanted to show which neighborhoods have the highest crime rate 
# to then connect it to the lack of educational after-school or tutoring programs 
# in neighborhoods with high crime rates): 

crime_rates_clean <- crime_rates |>
  group_by(neighborhood) |>
  summarize(total_major_crime_rate = mean(total_major_crime_rate))

crime_rates_clean |> 
  arrange(desc(total_major_crime_rate)) |> 
  slice_head(n = 19) |> 
  mutate(neighborhood = fct_reorder(neighborhood, total_major_crime_rate)) |>
  ggplot(aes(x = neighborhood, y = total_major_crime_rate)) + 
  geom_col(fill = "forestgreen") +
  coord_flip() + 
  labs(x = "Neighborhood", y = "Total Crime Rate") 

# Table 2 (wanted to show the number of unhoused students in each district, arranged 
# from highest to lowest): 

homeless_data_nyc_districts <- homeless_data_nyc |>
  filter(str_detect(`LEA Name`, "DIST")) |> 
  arrange(desc(`Total 2023-24 Unduplicated`))

homeless_data_nyc_districts |> 
  slice_head(n = 10) |>
  knitr::kable()

