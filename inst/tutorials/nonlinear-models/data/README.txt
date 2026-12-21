nonlinear-models tutorial data

golf.csv is shared: basis-function-models and gaussian-processes copy it in.

dilution.csv  96-well ELISA serial dilution plate for cockroach allergens
              (10 unknown samples at 4 dilutions in duplicate, plus 16
              calibration standards with top concentration 0.64), Section 19.1
              (pages 471-476; PDF pages 481-486) of Bayesian Data Analysis,
              3rd edition, from Gelman, Chew, and Shnaidman (2004). Converted
              from https://sites.stat.columbia.edu/gelman/book/data/dilution.dat
              (downloaded December 2026).

  sample      Unknown 1..Unknown 10, or Standard
  dilution    dilution factor (1, 1/3, 1/9, 1/27 for unknowns; 1 to 1/64 and 0
              for standards)
  known_conc  known concentration (0.64 * dilution) for Standard, NA for unknowns
  y           optical density reading

golf.csv      Professional golfers' putting attempts and successes by distance
              (2 to 20 feet), Table 19.1 (page 486; PDF page 496) of Bayesian
              Data Analysis, 3rd edition, from Berry (1996) and Gelman and
              Nolan (2002). Converted from
              https://sites.stat.columbia.edu/gelman/book/data/golf.dat
              (downloaded December 2026).

  distance  length of putt in feet (2 to 20)
  n         number of attempts
  y         number of successful putts
