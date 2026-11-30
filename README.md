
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


## Results

| Method | Test MSE |
|---|---:|
| Best Subset Selection | 53.0944 |
| Forward Selection | 53.0944 |
| Ridge Regression | 50.4630 |
| Lasso Regression | 50.5858 |

## Key Findings

- Ridge regression achieved the lowest test MSE.
- Lasso regression achieved comparable predictive
  performance while performing variable selection.
- Best subset and forward selection both selected
  `rad` and `medv`, resulting in identical test MSE.
- Lasso shrank the coefficients of `age` and `tax`
  to zero.

## Selected Hyperparameters

- Ridge: lambda = 0.53095
- Lasso: lambda = 0.06105

## Limitations

The results are based on a single train-test split.
Further evaluation across multiple random splits
would help assess the robustness of the findings.

## Visualization

![Model Performance Comparison](mse_comparison.png)
Run `model_comparison.R` to reproduce the analysis.

## Project Background

This project was developed as part of my statistical
learning coursework at the University of Toronto.
