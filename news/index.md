# Changelog

## gelman.bda (development version)

- Every tutorial now has three voice questions. Exercises after each one
  are renumbered, so answers saved in a browser under the old numbers no
  longer line up.
- Prompts state the goal in plain words, without function names, column
  names, or rounding instructions. Knowledge drops are at most two
  sentences.

## gelman.bda 0.1.0

- Completed all remaining tutorials (Chapters 4 and 6–23) so the package
  now provides 23 tutorials, one for every chapter of *Bayesian Data
  Analysis*: *Asymptotics and Connections to Non-Bayesian Approaches*
  (`asymptotics`), *Model Checking* (`model-checking`), *Evaluating,
  Comparing, and Expanding Models* (`evaluating-models`), *Modeling
  Accounting for Data Collection* (`data-collection`), *Decision
  Analysis* (`decision-analysis`), *Introduction to Bayesian
  Computation* (`bayesian-computation`), *Basics of Markov Chain
  Simulation* (`markov-chain-simulation`), *Computationally Efficient
  Markov Chain Simulation* (`efficient-mcmc`), *Modal and Distributional
  Approximations* (`modal-approximations`), *Introduction to Regression
  Models* (`regression-models`), *Hierarchical Linear Models*
  (`hierarchical-linear-models`), *Generalized Linear Models*
  (`generalized-linear-models`), *Models for Robust Inference*
  (`robust-inference`), *Models for Missing Data* (`missing-data`),
  *Parametric Nonlinear Models* (`nonlinear-models`), *Basis Function
  Models* (`basis-function-models`), *Gaussian Process Models*
  (`gaussian-processes`), *Finite Mixture Models*
  (`finite-mixture-models`), and *Dirichlet Process Models*
  (`dirichlet-process-models`).

- Added the tutorial for Chapter 5, *Hierarchical Models*
  (`hierarchical- models`), which ships the shared `rats.csv` and
  `schools.csv` data files.

- Added the tutorial for Chapter 2, *Single-Parameter Models*
  (`single- parameter-models`), which ships the book’s Table 2.2 of
  airline accidents.

- Added the tutorial for Chapter 3, *Introduction to Multiparameter
  Models* (`multiparameter-models`), which ships the shared `light.csv`
  (Newcomb) and `bioassay.csv` data files.

- Added the tutorial for Chapter 1, *Probability and Inference*
  (`probability- and-inference`), the package’s reference tutorial,
  which ships the book’s football point-spread data in its `data/`.

- First version: the package, its tests, and its project guide, with one
  tutorial planned for each chapter of *Bayesian Data Analysis*.
