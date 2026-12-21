# Tutorials for Bayesian Data Analysis

The gelman.bda package provides interactive tutorials on Bayesian
inference: single- and multiparameter models, hierarchical models, model
checking and comparison, decision analysis, Markov chain simulation,
regression and generalized linear models, robust and missing-data
models, and nonparametric models.

## Details

A collection of interactive tutorials, one per chapter, accompanying
*Bayesian Data Analysis* by Andrew Gelman, John B. Carlin, Hal S. Stern,
David B. Dunson, Aki Vehtari, and Donald B. Rubin. Tutorials are built
with the learnr2 package: Quarto documents rendered to static web pages.
Students do the work in their own `analysis.qmd`, using AI, and submit
evidence of each step.

## Tutorials

- **Probability and Inference** (probability-and-inference): Chapter 1 —
  Bayes' rule, prior sensitivity, football point spreads, a normal model
  checked on new data

- **Single-Parameter Models** (single-parameter-models): Chapter 2 —
  beta-binomial posterior draws and intervals, transformations by
  simulation, grid approximation, prior sensitivity, gamma-Poisson model
  with exposure, posterior predictive draws

- **Introduction to Multiparameter Models** (multiparameter-models):
  Chapter 3 — nuisance parameters, the normal model with unknown mean
  and variance, posterior predictive draws, grid approximation for
  logistic regression, the LD50

- **Asymptotics and Connections to Non-Bayesian Approaches**
  (asymptotics): Chapter 4 — quadratic normal approximation at the
  posterior mode, Fisher information, delta-method breakdown on LD50,
  boundary collapse, frequentist coverage of Wald and beta posterior
  binomial intervals

- **Hierarchical Models** (hierarchical-models): Chapter 5 — rat tumors,
  beta-binomial hyperparameters on a grid, shrinkage; eight schools,
  posterior of tau, partial pooling, probability each school is best

- **Model Checking** (model-checking): Chapter 6 — posterior predictive
  replications, test quantities and p-values, realized
  parameter-dependent discrepancies, binary switch-count checks,
  checking the eight-schools hierarchical model, hyperprior sensitivity

- **Evaluating, Comparing, and Expanding Models** (evaluating-models):
  Chapter 7 — log pointwise predictive density, AIC, DIC, WAIC,
  leave-one-out cross-validation for presidential elections and the
  eight schools, Bayes factor sensitivity to diffuse prior scale

- **Modeling Accounting for Data Collection** (data-collection): Chapter
  8 — ignorability, stratified polling, poststratification, variance
  reduction, pre-treatment covariate imbalance, post-treatment
  conditioning bias

- **Decision Analysis** (decision-analysis): Chapter 9 — expected
  utility, multistage decision trees, expected value of sample
  information, medical screening, hierarchical decision analysis for
  home radon

- **Introduction to Bayesian Computation** (bayesian-computation):
  Chapter 10 — grid quadrature, rejection sampling, importance sampling
  and effective sample size, Monte Carlo standard error, fake-data
  quantile calibration

- **Basics of Markov Chain Simulation** (markov-chain-simulation):
  Chapter 11 — Gibbs sampling, random-walk Metropolis, overdispersed
  chains, split R-hat and effective sample size, hierarchical normal
  Gibbs sampler for blood coagulation

- **Computationally Efficient Markov Chain Simulation**
  (efficient-mcmc): Chapter 12 — Neal's funnel, centered and
  non-centered parameterizations, Metropolis jumping scales, leapfrog
  Hamiltonian Monte Carlo in R, effective sample size under correlation

- **Modal and Distributional Approximations** (modal-approximations):
  Chapter 13 — joint-mode pathology, EM algorithm, boundary-avoiding
  gamma priors, Laplace approximation, coordinate-ascent mean-field
  variational inference

- **Introduction to Regression Models** (regression-models): Chapter 14
  — Bayesian linear regression, incumbency advantage in U.S. House
  elections, parameter versus predictive uncertainty, posterior
  predictive residual checks, Gibbs sampling for unequal variances,
  out-of-sample 1990 election forecasts

- **Hierarchical Linear Models** (hierarchical-linear-models): Chapter
  15 — varying county intercepts, group-level predictors, intraclass
  correlation, normal priors as extra data, parameter-expanded Gibbs
  sampling, Bayesian ANOVA batch shrinkage

- **Generalized Linear Models** (generalized-linear-models): Chapter 16
  — binomial logistic regression, average predictive comparisons vs. the
  divide-by-4 rule, separation and weakly informative Cauchy(0, 2.5)
  priors, offset Poisson model checking, overdispersed negative binomial
  regression

- **Models for Robust Inference** (robust-inference): Chapter 17 —
  Student-t scale mixtures of normals, importance-weight collapse vs
  Gibbs-Metropolis sampling on Newcomb's measurements,
  parameter-expanded Student-t priors and sensitivity to degrees of
  freedom in the eight schools

- **Models for Missing Data** (missing-data): Chapter 18 — MCAR, MAR,
  and MNAR mechanisms, EM and data augmentation for multinomial counts,
  nonignorable sensitivity, multiple imputation, Rubin's rules

- **Parametric Nonlinear Models** (nonlinear-models): Chapter 19 —
  four-parameter logistic calibration, heteroscedastic normal noise,
  joint Bayesian assay inference, physical geometry model for golf
  putting, posterior predictive checks

- **Basis Function Models** (basis-function-models): Chapter 20 — cubic
  B-splines, hierarchical first-difference smoothing priors, boundary
  extrapolation, monotone integrated splines, Metropolis sampling around
  the mode, leave-one-out predictive checks

- **Gaussian Process Models** (gaussian-processes): Chapter 21 —
  periodic covariance kernels, Cholesky marginal likelihood, additive
  seasonal and holiday decomposition of U.S. birthdates; Newton-Raphson
  and Laplace approximation for latent Gaussian process binomial
  regression on golf putting

- **Finite Mixture Models** (finite-mixture-models): Chapter 22 —
  latent-indicator Gibbs sampling, label switching and positivity
  constraints, posterior predictive checks on schizophrenic reaction
  times, over-fitted Gaussian mixtures and sparse Dirichlet priors on
  galaxy velocities

- **Dirichlet Process Models** (dirichlet-process-models): Chapter 23 —
  Bayesian histograms, Dirichlet process posteriors, stick-breaking
  priors, Polya urns, blocked Gibbs sampling for truncated Dirichlet
  process Gaussian mixtures

## Running Tutorials

To run a tutorial, use:
`learnr2::run_tutorial(name = "tutorial_name", package = "gelman.bda")`

## See also

Useful links:

- <https://learnr2-tutorials.github.io/gelman.bda/>

- <https://github.com/learnr2-tutorials/gelman.bda>

- Report bugs at
  <https://github.com/learnr2-tutorials/gelman.bda/issues>

## Author

**Maintainer**: David Kane <dave.kane@gmail.com>
([ORCID](https://orcid.org/0000-0002-6660-3934)) \[copyright holder\]

Authors:

- David Kane <dave.kane@gmail.com>
  ([ORCID](https://orcid.org/0000-0002-6660-3934)) \[copyright holder\]
