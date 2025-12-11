# Bivariate Analyses: 
library(tidyverse)
library(readxl)

source("R_scripts/0_data_cleaning.R")
source("R_scripts/long_data_frames.R")

# Table 1 (wanted to make a table that had both the performance of the districts 
# and each of their budget cuts to numerically show the correlation with lower 
# performing districts facing higher budget cuts. I had to create cleaner
# dataframes for the sole use of this analysis, so I didn't permanently change 
# the original dataframe.): 

start_row <- which(budget_cuts$`Row Labels` == "District")

budget_cuts_clean <- budget_cuts |> 
  slice(start_row:n()) |> 
  filter(
    `Row Labels` != "District",
    `Row Labels` != "Grand Total",
    `Row Labels` != "75"              
  ) |>
  rename(District = `Row Labels`) |>     
  mutate(`Budget Change %` = as.numeric(`Budget Change %`)) 

district_math_clean <- district_math_all |>
  filter(Year == 2019, Grade == "All Grades") |>
  mutate(`% Level 3+4` = as.numeric(`% Level 3+4`))  

district_math_clean <- district_math_clean |>
  mutate(District = as.numeric(District))

budget_cuts_clean <- budget_cuts_clean |>
  mutate(District = as.numeric(District))

district_joined <- district_math_clean |>
  inner_join(budget_cuts_clean, by = "District") 

district_joined |> 
  slice_head(n = 5) |>
  knitr::kable() 

# Figure 5 (wanted to show each of the districts budget change then arrange 
# the distrcts by their performance to show the correlation with performing lower and 
# receiving higher budget cuts, i.e. darker points tend toward the left): 

district_joined |>
  ggplot(aes(
    x = fct_reorder(as.character(District), `% Level 3+4`, .desc = TRUE),
    y = `% Level 3+4`,
    alpha = `Budget Change %`
  )) +
  geom_point(color = "black") +
  coord_flip() +
  labs(title = "District Performance and Their Budget Changes", 
       x = "District",
       y = "% of Students in Levels 3 or 4") 


