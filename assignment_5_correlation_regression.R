# Assignment 5: Scatter plot, correlation, and regression
# Run this file from RStudio or with: Rscript R_Programs/assignment_5_correlation_regression.R

# Price (X) and supply (Y)
price <- c(10, 20, 30, 40, 50, 60, 70)
supply <- c(8, 6, 14, 16, 10, 20, 24)

# Draw the scatter diagram
plot(price, supply,
     main = "Supply versus Price",
     xlab = "Price (Rs.)",
     ylab = "Supply (Units)",
     pch = 19,
     col = "blue")

# Karl Pearson's correlation coefficient
correlation <- cor(price, supply)
cat("Correlation coefficient r:", correlation, "\n")

# Regression line of Supply on Price: supply = intercept + slope * price
model <- lm(supply ~ price)
cat("\nRegression model summary:\n")
print(summary(model))
abline(model, col = "red", lwd = 2)

cat("\nRegression equation: Supply =",
    unname(coef(model)[1]), "+", unname(coef(model)[2]), "* Price\n")
# Read the intercept and price coefficient from the Estimate column.
