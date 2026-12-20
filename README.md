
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

The tutorials are being written, one per chapter, in the book's order. Each is listed here when it is added.

- *Probability and Inference* ("probability-and-inference"). Chapter 1: Bayes' rule on the book's hemophilia and "radom" spelling examples, ending with how much the context must favor "random" before it beats "radom" (2.08 times as common). Then probabilities from NFL point spreads with the book's normal model, which, tested on the seven later seasons it never saw, underpredicts wins for favorites of 3 to 10 points at every spread. <!-- 1 -->
- *Single-Parameter Models* ("single-parameter-models"). Chapter 2: the beta-binomial model for the share of girls born after placenta previa, with posterior draws, intervals, the sex ratio by simulation, a grid posterior for a nonconjugate prior, and prior sensitivity, showing that a prior centered at 48.5% must count as much as 553 births before the 95% interval reaches it. Then the gamma-Poisson model with exposure for worldwide fatal airline accidents, 1976–1985, showing that miles flown doubled while accidents did not, so a constant rate per mile overpredicts later years and 1986. <!-- 2 -->
- *Introduction to Multiparameter Models* ("multiparameter-models"). Chapter 3: draws from the joint posterior of a normal mean and variance for Newcomb's speed of light measurements, showing that dropping the two low outliers narrows the posterior but leaves the true value far outside it; then a grid posterior for a logistic bioassay model, showing that the dose that kills half the animals is pinned down far more tightly than either parameter. <!-- 3 -->
- *Hierarchical Models* ("hierarchical-models"). Chapter 5: the beta-binomial model for 71 rat tumor experiments, with the hyperparameters' posterior computed on a grid, ending with every raw tumor rate pulled toward the population mean of 14.4%, the small experiments the farthest. Then the normal hierarchical model for the eight schools, ending with School A's chance of having the best coaching program: 25% under partial pooling, against 55% with no pooling and 12.5% with complete pooling. <!-- 5 -->
