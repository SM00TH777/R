# Assignment 4: Skewness and kurtosis
# Run this file from the project folder with:
# Rscript R_Programs/assignment_4_skewness_kurtosis.R

# Read the supplied CSV file. It has one column named Values.
data <- read.csv("R_Programs/data/skewness_values.csv")
x <- data$Values
n <- length(x)

# Mean, median, quartiles, mode, and population standard deviation
mean_value <- mean(x)
quartiles <- quantile(x, c(0.25, 0.50, 0.75))
q1 <- quartiles[1]
q2 <- quartiles[2]
q3 <- quartiles[3]
frequencies <- table(x)
mode_value <- as.numeric(names(frequencies)[frequencies == max(frequencies)])
population_variance <- ((n - 1) * var(x)) / n
population_sd <- sqrt(population_variance)

# Karl Pearson's and Bowley's coefficients of skewness
pearson_skewness <- (mean_value - mode_value) / population_sd
bowley_skewness <- (q3 + q1 - 2 * q2) / (q3 - q1)

# Moment coefficients: gamma1 is skewness; beta2 and gamma2 describe kurtosis
third_moment <- sum((x - mean_value)^3) / n
fourth_moment <- sum((x - mean_value)^4) / n
beta1 <- (third_moment^2) / (population_variance^3)
gamma1 <- sign(third_moment) * sqrt(beta1)
beta2 <- fourth_moment / (population_variance^2)
gamma2 <- beta2 - 3

cat("Values:")
print(x)
cat("Karl Pearson skewness:", pearson_skewness, "\n")
cat("Bowley skewness:", bowley_skewness, "\n")
cat("Moment skewness (gamma1):", gamma1, "\n")
cat("Kurtosis (beta2):", beta2, "\n")
cat("Excess kurtosis (gamma2):", gamma2, "\n")

# For these data, Pearson's measure is slightly positive, Bowley's is zero,
# and moment skewness is slightly negative. Kurtosis below 3 is platykurtic.
cat("Interpretation: Pearson indicates slight positive skew; Bowley indicates symmetry;\n")
cat("moment skewness indicates slight negative skew. Beta2 below 3 is platykurtic.\n")
