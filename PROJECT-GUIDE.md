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

- **Reference tutorial:** `inst/tutorials/probability-and-inference/`,
  once written. Copy its patterns.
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

## Departures from the guide

None yet. Record any departure here: name the rule, say what this
package does instead, and why. Mark a known gap that is not yet fixed
*not yet done*.
