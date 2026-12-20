single-parameter-models tutorial data

airlines.csv  Fatal accidents and passenger deaths on scheduled airline
              flights worldwide, 1976-1985: Table 2.2 of Bayesian Data
              Analysis, 3rd edition (page 59; PDF page 69), with its exact
              numbers. The book gives the Statistical Abstract of the United
              States as its source. The book also gives the 1986 figures (22
              fatal accidents, 546 passenger deaths, a death rate of 0.06),
              which the tutorial types in as a check and this file leaves
              out.

  year              year
  fatal_accidents   number of fatal accidents
  passenger_deaths  number of passenger deaths
  death_rate        passenger deaths per 100 million passenger miles, rounded
                    to two decimal places as the book prints it

Built with this R code (readr 2.2.0, tidyverse 2.0.0):

library(tidyverse)

tibble(year = 1976:1985,
       fatal_accidents = c(24, 25, 31, 31, 22, 21, 26, 20, 16, 22),
       passenger_deaths = c(734, 516, 754, 877, 814, 362, 764, 809, 223, 1066),
       death_rate = c(0.19, 0.12, 0.15, 0.16, 0.14, 0.06, 0.13, 0.13, 0.03, 0.15)) |>
  write_csv("airlines.csv")
