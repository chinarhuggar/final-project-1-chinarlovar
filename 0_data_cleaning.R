# every script should be self inclusive

library(tidyverse) 
library(here)
# read csv things here 

tinder_data <- read_csv() 

#data cleaning 
# variable typing etc. (converting to factors) 

write_rds(tinder_clean, file = here("data/tinder_clean.rds")) 

#not as a csv or rda: "r data file" will save your output as an object 
