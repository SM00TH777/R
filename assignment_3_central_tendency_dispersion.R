# Assignment 3: Central tendency and dispersion
# Run this file from RStudio or with: Rscript R_Programs/assignment_3_central_tendency_dispersion.R

# Student heights in inches
x <- c(61, 62, 63, 61, 63, 64, 60, 65, 64, 64, 64, 66, 64)
n <- length(x)

# Central tendency
mean_value <- mean(x)
median_value <- median(x)
frequencies <- table(x)
mode_value <- as.numeric(names(frequencies)[frequencies == max(frequencies)])

# Quartiles (R's default quantile method)
quartiles <- quantile(x, c(0.25, 0.50, 0.75))
q1 <- quartiles[1]
q3 <- quartiles[3]

# Dispersion: convert R's sample variance to population variance
range_value <- max(x) - min(x)
quartile_deviation <- (q3 - q1) / 2
population_variance <- ((n - 1) * var(x)) / n
population_sd <- sqrt(population_variance)

cat("Mean:", mean_value, "\n")
cat("Median:", median_value, "\n")
cat("Mode:", mode_value, "\n")
cat("Quartiles (Q1, Q2, Q3):\n")
print(quartiles)
cat("Range:", range_value, "\n")
cat("Quartile deviation:", quartile_deviation, "\n")
cat("Population variance:", population_variance, "\n")
cat("Population standard deviation:", population_sd, "\n")

# Note: the supplied question sheet's comments list variance 2.90 and SD 1.70.
# Recalculation from the listed heights gives variance 2.7456 and SD 1.6570.
