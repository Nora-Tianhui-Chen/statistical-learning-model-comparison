library(ISLR2)
library(leaps)
library(glmnet)

data(Boston)
data <- Boston

set.seed(314)

# 75/25 train-test split
test_id <- sample(seq_len(nrow(data)),
                  size = floor(0.25 * nrow(data)))

train_data <- data[-test_id, ]
test_data  <- data[test_id, ]

# -------------------------
# Best subset selection
# -------------------------

best_fit <- regsubsets(
  crim ~ .,
  data = train_data,
  nvmax = 12,
  method = "exhaustive"
)

best_summary <- summary(best_fit)
best_size <- which.min(best_summary$bic)

# -------------------------
# Forward selection
# -------------------------

forward_fit <- regsubsets(
  crim ~ .,
  data = train_data,
  nvmax = 12,
  method = "forward"
)

forward_summary <- summary(forward_fit)
forward_size <- which.min(forward_summary$bic)

# Prediction function for regsubsets
predict.regsubsets <- function(object, newdata, id) {
  form <- as.formula(object$call[[2]])
  mat <- model.matrix(form, newdata)
  coefi <- coef(object, id = id)
  mat[, names(coefi)] %*% coefi
}

best_pred <- predict.regsubsets(
  best_fit,
  test_data,
  id = best_size
)

forward_pred <- predict.regsubsets(
  forward_fit,
  test_data,
  id = forward_size
)

best_mse <- mean((test_data$crim - best_pred)^2)
forward_mse <- mean((test_data$crim - forward_pred)^2)

# -------------------------
# Ridge and Lasso
# -------------------------

x_train <- model.matrix(crim ~ ., train_data)[, -1]
y_train <- train_data$crim

x_test <- model.matrix(crim ~ ., test_data)[, -1]
y_test <- test_data$crim

set.seed(314)
fold_id <- sample(rep(1:10, length.out = nrow(x_train)))

cv_ridge <- cv.glmnet(
  x_train, y_train,
  alpha = 0,
  foldid = fold_id
)

cv_lasso <- cv.glmnet(
  x_train, y_train,
  alpha = 1,
  foldid = fold_id
)

ridge_pred <- predict(
  cv_ridge,
  newx = x_test,
  s = "lambda.min"
)

lasso_pred <- predict(
  cv_lasso,
  newx = x_test,
  s = "lambda.min"
)

ridge_mse <- mean((y_test - as.vector(ridge_pred))^2)
lasso_mse <- mean((y_test - as.vector(lasso_pred))^2)

# Summary
results <- data.frame(
  Method = c("Best subset", "Forward selection",
             "Ridge", "Lasso"),
  Test_MSE = c(best_mse, forward_mse,
               ridge_mse, lasso_mse)
)

results

best_size
coef(best_fit, id = best_size)
forward_size
coef(forward_fit, id = forward_size)
cv_ridge$lambda.min
cv_lasso$lambda.min
lasso_coef <- coef(cv_lasso, s = "lambda.min")
lasso_coef这个要放进github里吗 我github里现在只有sta237的笔记
