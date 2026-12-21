evaluating-models tutorial data

elections.csv  Douglas Hibbs's 'bread and peace' dataset of U.S. presidential
               elections, 1952-2012, analyzed in Section 7.1 of Bayesian Data
               Analysis, 3rd edition (pages 165-169; PDF pages 175-179).
               Converted from hibbs.dat in avehtari/ROS-Examples
               (ElectionsEconomy/data/hibbs.dat, downloaded December 2026).
               Section 7.1 fits 1952-2008 (15 elections) and evaluates 2012
               out of sample; all 16 rows are kept.

  year                 election year (1952 to 2012, every 4 years)
  growth               weighted average growth in real disposable personal
                       income per capita (%) over the term
  vote                 incumbent party's share (%) of the two-party popular vote
  inc_party_candidate  incumbent party's candidate
  other_candidate      challenger party's candidate
