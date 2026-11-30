
# Statistical Learning Model Comparison

## Overview

This project compares four statistical learning methods
for predicting crime rates using the Boston dataset
from the ISLR2 package.

## Methods

- Best Subset Selection
- Forward Selection
- Ridge Regression
- Lasso Regression

## Methodology

- 75/25 training and testing split
- BIC-based variable selection
- 10-fold cross-validation for regularization
- Test Mean Squared Error (MSE) for model evaluation
- Fixed random seed for reproducibility

## Tools

- R
- ISLR2
- leaps
- glmnet

## How to Run

Install the required packages:

```r
install.packages(c("ISLR2", "leaps", "glmnet"))
```

Run `model_comparison.R` to reproduce the analysis.

## Project Background

This project was developed as part of my statistical
learning coursework at the University of Toronto.
