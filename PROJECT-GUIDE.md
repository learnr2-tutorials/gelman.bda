# Project guide: gelman.bda

`gelman.bda` is a learnr2 tutorial package with one tutorial per chapter
of *Bayesian Data Analysis* (3rd edition, 2013), covering Bayesian
inference: single- and multiparameter models, hierarchical models, model
checking and comparison, decision analysis, Markov chain simulation,
regression and generalized linear models, robust and missing-data
models, and nonparametric models.

## Read first: making-tutorials

The rules for every tutorial live in
**[learnr2-tutorials/making-tutorials](https://github.com/learnr2-tutorials/making-tutorials)**
(locally:
[`../making-tutorials/`](https://learnr2-tutorials.github.io/making-tutorials/)):
its
[guide](https://github.com/learnr2-tutorials/making-tutorials/blob/main/guide.md)
and [style
rules](https://github.com/learnr2-tutorials/making-tutorials/blob/main/style.md).
Read them first. They are the default wherever this file is silent.

This file is the package’s `PROJECT-GUIDE.md`, which the guide requires
of every collection (§1, *The project guide*). It says only what is
specific to this package: its source, what the guide leaves to the
project, and the departures. `CLAUDE.md` only imports it. Both are
build-ignored. When a lesson learned here applies to every collection,
fix it in making-tutorials, not here.

## The source

**[*Bayesian Data
Analysis*](https://sites.stat.columbia.edu/gelman/book/)** (3rd edition,
2013) by Andrew Gelman, John B. Carlin, Hal S. Stern, David B. Dunson,
Aki Vehtari, and Donald B. Rubin. The book has no public source files.
Work from its free PDF, which the book’s web site links. Extracted text
(`pdftotext -layout`) is easiest to read and search, but it garbles some
symbols, so check every equation and figure against the PDF itself. The
PDF’s page numbers run 10 ahead of the book’s.

**License: No license stated. The authors offer a free PDF for
non-commercial purposes.**

**The guide’s *restate* rules apply** (§7, *The source’s license*).
Restate each chapter’s points in our own words. Copy no sentences, no
code, and no figures. A short quotation, in quotation marks and
attributed to the book, is fine where the exact wording matters, but use
it rarely. There is no acknowledgment paragraph: the Introduction’s
first sentence links the book and names the chapter, and the Summary
repeats that link. The tests check that every tutorial links the book.

Check every tutorial with
`python3 tools/overlap.py <tutorial.qmd> <chapter.txt>`, where
`<chapter.txt>` is the chapter’s text extracted from the PDF
(`pdftotext -layout -f <first> -l <last> <book.pdf> <chapter.txt>`, with
the PDF pages from the table below). It lists every run of eight or more
words the tutorial shares with the chapter. Every run it marks `COPIED`
must be rewritten. Common technical phrases (“the residual sum of
squares”) are fine, but whole clauses are not.

Each chapter’s tutorial:

| \# | Directory | Chapter | Book pages | PDF pages |
|----|----|----|----|----|
| 1 | `probability-and-inference` | Probability and Inference | 3-28 | 13-38 |
| 2 | `single-parameter-models` | Single-Parameter Models | 29-62 | 39-72 |
| 3 | `multiparameter-models` | Introduction to Multiparameter Models | 63-82 | 73-92 |
| 4 | `asymptotics` | Asymptotics and Connections to Non-Bayesian Approaches | 83-100 | 93-110 |
| 5 | `hierarchical-models` | Hierarchical Models | 101-140 | 111-150 |
| 6 | `model-checking` | Model Checking | 141-164 | 151-174 |
| 7 | `evaluating-models` | Evaluating, Comparing, and Expanding Models | 165-196 | 175-206 |
| 8 | `data-collection` | Modeling Accounting for Data Collection | 197-236 | 207-246 |
| 9 | `decision-analysis` | Decision Analysis | 237-260 | 247-270 |
| 10 | `bayesian-computation` | Introduction to Bayesian Computation | 261-274 | 271-284 |
| 11 | `markov-chain-simulation` | Basics of Markov Chain Simulation | 275-292 | 285-302 |
| 12 | `efficient-mcmc` | Computationally Efficient Markov Chain Simulation | 293-310 | 303-320 |
| 13 | `modal-approximations` | Modal and Distributional Approximations | 311-352 | 321-362 |
| 14 | `regression-models` | Introduction to Regression Models | 353-380 | 363-390 |
| 15 | `hierarchical-linear-models` | Hierarchical Linear Models | 381-404 | 391-414 |
| 16 | `generalized-linear-models` | Generalized Linear Models | 405-434 | 415-444 |
| 17 | `robust-inference` | Models for Robust Inference | 435-448 | 445-458 |
| 18 | `missing-data` | Models for Missing Data | 449-470 | 459-480 |
| 19 | `nonlinear-models` | Parametric Nonlinear Models | 471-486 | 481-496 |
| 20 | `basis-function-models` | Basis Function Models | 487-500 | 497-510 |
| 21 | `gaussian-processes` | Gaussian Process Models | 501-518 | 511-528 |
| 22 | `finite-mixture-models` | Finite Mixture Models | 519-544 | 529-554 |
| 23 | `dirichlet-process-models` | Dirichlet Process Models | 545-570 | 555-580 |

## What this package sets

- **Reference tutorial:** `inst/tutorials/probability-and-inference/`.
  Copy its patterns.
- **Students arrive** having done the tutorials of
  [**ismay.moderndive**](https://github.com/learnr2-tutorials/ismay.moderndive)
  and
  [**think.stats**](https://github.com/learnr2-tutorials/think.stats),
  or the equivalent, together with calculus and probability at the level
  the book’s first chapter assumes.
- **Computation is base R and the tidyverse.** Exact draws from
  conjugate posteriors ([`rbeta()`](https://rdrr.io/r/stats/Beta.html),
  [`rgamma()`](https://rdrr.io/r/stats/GammaDist.html),
  [`rnorm()`](https://rdrr.io/r/stats/Normal.html)), grid approximation,
  posterior predictive simulation, importance sampling, and Gibbs and
  Metropolis samplers written in R. **posterior** may summarize draws
  (R-hat, effective sample size).
- **No Stan at render.** Compiling a Stan model takes minutes, too long
  for a render. Where the book uses Stan (Chapter 12’s Hamiltonian Monte
  Carlo, the appendix), the tutorial writes a small sampler in R, and
  may show Stan code we wrote ourselves in an unevaluated block.
- **Data.** The book’s examples use small published datasets (the eight
  schools, the rat tumors, the bioassay, Newcomb’s speed of light, the
  football point spreads, the radon survey). Their numbers are facts, so
  a tutorial saves them in `data/` as a CSV, recording in
  `data/README.txt` where each came from (a table in the book, with its
  page, or a file on the book’s web site), and shares the file under
  *Shared data* when a later chapter uses it again.
- **Notation** follows the book: $`\theta`$ for parameters, $`y`$ for
  data, $`p(\theta \mid y)`$ for the posterior, $`\tilde{y}`$ for
  predictions.
- **Posterior summaries** are medians and central 50% and 95% intervals
  of the simulation draws, rounded as the style rules ask.
- **Random numbers.** Set a seed in every answer chunk that simulates or
  samples, and give the seed in the prompt, so that results can be
  compared. Use the seed the book shows, if any; otherwise 1.
- **Shared data.** A file that several tutorials use ships once, in the
  `data/` of the first tutorial that uses it; a later tutorial downloads
  it from there and copies it in at render, as `think.stats` does (guide
  §6, *Data handling*).
- **The book’s exercises** are not ours (guide §7, *Not its exercises*).

## Patterns from the reference tutorial

- **Book link.** The Introduction’s first sentence: “This tutorial
  covers Chapter N: Title from [*Bayesian Data
  Analysis*](https://sites.stat.columbia.edu/gelman/book/), third
  edition, by Andrew Gelman, John B. Carlin, Hal S. Stern, David B.
  Dunson, Aki Vehtari, and Donald B. Rubin.” The chapter is named, not
  linked. The Summary repeats it in the past tense. There is no
  acknowledgment paragraph.
- **Book data as CSV.** A table in the book becomes a small CSV with its
  page recorded in `data/README.txt`. A file from the book’s data page
  is converted to CSV, keeping all its rows, with the URL, the download
  date and the conversion code in `data/README.txt`; the exercises
  choose the book’s subset, and the unused rows can serve as an
  out-of-sample check.
- **Shared files so far.** `probability-and-inference/data/football.csv`
  (2,240 games, ten seasons, with a `season` column). A later tutorial
  copies it in (see *Shared data*).
  `multiparameter-models/data/light.csv` (Newcomb’s 66 measurements,
  column `deviation`) and `multiparameter-models/data/bioassay.csv`
  (`dose`, `animals`, `deaths`); `hierarchical-models/data/rats.csv` (71
  experiments, `experiment`, `y`, `n`; row 71 is the current 4/14) and
  `hierarchical-models/data/schools.csv` (`school` A to H, `y`,
  `sigma`). `decision-analysis/data/radon.csv` (919 Minnesota homes
  across 85 counties, shared by Chapter 15);
  `nonlinear-models/data/golf.csv` (19 putting distances, Table 19.1,
  shared by Chapters 20 and 21); and
  `finite-mixture-models/data/galaxies.csv` (82 Corona Borealis galaxy
  velocities, shared by Chapter 23).
- **A model with no data file** is typed in the answer chunk as a
  tibble.
- **Posteriors on a grid** are computed by normalizing over the
  parameter’s values, with `mutate(..., .by = )` when there are several
  models. Normal-model probabilities are written to match the prompt
  (`1 - pnorm(-x, mean = 0, sd = 14)`).
- **Intervals** with
  `reframe(level = c(0.50, 0.95), lower = quantile(...), upper = ...)`.
- **Seeds.** `set.seed(1)` in every chunk with randomness,
  `geom_jitter()` included.
- **Plots.** Title Case titles; captions cite “Bayesian Data Analysis,
  3rd edition, Section N” or the data file’s source.
- **Prior sensitivity** (scaling a prior over a grid and plotting the
  posteriors) makes a good topic ending.

## Discoveries already made

A later tutorial must end its topics on findings not listed here. Add
each tutorial’s findings when it is pushed.

- **Chapter 1.** The context must make “random” 2.08 times as common as
  usual before it beats “radom”. The book’s normal model for point
  spreads, tested on the seven later seasons, underpredicts wins for
  favorites of 3 to 10 points at every spread.

- **Chapter 3.** Newcomb: the normal model’s 50% predictive interval is
  more than twice as wide as the middle half of the data, yet no draw
  reaches -44; dropping the two low outliers halves the 95% interval for
  μ, but the true value, 33.0, stays outside it. Bioassay: β’s 95%
  interval spans a factor of eight, yet the LD50 is pinned between -0.26
  and 0.10 log g/ml.

- **Chapter 2.** Placenta previa: a beta prior centred at 0.485 must
  count as much as 553 births before the 95% interval reaches 0.485.
  Airline accidents (Table 2.2,
  `single-parameter-models/data/airlines.csv`): miles flown nearly
  doubled from 1976 to 1985 while fatal accidents stayed level, so a
  constant rate per mile underpredicts the early years, overpredicts the
  late ones, and gives 1986’s 22 accidents a predictive probability of
  0.033.

- **Chapter 5.** Rats: the population weighs as much as about 17 rats
  (α + β = 16.7) and pulls the current 4/14 to a median of 0.202; every
  raw rate is pulled toward 14.4%, small experiments farthest. Eight
  schools: School A’s chance of the best program is 25.3% hierarchical,
  54.9% no pooling, 12.5% complete pooling; partial pooling lifts G’s
  chance from 16.5% to 20.5% while H’s falls from 17.1% to 14.1%.

- **Chapter 4.** Bioassay Laplace mode: the bivariate normal
  approximation matches the mode (alpha = 0.85, beta = 7.75) yet
  understates the skewed upper-right tail (true 97.5th percentile of
  beta is 16.5 vs normal 15.8) and misses the asymmetric LD50 tail when
  beta approaches zero. Binomial frequentist coverage (n = 20): Wald 95%
  coverage collapses below 20% near theta = 0 and 1 and averages 91% in
  the interior, whereas the Jeffreys Beta(0.5, 0.5) posterior interval
  tracks 95% across all theta in (0, 1).

- **Chapter 6.** Speed of light: all 2,000 normal posterior predictive
  replications exceed Newcomb’s -44 minimum (most extreme -22.3),
  whereas the sufficient statistics y-bar and s^2 give p = 0.506 and
  0.492 and central 80% asymmetry gives p = 0.206, and in 20 clustered
  binary trials with 3 switches independent Bernoulli replications
  average 8.47 switches (lower-tail p = 0.0271). Eight schools: all four
  posterior predictive p-values sit between 0.184 (min) and 0.787 (SD),
  and 48.5% of replications reach or exceed School A’s +28 under partial
  pooling because wide within-school standard errors (sigma = 15 to 18)
  regularly generate large noisy estimates.

- **Chapter 7.** Hibbs elections (1952–2008): raw in-sample lppd (-40.9)
  is optimistic by 2.90 log-density units against exact 15-fold LOO-CV
  (-43.7), closely matched by WAIC (-43.5, p_WAIC2 = 2.69), and the
  Korean and Vietnam War elections of 1952 and 1968 contribute 1.47 of
  that 2.69 penalty. Eight schools (Table 7.1): no pooling wins plug-in
  deviance (54.6) yet finishes worst on DIC (70.7) and WAIC (68.2),
  hierarchical partial pooling compresses 10 parameters to p_WAIC2 =
  1.31 (p_DIC = 2.81) to match complete pooling on WAIC (61.9 vs. 61.1)
  and LOO (62.6 vs. 61.1), and widening a diffuse N(0, A^2) prior from A
  = 10 to 1,000 inflates the complete-pooling Bayes factor from 2.92 to
  8.24e11.

- **Chapter 8.** 1988 CBS News stratified poll
  (`data-collection/data/stratified.csv`): Bush’s support climbs from
  29.8% (32.6% two-party) in high-density Northeast I to 57.1% (66.6%
  two-party) in South I, so weighting all 16 strata equally pulls his
  national margin down from 9.8% to 7.2% while conditioning on the
  strata cuts posterior variance by 4.1% below an unstratified binomial
  poll. Cow diet experiment (`data-collection/data/cows.csv`): chance
  randomization imbalance left `level == 0.2` cows 111 lbs lighter at
  baseline than `level == 0.3`, so adjusting `milk ~ level` for
  pre-treatment `initial_weight` and `lactation` drops median residual
  SD from 9.53 to 8.21 lbs/day and narrows the 95% slope interval by 6.5
  lbs/day, whereas conditioning on post-treatment `dry` intake distorts
  the slope from -0.25 to -2.33 lbs/day.

- **Chapter 9.** Lung-tumor bronchoscopy: radiotherapy overtakes no
  treatment at a 9.01% prior cancer probability while surgery is
  dominated everywhere, so a risk-free bronchoscopy has positive
  expected value of sample information only for priors between 0.3% and
  24.4% (peaking at 0.62 quality-adjusted months) and any test mortality
  risk above 1.89%—including the actual 5% risk—makes net gain negative
  at every prior. Minnesota home radon
  (`decision-analysis/data/radon.csv`): acting on a single noisy
  canister reading without hierarchical shrinkage remediates 23.8% of
  homes in low-radon counties versus 3.3% under shrinkage and raises
  county-average loss above never testing (3.83 vs. 3.73 pCi/L
  equivalent), while selective testing beats its 0.05 pCi/L cost in the
  31 of 85 counties clustered near the 4 pCi/L EPA threshold (peaking at
  0.35 pCi/L in Otter Tail County).

- **Chapter 10.** Bioassay computation: a bivariate normal proposal at
  the mode decays faster than the upper-right likelihood tail, spiking
  relative importance weights to 108x and cutting S_eff to 2,814 of
  10,000, whereas a bivariate t_4 proposal caps weights at 6.04x, lifts
  S_eff to 6,616, and enables exact rejection sampling (14.2%
  acceptance). Eight-schools accuracy and fake-data debugging: S = 100
  independent draws add only 1% to posterior variance while conditional
  normal averaging pins Pr(theta_A \> 50 \| y) near 0.00083 where direct
  counting gets 0, and across 500 fake-data replications a sampler using
  1/tau instead of 1/tau^2 still correlates at r = 0.754 with truth yet
  bends posterior quantiles into a sharp U-shape (18.6% coverage on 50%
  intervals).

- **Chapter 11.** Correlated bivariate normal ($`\rho = 0.8`$): a tiny
  Metropolis step ($`s = 0.05`$) accepts 96.4% of proposals and gives a
  smooth single-chain trace while four overdispersed chains expose
  split-$`\widehat{R} = 3.32`$ (rank $`\widehat{R} = 1.72`$,
  $`n_{\text{eff}} = 6.3`$), spherical random-walk $`n_{\text{eff}}`$
  peaks at 263 near 40.3% acceptance ($`s = 1.0`$), and Gibbs reaches
  876 effective draws without tuning. Blood coagulation
  (`markov-chain-simulation/data/coagulation.csv`): with only $`J = 4`$
  diets, $`\tau`$ has a wide right-skewed posterior (median 5.03 s, 95%
  interval 1.99 to 27.80 s, stretching $`\mu`$ from 54.9 to 73.3 s), yet
  partial pooling shifts the four diet medians by just 0.10 to 0.24 s
  toward 64.0 s because between-diet gaps (61, 66, 68, 61 s) dwarf
  within-diet noise ($`\sigma = 2.40`$ s).

- **Chapter 12.** Eight-schools funnel: in 4,000 post-warmup draws,
  centered MCMC stalls near τ = 0.75 (450 draws in \[0.5, 1)), puts only
  2.8% below τ = 0.5 and zero below 0.25, while non-centered
  parameterization lifts log τ bulk ESS 5.5-fold (51.7 to 283, and μ ESS
  from 128 to 1,413) and recovers Chapter 5’s exact 5.05% mass below
  0.5. Hamiltonian Monte Carlo: across 1,200 draws of a 10D AR(1)
  normal, tuned random-walk Metropolis falls from 41.1 effective draws
  at ρ = 0 to 1.52 at ρ = 0.9, while leapfrog HMC stays between 1,161
  and 1,536—exceeding 1,200 via negative lag-1 autocorrelation—and
  delivers 12.2 times as many effective draws per gradient/density
  evaluation at ρ = 0.9.

- **Chapter 13.** Eight schools modes: the joint posterior diverges as τ
  → 0 along θ_j = μ, and under a flat prior EM still sends the marginal
  mode to τ̂ = 0 (cutting School A’s chance of exceeding 15 points from
  27.0% to 3.6%), whereas a boundary-avoiding Gamma(2, 0.1) prior puts
  the marginal mode at 5.12 beside the exact median of 5.24. Variational
  inference: on the bioassay logistic model, mean-field normal VI moves
  closer to the exact mean than Laplace’s mode but cuts β’s SD by 40%,
  and on the conjugate eight-schools model, coordinate-ascent VI climbs
  monotonically in the ELBO and matches all eight school means within
  0.3 points while understating every school’s posterior SD by 21% to
  27%.

- **Chapter 14.** U.S. House incumbency
  (`regression-models/data/congress.csv`): controlling for 1986 vote
  share and winning party cuts the naive incumbency slope from 17.6 to
  7.9 percentage points, while single-district 95% predictive bands (27
  points wide, $`\sigma = 0.067`$) dwarf 95% bands for the regression
  line (6 points). Open-seat races are nearly twice as volatile as
  incumbent races ($`\sigma_{\text{open}} = 0.112`$
  vs. $`\sigma_{\text{inc}} = 0.064`$, posterior predictive
  $`p = 0.002`$ under equal variance), so allowing separate variances
  widens 1990 out-of-sample open-seat 95% intervals from 26.8 to 47.8
  percentage points, lifts empirical coverage from 84.6% (22/26) to
  92.3% (24/26), and shifts open-seat Democratic win predictions from 9
  (SD 1.34) to 10 (SD 1.60).

- **Chapter 15.** Minnesota radon: 25 of 85 counties observe only one
  floor, partial pooling pulls sparse 1-to-3-home counties toward the
  statewide curve while leaving Hennepin and St. Louis unchanged, and
  adding county log soil uranium explains 76.4% of between-county
  variance ($`\sigma_\alpha^2`$ drops from 0.110 to 0.026) and narrows
  Murray County’s single-home 95% interval from 2.97 to 0.68 log pCi/L.
  Chemical conversion (`hierarchical-linear-models/data/factorial.csv`):
  reactor temperature and contact time correlate at -0.958 across 16
  runs, blowing flat-prior quadratic 95% intervals up to 144 percentage
  points and yielding negative predictive conversion at 1250 degrees C
  (-32.6% to 60.8%), whereas grouping linear main effects
  ($`s_{\text{main}} = 6.12`$) separately from second-order terms
  ($`s_{\text{quad}} = 1.51`$) isolates temperature’s +10.0 effect and
  narrows the 95% predictive interval to 28.1%–50.8%.

- **Chapter 16.** Cancer knowledge survey
  (`generalized-linear-models/data/cancer_survey.csv`): solid reading
  (+21.9 percentage points) and newspapers (+14.0 points) lift the
  probability of good cancer knowledge more than twice as much as
  lectures (+9.2) or radio (+6.6), every divide-by-4 upper bound
  overstates the true average shift by 1.1 to 2.6 points because only
  38.6% have good knowledge overall, and in a separated 0-for-12
  subgroup [`glm()`](https://rdrr.io/r/stats/glm.html) drifts to -19.30
  (SE 4,438.63) while a centered Cauchy(0, 2.5) prior pulls the mode to
  -2.36 (SE 1.60, median predicted rate 0.6%, 95% upper bound 13.9%).
  Fabric faults (`generalized-linear-models/data/fabric.csv`): free
  log-length Poisson regression gives slope 1.00 (SE 0.18) validating an
  exposure offset, yet standardized residuals have variance 2.19
  (posterior predictive p = 0.0003) and 4 of 32 rolls miss 95% Poisson
  bands (including 28 faults at 895 m vs. \[7, 21\]), whereas
  overdispersed negative binomial regression estimates a 37%
  roll-to-roll rate CV (phi median 7.44), widens 95% bands from 11.5 to
  18.1 faults to cover all 32 rolls, and raises Pr(faults \>= 25 \|
  900 m) from 0.005 to 0.062.

- **Chapter 17.** Newcomb (all 66 rows): a Student-t scale mixture puts
  1/ν at 0.514 (ν = 1.94), assigns -44 and -2 median latent variances of
  2,152 and 367 against 17.6 for a typical measurement, shifts μ’s
  median from 26.2 to 27.4, cuts its 95% interval from 5.15 to 2.48 ns
  without deleting rows, and shrinks the predictive IQR from 14.4 to
  6.23 ns while raising P(ỹ \< 0) to 1.12%. Eight schools: Cauchy, t4,
  t10, and normal population priors all put every school within 0.6
  points (School A at 10.0–10.4) because σ_1 = 15 explains y_1 = 28,
  whereas at y_1 = 80 a Cauchy prior keeps School A at 74.1 (latent
  scale 56.7 vs 6.8 for B) while the normal prior drags it to 60.1 and
  widens B–H’s 95% intervals by 9.3 points.

- **Chapter 18.** Slovenian plebiscite poll (Table 18.1,
  `missing-data/data/slovenia.csv`): complete-case deletion discards
  29.9% of respondents and estimates 92.8%, above even the 90.5%
  deterministic all-Yes ceiling, whereas three-question MAR data
  augmentation conditioning on `secession` pulls α to 88.2% \[86.6%,
  89.8%\] beside the 88.5% vote, and MNAR odds tilts down to 0.1× shift
  α to 78.7%. New York municipalities (`missing-data/data/newyork.csv`):
  across 200 MAR surveys of all 804 municipalities, complete-case 95%
  intervals cover the true mean log-population 0.0% of the time,
  deterministic single regression imputation covers 76.5%, and M = 10
  Bayesian multiple imputations with Rubin’s rules restore 94.5%
  coverage.

- **Chapter 19.** Cockroach-allergen dilution assay
  (`nonlinear-models/data/dilution.csv`): naive point-by-point curve
  inversion drops one 1/27 well of Unknown 8 below background (14.27 vs
  14.35) and multiplies the other by 27 to 0.0398, whereas joint
  Bayesian calibration across all 96 wells pins Unknown 8 to 0.0059 (95%
  interval \[0.0043, 0.0081\]). Golf putting (Table 19.1,
  `nonlinear-models/data/golf.csv`): a one-parameter physical angle
  model (σ_θ = 1.53°, 95% interval \[1.48°, 1.57°\]) beats two-parameter
  logistic regression by 97.5 log-likelihood units (-83.4 vs -181.0) and
  cuts summed squared standardized residuals from 259 to 62.4, while
  logistic regression underpredicts 2-foot putts (84.8% vs 93.3%) and
  20-foot putts (5.3% vs 15.8%).

- **Chapter 20.** Finnish drownings
  (`basis-function-models/data/drowning.csv`, 1980–2013): an unpenalized
  14-basis cubic B-spline chases warm-summer spikes (284 in 1988, 229
  in 1999) and explodes to 3,070 by 2018 (14,415 for a degree-10
  polynomial), whereas a hierarchical first-difference smoothing prior
  ($`\tau`$ median 21, $`\sigma`$ median 27) tracks a steady drop of
  94.5 deaths per year (from 257 in 1980 to 163 in 2013) and holds the
  2018 forecast near 161 with widening 95% bands (`[75.2, 239]`). Golf
  putting (`nonlinear-models/data/golf.csv`): raw tournament make rates
  jump from 24.0% at 13 feet (46/192) to 31.0% at 14 feet (54/174) and
  from 13.4% at 16 feet to 17.3% at 18 feet, so 81.1% of posterior draws
  from an unconstrained 7-basis B-spline bend upward (and a 12-basis
  spline rises directly from 13 to 14 feet), whereas integrated monotone
  splines ($`\beta_h = -\exp(\gamma_h) < 0`$) enforce non-increasing
  probabilities everywhere, halve 20-foot uncertainty, and raise
  leave-one-distance-out log predictive density by +4.15 (SE 1.44).

- **Chapter 21.** U.S. birthdates
  (`gaussian-processes/data/births_daily.csv`): adding a short-scale
  periodic kernel ($`l_2 = 0.015`$) to a smooth seasonal kernel
  ($`l_1 = 0.5`$) lifts the log marginal likelihood by 100 units (-857.0
  to -756.7) and separates the +7.2% September 17 seasonal peak and
  -4.1% April 24 trough from scheduled-delivery drops on Christmas
  (-17.1), New Year’s Day (-13.3), and July 4 (-12.1) plus a +10.4
  year-end surge on December 30. Golf putting: Laplace latent Gaussian
  process regression ($`\tau = 1.75`$, $`l = 3.5`$ feet) cuts
  standardized squared residuals from 259.0 to 19.1 without Chapter 19’s
  cup geometry and covers 18 of 19 distances in 95% predictive checks,
  while widening its 95% credible band from 9.7 percentage points at 20
  feet to 88.0 percentage points at 25 feet where observations stop.

- **Chapter 22.** Reaction times
  (`finite-mixture-models/data/schizophrenia.csv`): swapped starting
  means under a symmetric two-component prior blur pooled $`\mu_1`$ and
  $`\mu_2`$ together at 6.45 ($`\hat{\lambda} = 0.50`$) until
  $`\tau = \mu_2 - \mu_1 > 0`$ identifies the 2.34-fold attentional
  delay ($`\hat{\lambda} = 0.12`$), yet a single shared $`\lambda`$
  misses both the steadiest ($`s_{12} = 0.111`$, $`p = 1.000`$) and most
  erratic ($`s_{14} = 0.593`$, $`p = 0.000`$) schizophrenic patients
  across all 1,000 replications. Corona Borealis galaxies
  (`finite-mixture-models/data/galaxies.csv`): in an over-fitted
  $`H = 6`$ Gaussian mixture, $`\text{Dirichlet}(2)`$ populates all 6
  components in 95.7% of draws, whereas a sparse Rousseau-Mengersen
  $`\text{Dirichlet}(0.1)`$ prior empties components 5 and 6 to 0.0%
  median weight so 3 to 4 active velocity clusters (~10.0, ~20.5-22.0,
  and ~31.4-31.8 thousand km/s) carry the mass in 78.2% of draws.

- **Chapter 23.** Galaxies: Bayesian histograms jump across knot
  boundaries, and every stick-breaking draw from DP(αP₀) is purely
  atomic (putting mean weight 1/(1 + α) on the first atom, or 0.760 on
  the single largest atom at α = 0.5), shrinking discrete staircase CDFs
  from 99.4% mass on the observed velocities at α = 0.5 toward the
  normal baseline at α = 50. Truncated DP Gaussian mixture (H = 20): a
  Gamma(1, 2) hyperprior settles on a median of 5 occupied clusters (α
  median 0.82) to capture all three galaxy modes smoothly (whereas an
  overly diffuse P₀ with κ₀ = 0.0001 penalizes splitting down to 3
  clusters), and on Newcomb’s light data isolates -44 and -2 ns outside
  the main cluster in 100% of draws while shifting the main cluster
  median from 26.2 to 27.8 ns.

- **Voice questions:** every tutorial has three
  (`allow_audio = TRUE, allow_text = FALSE, max_seconds = 45`), usually
  one after each topic’s finished plot and one on a recent knowledge
  drop. The Introduction tells students to open the tutorial in Chrome
  or Edge.

## Departures from the guide

Record any departure here: name the rule, say what this package does
instead, and why. Mark a known gap that is not yet fixed *not yet done*.

- **Data from a book exercise, in `single-parameter-models`** (guide §7,
  *Not its exercises*). The chapter’s kidney cancer county data are
  listed on the book’s data page but not served (`.../book/data/cancer/`
  returns 404), so the second topic uses Table 2.2, the airline
  accidents of the chapter’s Exercise 2.13. The kidney cancer lesson is
  in a knowledge drop. A later chapter that wants the county data will
  meet the same 404.
