hierarchical-models tutorial data

Both files are shared: later tutorials copy them in at render from this
directory (see "Shared data" in PROJECT-GUIDE.md).

rats.csv  Tumor counts in the control groups of 71 experiments on female
          F344 laboratory rats, from Tarone (1982), Biometrics 38, 215-220.
          Converted from rats.asc on the book's web site:

            https://sites.stat.columbia.edu/gelman/book/data/rats.asc

          (downloaded December 2026). These are the numbers of Table 5.1 of
          Bayesian Data Analysis, 3rd edition (page 102; PDF page 112): 70
          historical experiments and, last, the current experiment, 4 tumors
          in 14 rats. The file lists the experiments in the table's order
          except for 3/27, which it places before the 2/25 that opens the
          table's third row; the multiset of y/n values is identical to the
          table's. All 71 rows are kept, in the file's order.

  experiment  1 to 71, the row number in rats.asc; 71 is the current
              experiment
  y           number of rats in the control group that developed a tumor
              (an endometrial stromal polyp)
  n           number of rats in the control group

schools.csv  Estimated effects of special coaching programs for the SAT-V in
             eight high schools, each from a separate randomized experiment,
             typed from Table 5.2 of Bayesian Data Analysis, 3rd edition
             (page 120; PDF page 130). The study, for the Educational Testing
             Service, was analyzed by Rubin (1981), Journal of Educational
             Statistics 6, 377-401. The book's data page has no file for it.
             The table rounds to whole points. The book's text quotes some
             unrounded values (28.4 and 14.9 for school A); this file keeps
             the table's rounded values.

  school  A to H
  y       estimated coaching effect, in SAT-V points (scale 200 to 800)
  sigma   standard error of the estimated effect, in points

Built with this R code (readr 2.2.0, tidyverse 2.0.0):

library(tidyverse)

read_table("rats.asc", skip = 3, show_col_types = FALSE) |>
  select(y, n = N) |>
  mutate(experiment = row_number(), .before = 1) |>
  write_csv("rats.csv")

tibble(school = LETTERS[1:8],
       y = c(28, 8, -3, 7, -1, 1, 18, 12),
       sigma = c(15, 10, 16, 11, 9, 11, 10, 18)) |>
  write_csv("schools.csv")
