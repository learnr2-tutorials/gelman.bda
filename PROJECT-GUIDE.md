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
  `sigma`).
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
