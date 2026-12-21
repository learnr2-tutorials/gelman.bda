
<!-- README.md is generated from README.Rmd. Edit ONLY this file if you need to make a change in README.md. But, after you edit it, you run `rmarkdown::render("README.Rmd")` in order to create the new README.md, which is the thing which is actually used. -->

# Bayesian Data Analysis Tutorials

<!-- badges: start -->

[![R build
status](https://github.com/learnr2-tutorials/gelman.bda/workflows/R-CMD-check/badge.svg)](https://github.com/learnr2-tutorials/gelman.bda/actions)
<!-- badges: end -->

Package website: <https://learnr2-tutorials.github.io/gelman.bda/>

## About this package

**gelman.bda** is a collection of tutorials, one per chapter,
accompanying [*Bayesian Data
Analysis*](https://sites.stat.columbia.edu/gelman/book/) (3rd edition,
2013) by Andrew Gelman, John B. Carlin, Hal S. Stern, David B. Dunson,
Aki Vehtari, and Donald B. Rubin. Students work through each chapter’s
ideas in R, using AI to build an analysis in their own Quarto document.
Built with **[learnr2](https://github.com/PPBDS/learnr2)**: each
tutorial is a Quarto document rendered to a static web page.

The book’s text is not openly licensed, so the tutorials restate its
ideas in their own words and copy no text, code, or figures from it. The
whole package is MIT licensed.

## Installation

Install the development version from [GitHub](https://github.com/) with:

``` r
remotes::install_github("learnr2-tutorials/gelman.bda", dependencies = TRUE)
```

This also installs **learnr2** from CRAN and every package the tutorials
use. Rendering a tutorial requires the [Quarto
CLI](https://quarto.org/docs/get-started/). The tutorials assume
students have done the tutorials of
[**ismay.moderndive**](https://github.com/learnr2-tutorials/ismay.moderndive)
and [**think.stats**](https://github.com/learnr2-tutorials/think.stats),
or the equivalent, together with calculus and probability at the level
the book’s first chapter assumes.

## Suggested paths

The book suggests no particular path. Its chapters build on each other,
so the tutorials are best done in order. There is one tutorial per
chapter.

## Tutorials

The recommended way to launch tutorials is with the [R Tutorials
extension for VS
Code](https://open-vsx.org/extension/PPBDS/vscode-r-tutorials), which
lists every installed tutorial and lets you start one with a click.

As a backup, you can launch a tutorial from the R console with
`learnr2::run_tutorial()`, providing the short name of the tutorial and
the package name.

    learnr2::run_tutorial(name = "probability-and-inference",
                         package = "gelman.bda")

- *Probability and Inference* (“probability-and-inference”). Chapter 1:
  Bayes’ rule on the book’s hemophilia and “radom” spelling examples,
  ending with how much the context must favor “random” before it beats
  “radom” (2.08 times as common). Then probabilities from NFL point
  spreads with the book’s normal model, which, tested on the seven later
  seasons it never saw, underpredicts wins for favorites of 3 to 10
  points at every spread. <!-- 1 -->
- *Single-Parameter Models* (“single-parameter-models”). Chapter 2: the
  beta-binomial model for the share of girls born after placenta previa,
  with posterior draws, intervals, the sex ratio by simulation, a grid
  posterior for a nonconjugate prior, and prior sensitivity, showing
  that a prior centered at 48.5% must count as much as 553 births before
  the 95% interval reaches it. Then the gamma-Poisson model with
  exposure for worldwide fatal airline accidents, 1976–1985, showing
  that miles flown doubled while accidents did not, so a constant rate
  per mile overpredicts later years and 1986. <!-- 2 -->
- *Introduction to Multiparameter Models* (“multiparameter-models”).
  Chapter 3: draws from the joint posterior of a normal mean and
  variance for Newcomb’s speed of light measurements, showing that
  dropping the two low outliers narrows the posterior but leaves the
  true value far outside it; then a grid posterior for a logistic
  bioassay model, showing that the dose that kills half the animals is
  pinned down far more tightly than either parameter. <!-- 3 -->
- *Asymptotics and Connections to Non-Bayesian Approaches*
  (“asymptotics”). Chapter 4: quadratic normal approximation around the
  posterior mode for the bioassay model, showing how small samples skew
  the exact upper tail and pull the LD50 ratio past the delta-method
  interval; then frequentist coverage of nominal 95% binomial intervals
  at n = 20, showing that Wald coverage plunges below 20% near the
  boundaries while the Jeffreys Beta(0.5, 0.5) posterior interval tracks
  95% throughout. <!-- 4 -->
- *Hierarchical Models* (“hierarchical-models”). Chapter 5: the
  beta-binomial model for 71 rat tumor experiments, with the
  hyperparameters’ posterior computed on a grid, ending with every raw
  tumor rate pulled toward the population mean of 14.4%, the small
  experiments the farthest. Then the normal hierarchical model for the
  eight schools, ending with School A’s chance of having the best
  coaching program: 25% under partial pooling, against 55% with no
  pooling and 12.5% with complete pooling. <!-- 5 -->
- *Model Checking* (“model-checking”). Chapter 6: posterior predictive
  replications for Newcomb’s speed of light measurements, showing that
  all 2,000 normal replications miss the -44 outlier while the sample
  mean is blind to non-normality (p = 0.506) and the middle 80% is
  consistent with symmetry (p = 0.206), plus a switch-count check that
  catches clustering in 20 binary trials (p = 0.027). Then posterior
  predictive checks and hyperprior sensitivity for the eight-schools
  hierarchical model, where all four summary statistics sit between p =
  0.184 and p = 0.787 and nearly half of replications match or exceed
  School A’s 28-point estimate. <!-- 6 -->
- *Evaluating, Comparing, and Expanding Models* (“evaluating-models”).
  Chapter 7: predictive accuracy and 15-fold cross-validation for
  Hibbs’s presidential election regression (1952–2008, with 2012 held
  out), showing that in-sample lppd is optimistic by 2.90 log-density
  units, closely tracked by WAIC, with the wartime elections of 1952 and
  1968 driving more than half the overfitting penalty. Then DIC, WAIC,
  leave-one-school-out cross-validation, and Bayes-factor prior
  sensitivity across the three eight-schools models, reproducing Table
  7.1: no pooling fits best at plug-in (deviance 54.6) but worst on WAIC
  (68.2), while partial pooling uses 1.31 WAIC effective parameters to
  match complete pooling (61.9 vs. 61.1). <!-- 7 -->
- *Modeling Accounting for Data Collection* (“data-collection”). Chapter
  8: stratified Dirichlet-multinomial inference and Census
  poststratification for the 1988 CBS News poll across 16
  regional-density strata, showing that equal stratum weights understate
  Bush’s national lead by 2.6 percentage points (7.2% vs. 9.8%) while
  conditioning on the strata reduces posterior variance below an
  unstratified poll. Then Bayesian regression adjustment in a 50-cow
  dietary experiment with pre-treatment imbalance, showing that
  conditioning on baseline weight and lactation cuts median residual
  noise from 9.53 to 8.21 lbs/day and tightens the additive slope
  interval by 6.5 lbs/day, while warning against conditioning on
  post-treatment feed intake. <!-- 8 -->
- *Decision Analysis* (“decision-analysis”). Chapter 9: multistage
  medical screening and the expected value of sample information for a
  lung tumor bronchoscopy, showing that information helps only near the
  9.0% treatment cutoff (adding at most 0.62 quality-adjusted months)
  and reduces expected survival at every prior probability under a 5%
  test mortality risk. Then hierarchical decision analysis for home
  radon across 85 Minnesota counties, showing that acting on a single
  noisy canister reading without shrinkage over-remediates low-uranium
  counties and raises expected loss above not testing at all, while
  selective testing pays off in the 31 counties near the 4 pCi/L EPA
  cutoff. <!-- 9 -->
- *Introduction to Bayesian Computation* (“bayesian-computation”).
  Chapter 10: deterministic grid quadrature, rejection sampling, and
  importance sampling for the bioassay posterior, showing that Gaussian
  proposal weights spike to 108 times uniform in the upper-right tail
  (effective sample size 2,814 of 10,000) while a bivariate t_4 proposal
  caps weights at 6 times uniform, enables exact rejection sampling, and
  lifts effective sample size to 6,616. Then Monte Carlo standard error
  and conditional rare-event probabilities on the eight schools, ending
  with fake-data quantile calibration across 500 replications, where a
  U-shaped quantile histogram exposes an un-squared tau precision bug
  (18.6% coverage on 50% intervals) despite a 0.75 correlation of point
  estimates with the truth. <!-- 10 -->
- *Basics of Markov Chain Simulation* (“markov-chain-simulation”).
  Chapter 11: Gibbs sampling and random-walk Metropolis from four
  overdispersed chains on a correlated bivariate normal, with split
  R-hat by hand and in **posterior**, showing that a tiny jump scale
  hides non-convergence behind a 96.4% acceptance rate and a calm
  single-chain trace until four chains expose split R-hat of 3.32, while
  spherical Metropolis peaks near 40.3% acceptance (263 effective draws)
  and Gibbs reaches 876 effective draws without tuning. Then Section
  11.6’s conditional-conjugate Gibbs sampler for blood coagulation times
  across four diets, showing that four diets leave the between-diet
  standard deviation wide (median 5.03 s, 95% interval 1.99 to 27.80 s)
  yet partial pooling shifts the diet medians by only 0.10 to 0.24
  seconds toward 64.0 s because between-diet differences clearly exceed
  within-diet noise. <!-- 11 -->
- *Computationally Efficient Markov Chain Simulation*
  (“efficient-mcmc”). Chapter 12: centered versus non-centered
  Gibbs-Metropolis samplers for the eight schools, showing that centered
  chains stall at the lip of Neal’s funnel and miss half the posterior
  mass below tau = 0.5 while non-centered auxiliary variables lift bulk
  ESS 5.5-fold and recover the exact marginal posterior down to zero.
  Then a plain-R leapfrog Hamiltonian Monte Carlo sampler tested against
  tuned random-walk Metropolis on the eight schools and across
  10-dimensional correlated normals, where HMC exceeds the 1,200
  raw-draw benchmark via negative autocorrelation while Metropolis
  collapses from 41.1 effective draws to 1.52 at rho = 0.9. <!-- 12 -->
- *Modal and Distributional Approximations* (“modal-approximations”).
  Chapter 13: joint-mode divergence and the EM algorithm on the eight
  schools, showing that a flat prior sends EM to complete pooling (tau
  = 0) while a boundary-avoiding Gamma(2, 0.1) prior keeps the marginal
  mode at 5.12 points beside the exact median of 5.24. Then Laplace and
  coordinate-ascent mean-field variational approximations on the
  bioassay and eight-schools models, showing that mean-field variational
  inference rises monotonically in the ELBO and matches school means
  within 0.3 points while shrinking posterior standard deviations by 21%
  to 27%. <!-- 13 -->
- *Introduction to Regression Models* (“regression-models”). Chapter 14:
  exact conjugate posterior draws for U.S. House elections in 1986–1988,
  showing that running an incumbent adds 7.9 percentage points to a
  party’s vote share while district-level predictive noise (27-point 95%
  bands) dwarfs uncertainty in the regression line (6 points). Then
  posterior predictive residual checks and a two-variance Gibbs sampler,
  showing that open seats are nearly twice as volatile as incumbent
  races (residual SD 0.112 vs. 0.064), so separate variances widen 1990
  open-seat 95% predictive intervals from 27 to 48 percentage points and
  lift out-of-sample coverage from 84.6% to 92.3%. <!-- 14 -->
- *Hierarchical Linear Models* (“hierarchical-linear-models”). Chapter
  15: varying-intercept regressions and group-level predictors for
  indoor radon across 85 Minnesota counties, showing that partial
  pooling tames 1-to-3-home counties and county soil uranium explains
  76.4% of between-county variance while cutting single-home 95%
  intervals from 2.97 to 0.68 log pCi/L. Then Section 15.6’s Bayesian
  ANOVA batching of linear main effects versus quadratic and interaction
  terms on 16 collinear chemical conversion runs, cutting the
  temperature-by-contact 95% width from 144 to 16.4 percentage points
  and shrinking predictive uncertainty at 1250 degrees C more than
  fourfold. <!-- 15 -->
- *Generalized Linear Models* (“generalized-linear-models”). Chapter 16:
  binomial logistic regression on a 1,729-respondent cancer survey,
  showing that solid reading (+21.9 percentage points) and newspapers
  (+14.0 points) lift good cancer knowledge more than twice as much as
  lectures (+9.2) or radio (+6.6) while the divide-by-4 shortcut
  overstates each shift by 1.1 to 2.6 points, and showing how a
  Cauchy(0, 2.5) prior stabilizes a separated 0-for-12 subgroup where
  maximum likelihood drifts to -19.30 (SE 4,438.63). Then offset Poisson
  versus overdispersed negative binomial regression across 32 fabric
  rolls, where standardized Poisson residuals have variance 2.19 (p =
  0.0003) and miss 4 of 32 rolls at 95%, while negative binomial
  intervals widen with roll length (phi median 7.44, CV 37%) to cover
  every roll. <!-- 16 -->
- *Models for Robust Inference* (“robust-inference”). Chapter 17: a
  Student-t scale-mixture Gibbs-Metropolis sampler for all 66 of
  Newcomb’s speed-of-light measurements, giving the -44 and -2
  observations latent variances more than 120 and 20 times a typical
  row’s, shifting the posterior median of the mean from 26.2 to 27.4,
  and cutting its 95% interval in half without deleting data by hand.
  Then Student-t population priors across Cauchy, t4, t10, and normal
  for the eight schools, showing that all four place School A near 10
  points because its sampling error of 15 already absorbs +28, whereas
  when School A reaches 80, Cauchy leaves it at 74.1 against the normal
  model’s 60.1 and trims the other seven schools’ 95% intervals by 9.3
  points. <!-- 17 -->
- *Models for Missing Data* (“missing-data”). Chapter 18: EM and data
  augmentation for the 1990 Slovenian independence plebiscite poll,
  showing that complete-case deletion (92.8%) exceeds even the 90.5%
  all-Yes ceiling, whereas conditioning on secession under MAR centers
  the posterior at 88.2% beside the 88.5% actual vote and nonignorable
  tilts shift it down to 78.7%. Then multiple imputation and Rubin’s
  rules across 804 New York municipalities under MAR nonresponse,
  showing that deterministic single imputation fixes selection bias but
  covers the true census mean only 76.5% of the time, while M = 10
  Bayesian imputations restore 94.5% coverage. <!-- 18 -->
- *Parametric Nonlinear Models* (“nonlinear-models”). Chapter 19:
  four-parameter logistic calibration of a 96-well cockroach-allergen
  serial dilution assay, showing that naive curve inversion fails on a
  below-background 1/27 well and blows its partner up tenfold to 0.0398
  while joint Bayesian calibration pins Unknown 8 to \[0.0043, 0.0081\].
  Then Gelman and Nolan’s one-parameter physical angle model (sigma =
  1.53 degrees) for 5,988 professional golf putts, beating two-parameter
  logistic regression by 97.5 log-likelihood units and cutting squared
  standardized residuals from 259 to 62.4. <!-- 19 -->
- *Basis Function Models* (“basis-function-models”). Chapter 20: cubic
  B-splines with a hierarchical first-difference smoothing prior for
  Finnish drowning deaths, 1980–2013, showing that unpenalized splines
  chase warm-summer spikes and explode past the boundary while shrinkage
  tracks a drop from 257 to 163 deaths per year. Then monotone
  integrated B-splines for professional golf putting, eliminating upward
  bends that appear in 81% of unconstrained spline draws and improving
  leave-one-distance-out log predictive density by 4.15 units.
  <!-- 20 -->
- *Gaussian Process Models* (“gaussian-processes”). Chapter 21: additive
  periodic Gaussian process regression on 366 daily U.S. birth records
  from 1969–1988, showing that summing a smooth seasonal kernel and a
  sharp calendar kernel separates the +7.2% mid-September seasonal peak
  from -12% to -17% holiday delivery drops on July 4, New Year’s Day,
  and Christmas. Then Laplace-approximated latent Gaussian process
  logistic regression for golf putting, matching both 93% at 2 feet and
  16% at 20 feet without a cup-geometry formula while ballooning its 95%
  credible band ninefold beyond 20 feet where data end. <!-- 21 -->
- *Finite Mixture Models* (“finite-mixture-models”). Chapter 22:
  latent-indicator Gibbs sampling for schizophrenic log reaction times,
  showing how swapped starting means blur symmetric mixture components
  until a positivity constraint tau \> 0 pins down the 2.34-fold
  attentional delay, and how a single shared delay rate misses both the
  steadiest (0.111) and most erratic (0.593) patients across all 1,000
  posterior predictive replications. Then an over-fitted H = 6 Gaussian
  mixture for 82 Corona Borealis galaxy velocities, showing that a
  diffuse Dirichlet(2) prior splits weight across all 6 components while
  a sparse Dirichlet(0.1) prior zeroes out components 5 and 6 so 3 to 4
  active velocity clusters suffice. <!-- 22 -->
- *Dirichlet Process Models* (“dirichlet-process-models”). Chapter 23:
  conjugate Bayesian histograms and Sethuraman’s stick-breaking
  construction for 82 Corona Borealis galaxy velocities, showing that
  every Dirichlet process draw is a discrete step function putting mean
  weight 1/(1 + α) on its first atom and shrinking from empirical spikes
  toward the normal baseline as α grows. Then a blocked Gibbs sampler
  for a truncated stick-breaking Gaussian mixture (H = 20), resolving
  all three galaxy modes smoothly with a median of 5 occupied clusters
  and isolating Newcomb’s -44 and -2 ns speed-of-light outliers into a
  secondary cluster while shifting the main cluster center from 26.2 to
  27.8 ns. <!-- 23 -->
