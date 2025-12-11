## Basic Repo Setup for Final Project

This project analyzes data from a variety of sources, mostly pertaining to students. This data includes percentage of economically disadvantaged students per district, test performance by district, budget changes by district, number of unhoused students per district, and crime rates in each NYC neighborhood. We will utilize this data to draw conclusions about the discrepancies of test performance across NYC school districts by examining how these discrepancies look like number-wise, where they tend to be concentrated, and the factors that cause these discrepancies.

The set up of the repo begins with an introduction, followed by an explanation of the data used and its quality. It is then followed by data exploration which highlights the economic disadvantaged rates and budget cut by districts, test performance by district for the Math and ELA State Tests, a bivariate analysis meant to illustrate the correlation between worse performance and budget cuts, a depiction of crime rate by neighborhood, and finally a multivariate analysis showing the correlation between homelessness and crime rates, and how they tend to cause poorer performance.

## Ex

Overview of Data

## Repo Organization

### Sub-directories

-   [`data/`](data): This contains the data for the final project, which was earlier listed as information on testing performance, budget cuts by district, number of enrollment by district, and number of unhoused students by district.

-   [`R_scripts/`](R_scripts): So as to make the document neater, I created this new folder for my collection of my R scripts.

### R scripts

-   `0_data_cleaning`: Thankfully, most of the data was clean as most of them were a part of previously made data analysis projects or tables, so there wasn't really any cleaning or variable removal necessary as the datasets provided all relevant information. However, some very useful data, like the crime rates, was only in the form of already made data tables that didn't have readily available or easily accessible/downloadable importing methods, so I had to make those from scratch. They were included in here.

-   `1_univariate_analyses`: These are my univariate analyses, which were the most common as I wanted to lay out the ground work for the districts and show how each dataframe (budget cuts, percentage of students qualifying as economically disadvantaged, etc.) played out in respect to their district.

-   `2_bivariate_analyses`: These are my bivariate analyses, which were made to show the correlation between districts that perform worse and the budget cut they face.

-   `3_multivariate_analysis`: This contains my multivariate analysis that showed the correlation between crime rates and homelessness and how a higher concentration of both leads to worse performance.

### Reports
