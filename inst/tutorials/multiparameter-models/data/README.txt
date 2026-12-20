multiparameter-models tutorial data

light.csv     Simon Newcomb's 66 measurements, made in 1882, of the time
              light took to travel 7,442 meters. Converted from light.asc
              on the book's web site:

                https://sites.stat.columbia.edu/gelman/book/data/light.asc

              (downloaded December 2026). The file's header credits the
              data to Stigler (1977), "Do Robust Estimators Work with Real
              Data?", The Annals of Statistics 5(6), 1055-1098,
              https://doi.org/10.1214/aos/1176343997. Chapter 3 of
              Bayesian Data Analysis, 3rd edition (Section 3.2, pages
              66-67; PDF pages 76-77, Figure 3.1), analyzes all 66. All 66
              values are kept, in the order the file lists them.

  deviation   the measured travel time minus 24,800, in nanoseconds
              (so 28 means 24,828 nanoseconds)

bioassay.csv  The bioassay experiment of Table 3.1 in Bayesian Data
              Analysis, 3rd edition (Section 3.7, page 74; PDF page 84),
              which the book takes from Racine, Grieve, Fluhler, and Smith
              (1986), "Bayesian Methods in Practice: Experiences in the
              Pharmaceutical Industry", Applied Statistics 35(2), 93-150,
              https://doi.org/10.2307/2347264. The four rows are the
              table's exact numbers.

  dose        dose of the compound, x_i, in log g/ml
  animals     number of animals given that dose, n_i
  deaths      number of those animals that died, y_i

Built with this R code (readr 2.2.0, tidyverse 2.0.0):

library(tidyverse)

tibble(deviation = scan("light.asc", skip = 4)) |>
  write_csv("light.csv")

tibble(dose = c(-0.86, -0.30, -0.05, 0.73),
       animals = c(5, 5, 5, 5),
       deaths = c(0, 1, 3, 5)) |>
  write_csv("bioassay.csv")
