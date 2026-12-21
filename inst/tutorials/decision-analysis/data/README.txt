decision-analysis tutorial data

This file is shared: hierarchical-linear-models copies it in at render.

radon.csv  Home radon measurements in 919 Minnesota residences across 85
           counties, paired with county-level soil uranium, used in Section 9.4
           and Chapter 15 of Bayesian Data Analysis, 3rd edition, and Gelman
           and Hill (2007). Built from srrs2.dat (EPA/State Residential Radon
           Survey) and cty.dat in stan-dev/example-models (ARM/Ch.12,
           downloaded December 2026), keeping Minnesota homes with floor 0
           (basement) or 1 (first floor) and replacing zero activity readings
           with 0.1 pCi/L before taking natural logs, following Gelman and Hill.

  county       Minnesota county name (85 counties)
  floor        0 = basement measurement, 1 = first-floor measurement
  activity     measured radon concentration in picocuries per liter (pCi/L)
  log_radon    log(max(activity, 0.1))
  log_uranium  natural log of county soil uranium in parts per million
