budget_cuts |> 
  slice(budget_cuts_sliced:n()) |>
  knitr::kable()  

crime_rates <- tribble(
  ~precinct, ~neighborhood, ~borough, ~violent_crime_rate, ~murder_rate, ~assault_rate, ~property_crime_rate, ~total_major_crime_rate,
  
  18, "Midtown", "Manhattan", 1609.7, 4.4, 1340.2, 2277.6, 12165.32,
  25, "East Harlem", "Manhattan", 2629.6, 13.7, 2221.7, 1080.5, 11287.16,
  41, "Hunts Point, Longwood", "Bronx", 2596.7, 5.5, 2135.7, 1114.7, 10913.80,
  40, "Melrose, Mott Haven, Port Morris", "Bronx", 2547.3, 7.9, 2026.2, 1159.2, 10804.63,
  73, "Brownsville, Ocean Hill", "Brooklyn", 1683.1, 16.2, 1444.6, 500.5, 8659.37,
  5, "Lower East Side, Chinatown", "Manhattan", 1389.4, 2, 1134.4, 1393.3, 8618.92,
  84, "Brooklyn Heights, Fort Greene", "Brooklyn", 1315.6, 3, 1021.4, 1250.1, 8379.96,
  103, "Jamaica, St. Albans, Hollis", "Queens", 1682.7, 4.1, 1382, 640.2, 8198.48,
  28, "Central Harlem", "Manhattan", 1674.8, 8.1, 1378, 1012.2, 8154.47,
  48, "East Tremont, Belmont", "Bronx", 2289.9, 7.8, 1849.4, 1063.7, 8140.92,
  42, "Morrisania, Crotona Park East", "Bronx", 2149.2, 3.2, 1740.7, 896, 8101.97,
  1, "Battery Park, Tribeca", "Manhattan", 829, 3.5, 689.9, 1244.1, 7990.66,
  44, "Highbridge, Concourse Village", "Bronx", 1830, 8.6, 1517.6, 759.1, 7200.40,
  6, "Greenwich Village, Soho", "Manhattan", 928.2, 0, 727.1, 1646, 7012.36,
  23, "East Harlem", "Manhattan", 1732, 8, 1468.5, 629.9, 6771.52,
  7, "Lower East Side, Chinatown", "Manhattan", 1126.2, 0, 970.9, 883, 6770.72,
  75, "East New York, Starrett City", "Brooklyn", 1470.7, 4, 1194.1, 691.6, 6679.30,
  32, "Central Harlem", "Manhattan", 1633.4, 9.8, 1404.5, 525.6, 6569.42,
  46, "University Heights, Fordham, Mt Hope", "Bronx", 1743.8, 17.3, 1487.4, 624.5, 6528.69,
  13, "Stuyvesant Town, Turtle Bay", "Manhattan", 869.6, 2, 734.6, 946.5, 6295.85,
  120, "Stapleton, Port Richmond", "Staten Island", 1023.6, 0.8, 934.5, 389.2, 6002.88,
  79, "Bedford Stuyvesant", "Brooklyn", 1069.4, 6.6, 913.8, 480, 5957.24,
  52, "Bedford Park, Norwood, Fordham", "Bronx", 1315.3, 6.1, 1019.1, 716.2, 5622.65,
  81, "Bedford Stuyvesant", "Brooklyn", 1114.3, 5.8, 954.7, 491.9, 5555.64,
  30, "Manhattanville, Hamilton Heights", "Manhattan", 1078.5, 3.3, 901.5, 633.5, 5478.36,
  47, "Wakefeild, Williamsbridge", "Bronx", 1388, 3.1, 1122.1, 793.7, 5407.88,
  67, "East Flatbush, Rugby, Farragut", "Brooklyn", 1210.2, 4.9, 1063.1, 455.5, 5405.49,
  9, "Lower East Side, Chinatown", "Manhattan", 867.7, 2.6, 721.5, 929.5, 5257.34,
  101, "The Rockaways, Broad Channel", "Queens", 1166.6, 2.7, 1001.7, 329.8, 5135.19,
  34, "Washington Heights, Inwood", "Manhattan", 954.8, 5.5, 777.1, 637.2, 5086.18,
  110, "Elmhurst, South Corona", "Queens", 1252.7, 1.1, 1016.3, 695.4, 5035.05,
  10, "Chelsea, Clinton", "Manhattan", 768.6, 0, 629.9, 965.4, 5023.64,
  49, "Pelham Parkway, Morris Park, Laconia", "Bronx", 981, 2.5, 803.3, 944.3, 5022.48,
  43, "Soundview, Parkchester", "Bronx", 1163.7, 4.8, 951, 739.8, 5015.56,
  88, "Brooklyn Heights, Fort Greene", "Brooklyn", 941.4, 6.2, 812.5, 644.7, 4999.07,
  26, "Manhattanville, Hamilton Heights", "Manhattan", 966, 2, 760, 652, 4949.80,
  33, "Washington Heights, Inwood", "Manhattan", 959.5, 7, 773.8, 614.5, 4930.31,
  60, "Coney Island, Brighton Beach", "Brooklyn", 1050.2, 0.9, 908.1, 380.7, 4910.85,
  113, "Jamaica, St. Albans, Hollis", "Queens", 969.5, 4.4, 872.6, 340.2, 4910.48,
  115, "Jackson Heights, North Corona", "Queens", 1144.4, 2.2, 944, 616.9, 4705.42,
  76, "Park Slope, Carroll Gardens", "Brooklyn", 665.4, 0, 554.5, 569.2, 4643.33,
  83, "Bushwick", "Brooklyn", 1089.1, 0.8, 842.3, 654.3, 4615.44,
  77, "Crown Heights North", "Brooklyn", 972.7, 9.9, 804.8, 443.4, 4555.28,
  100, "The Rockaways, Broad Channel", "Queens", 942.7, 0, 836.5, 417.2, 4536.60,
  78, "Park Slope, Carroll Gardens", "Brooklyn", 618.8, 2.7, 516.4, 688.5, 4503.91,
  94, "Williamsburg, Greenpoint", "Brooklyn", 589.7, 0, 475.6, 938.9, 4341.01,
  45, "Thorgs Neck, Co-op City, Pelham Bay", "Bronx", 774.5, 1.5, 634.6, 749.2, 4292.08,
  71, "Crown Heights South, Wingate", "Brooklyn", 873.5, 3.9, 796.1, 288.2, 4224.51,
  114, "Astoria, Long Island City", "Queens", 768.3, 0, 644, 556.3, 4146.74,
  106, "Ozone Park, Howard Beach", "Queens", 923.6, 2.3, 789.9, 578.1, 4126.25,
  50, "Riverdale, Kingsbridge, Marble Hill", "Bronx", 628.2, 0.9, 515.1, 886.2, 4124.29,
  108, "Sunnyside, Woodside", "Queens", 682.1, 0.7, 537.8, 682.1, 4076.49,
  121, "Willowbrook, Westerleigh", "Staten Island", 642.2, 1.6, 574.3, 323.1, 4053.09,
  90, "Williamsburg, Greenpoint", "Brooklyn", 681.2, 2.3, 559.5, 669.1, 3871.30,
  69, "Canarsie, Flatlands", "Brooklyn", 693, 3.3, 609.3, 401, 3851.79,
  63, "Canarsie, Flatlands", "Brooklyn", 521.1, 1.8, 434.1, 556.6, 3838.37,
  70, "Flatbush, Midwood", "Brooklyn", 652, 1.2, 556, 355.5, 3543.82,
  72, "Sunset Park, Windsor Terrace", "Brooklyn", 682.3, 2.3, 560.7, 458.6, 3467.69,
  102, "Woodhaven, Richmond Hill", "Queens", 670.6, 1.3, 572.1, 356.8, 3439.73,
  105, "Queens Village, Rosedale", "Queens", 629.5, 2, 566.2, 438.7, 3353.11,
  109, "Flushing, Bay Terrace", "Queens", 575.7, 1.5, 474.4, 636.5, 3174.93,
  107, "Fresh Meadows, Briarwood", "Queens", 525.4, 1.9, 460.3, 532.8, 3145.56,
  24, "West Side, Upper West Side", "Manhattan", 504.2, 0, 395.4, 482.8, 3095.20,
  112, "Forest Hills, Rego Park", "Queens", 363.3, 0, 299.8, 449.3, 3052.47,
  104, "Ridgewoord Glendale, Masbeth", "Queens", 558.8, 0.6, 456.6, 561.6, 2991.93,
  17, "Stuyvesant Town, Turtle Bay", "Manhattan", 381.6, 1.1, 305.5, 600.9, 2918.30,
  68, "Bay Ridge, Dyker Heights", "Brooklyn", 358.6, 0.7, 313.8, 363, 2898.49,
  61, "Sheepshead Bay, Gerritsen Beach", "Brooklyn", 454.2, 0.6, 382.9, 453.1, 2893.58,
  19, "Upper East Side", "Manhattan", 299.6, 0.9, 222, 656.5, 2870.68,
  62, "Bensonhurst, Bath Beach", "Brooklyn", 476.7, 3.5, 415.8, 354, 2834.01,
  122, "New Springville, South Beach", "Staten Island", 376.3, 0, 335.5, 349.4, 2809.37,
  20, "West Side, Upper West Side", "Manhattan", 349.1, 0, 273.2, 632.8, 2668.99,
  111, "Bayside, Douglastown, Little Neck", "Queens", 270, 0.8, 225, 618.6, 2297.67,
  123, "Tottenville, Woodrow, Great Kills", "Staten Island", 255.1, 1, 231.3, 269, 2070.72,
  66, "Borough Park, Ocean Parkway", "Brooklyn", 331.1, 1.9, 281.4, 314.1, 1865.35
) 

district_joined |>
  ggplot(aes(x = `Budget Change %`, y = `% Level 3+4`)) +
  geom_point(size = 3, color = "#117DD1") +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(
    x = "Budget Change (%)",
    y = "% of Students at Levels 3 or 4",
    title = "Relationship Between Budget Cuts and Math Performance (2019)"
  )

# First Plot 

#| echo: FALSE 
#| label: tbl-1
#| tbl-cap: "Each district's percentage of students that maintain an economic need status"

student_econ |>
  ggplot(aes(x = Pct_EconNeed, y = fct_reorder(District, Pct_EconNeed))) + 
  geom_col(fill = "skyblue") + 
  scale_y_discrete(limits = rev) + 
  labs(
    x = "Percentage of Students With Economic Need Status", 
    y = "District"
  ) + 
  theme_grey() 

# Second Plot

#| echo: FALSE 
#| label: tbl-2
#| tbl-cap: "Each district's percentage decrease in funds"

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

# Third Plot 

#| echo: FALSE 
#| label: tbl-3
#| tbl-cap: "Student Performance on ELA State Test, by district (2019)" 

district_ela_all |> 
  filter(Year == 2019, Grade == "All Grades") |>
  ggplot(aes(x = reorder(District, -`% Level 3+4`), y = `% Level 3+4`)) +
  geom_col(fill = "#BF2F13") +
  coord_flip() + 
  labs(x = "District", y = "% of Students in Levels 3 or 4")

# Fourth Plot:

#| echo: FALSE 
#| label: tbl-4
#| tbl-cap: "Student Performance on Math State Test, by district (2019)" 

district_math_all |> 
  filter(Year == 2019, Grade == "All Grades") |>
  ggplot(aes(x = reorder(District, -`% Level 3+4`), y = `% Level 3+4`)) +
  geom_col(fill = "#117DD1") +
  coord_flip() +
  labs(x = "District", y = "% of Students in Levels 3 or 4") 

# First Data Table: 

#| echo: FALSE
#| label: tbl-5
#| tbl-cap: "Data table created by joining the dataframes budget_cuts and district_math_all, scores by district in 2019" 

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

# Fifth Plot: 

#| echo: FALSE 
#| label: tbl-6
#| tbl-cap: "Districts arranged by their % of Students in Levels 3 or 4" 

district_joined |>
  ggplot(aes(
    x = fct_reorder(as.character(District), `% Level 3+4`, .desc = TRUE),
    y = `% Level 3+4`,
    alpha = `Budget Change %`
  )) +
  geom_point(color = "black") +
  coord_flip() +
  labs(x = "District",
       y = "% of Students in Levels 3 or 4") 

# Sixth Plot: 

#| echo: FALSE
#| label: tbl-7
#| tbl-cap: "NYC Neighborhoods with the highest crime rates" 

crime_rates_clean <- crime_rates |>
  group_by(neighborhood) |>
  summarise(total_major_crime_rate = mean(total_major_crime_rate))

crime_rates_clean |> 
  arrange(desc(total_major_crime_rate)) |> 
  slice_head(n = 19) |> 
  mutate(neighborhood = fct_reorder(neighborhood, total_major_crime_rate)) |>
  ggplot(aes(x = neighborhood, y = total_major_crime_rate)) + 
  geom_col(fill = "forestgreen") +
  coord_flip() + 
  labs(x = "Neighborhood", y = "Total Crime Rate") 


