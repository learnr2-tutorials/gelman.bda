probability-and-inference tutorial data

football.csv  Point spreads and final scores of 2,240 professional (NFL)
              football games, 224 in each of ten seasons: 1981, 1983-1986,
              and 1988-1992. Converted from football.asc on the book's web
              site:

                https://sites.stat.columbia.edu/gelman/book/data/football.asc

              (downloaded December 2026). Chapter 1 of Bayesian Data
              Analysis, 3rd edition (Section 1.6, pages 13-16), uses only
              the 672 games of 1981, 1983, and 1984. The file strings the
              seasons together in order, 224 games each, so the season
              column is added from the row order. Every other value is as
              the file has it. The two name columns are renamed from
              favorite.name and underdog.name.

  season         season of the game
  home           1 if the favorite played at home, 0 if not (checked
                 against 1981 week 1 results, since the file does not say)
  favorite       points scored by the favorite
  underdog       points scored by the underdog
  spread         the point spread, in points (0 means no favorite; the
                 book says the labels were then assigned at random)
  favorite_name  the favorite's abbreviation
  underdog_name  the underdog's abbreviation
  week           week of the season

spelling.csv  The book's spelling-correction example (Section 1.4, page 10;
              PDF page 20) for the typed string "radom", with its exact
              numbers. The book credits both columns to researchers at
              Google.

  word        the word the writer may have meant to type
  prior       the word's relative frequency, the prior probability p(theta)
  likelihood  the probability of typing "radom" when meaning this word,
              p("radom" | theta)

Built with this R code (readr 2.2.0, tidyverse 2.0.0):

library(tidyverse)

read_table("football.asc", skip = 7, show_col_types = FALSE) |>
  rename(favorite_name = favorite.name, underdog_name = underdog.name) |>
  mutate(season = rep(c(1981, 1983:1986, 1988:1992), each = 224),
         .before = 1) |>
  write_csv("football.csv")

tibble(word = c("random", "radon", "radom"),
       prior = c(7.60e-5, 6.05e-6, 3.12e-7),
       likelihood = c(0.00193, 0.000143, 0.975)) |>
  write_csv("spelling.csv")
