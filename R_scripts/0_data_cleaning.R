# every script should be self inclusive

library(tidyverse) 
library(ggplot2)
library(readxl)
library(writexl)
library(naniar)

citywide_ela_all <- read_excel("data/citywide-ela-results-2018-2025-public.xlsx", sheet = 2)
citywide_math_all <- read_excel("data/citywide-math-results-2018-2025-public.xlsx", sheet = 2)
district_ela_all <- read_excel("data/district-math-results-2018-2025-public.xlsx", sheet = 2)
district_math_all <- read_excel("data/district-math-results-2018-2025-public.xlsx", sheet = 2)
school_ela_all <- read_excel("data/school-math-results-2018-2025-public.xlsx", sheet = 2)
school_math_all <- read_excel("data/school-math-results-2018-2025-public.xlsx", sheet = 2) 
budget_cuts <- read_excel("data/School-Galaxy-cuts-FY23-5.23.23.xlsx") 
homeless_data_nyc <- read_excel("data/Homeless-Data-INF-SED-SIRS-2023-24.xlsx", sheet = 3) 
enrollment_number <- read_excel("data/enrollment-public-district-2023-24-all-students.xlsx", sheet = 2)

# data cleaning 
# variable typing etc. (converting to factors) 

# write_xlsx(tinder_clean, file = here("data/tinder_clean.rds")) 

#not as a csv or rda: "r data file" will save your output as an object 

