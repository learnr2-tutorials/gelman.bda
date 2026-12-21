gaussian-processes tutorial data

births_daily.csv  Daily U.S. live births aggregated across 1969-1988 for each
                  of the 366 calendar dates (including Feb 29), Section 21.2
                  (pages 505-508; PDF pages 515-518) of Bayesian Data Analysis,
                  3rd edition. Built from National Vital Statistics System
                  counts in avehtari/casestudies (Birthdays/data/births_usa_1969.csv,
                  downloaded December 2026).

  day_of_year   1 to 366 (60 is Feb 29; 61 is Mar 1 in every year)
  month         calendar month (1 to 12)
  day           day of month (1 to 31)
  years         number of years observed (5 leap years for Feb 29, 20 for others)
  total_births  total U.S. births on that calendar date, 1969-1988
  mean_births   mean daily U.S. births on that calendar date
