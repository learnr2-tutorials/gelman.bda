#' Tutorials for Bayesian Data Analysis
#'
#' A collection of interactive tutorials, one per chapter, accompanying
#' *Bayesian Data Analysis* by Andrew Gelman, John B. Carlin, Hal S. Stern, David B. Dunson, Aki Vehtari, and Donald B. Rubin.
#' Tutorials are built with the learnr2 package: Quarto documents rendered to
#' static web pages. Students do the work in their own `analysis.qmd`, using
#' AI, and submit evidence of each step.
#'
#' @description
#' The gelman.bda package provides interactive tutorials on Bayesian inference: single- and multiparameter models, hierarchical models, model checking and comparison, decision analysis, Markov chain simulation, regression and generalized linear models, robust and missing-data models, and nonparametric models.
#'
#' @section Tutorials:
#' \itemize{
#'   \item \strong{Probability and Inference} (probability-and-inference): Chapter 1 --- Bayes' rule, prior sensitivity, football point spreads, a normal model checked on new data
#'   \item \strong{Single-Parameter Models} (single-parameter-models): Chapter 2 --- beta-binomial posterior draws and intervals, transformations by simulation, grid approximation, prior sensitivity, gamma-Poisson model with exposure, posterior predictive draws
#'   \item \strong{Introduction to Multiparameter Models} (multiparameter-models): Chapter 3 --- nuisance parameters, the normal model with unknown mean and variance, posterior predictive draws, grid approximation for logistic regression, the LD50
#'   \item \strong{Hierarchical Models} (hierarchical-models): Chapter 5 --- rat tumors, beta-binomial hyperparameters on a grid, shrinkage; eight schools, posterior of tau, partial pooling, probability each school is best
#' }
#'
#' @section Running Tutorials:
#' To run a tutorial, use:
#' \code{learnr2::run_tutorial(name = "tutorial_name", package = "gelman.bda")}
#'
#' @importFrom learnr2 question
#'
#' @keywords internal
"_PACKAGE"
