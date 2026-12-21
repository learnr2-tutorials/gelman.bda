regression-models tutorial data

congress.csv  Two-party vote shares and incumbency in all 435 U.S. House
              districts for 1986, 1988, and 1990, analyzed in Section 14.3
              (pages 360-368; PDF pages 370-378) of Bayesian Data Analysis,
              3rd edition, from Gelman and King (1990). Built from 1986.asc,
              1988.asc, and 1990.asc on
              https://sites.stat.columbia.edu/gelman/book/data/incumbency/
              (downloaded December 2026). All 435 districts are kept.

  state                       ICPSR state code
  district                    congressional district number
  inc_1986, inc_1988, inc_1990  1 = Democratic incumbent, 0 = open seat,
                                -1 = Republican incumbent (-9 if missing)
  dem_share_1986..1990        Democratic share of two-party vote (NA if missing)
  contested_1986..1990        TRUE if both major parties received positive votes
