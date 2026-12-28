# Assignment 6: Binomial and normal distributions
# Run this file from RStudio or with: Rscript R_Programs/assignment_6_distributions.R

# Q9. Probability of hitting a target at least 3 times in 5 tries
tries <- 5
hit_probability <- 3 / 4
probability_at_least_3 <- 1 - pbinom(2, size = tries, prob = hit_probability)
cat("P(X >= 3) =", probability_at_least_3, "\n")

# Q10. Filling machine: X is normal with mean 1 litre and SD 0.05 litre.
# Convert the 1.10-litre limit to a standard-normal score.
mean_volume <- 1
sd_volume <- 0.05
overfill_limit <- 1.10
z_limit <- (overfill_limit - mean_volume) / sd_volume
probability_overfilled <- 1 - pnorm(z_limit)

cat("Overfill probability:", probability_overfilled, "\n")
cat("Overfilled percentage:", probability_overfilled * 100, "%\n")
cat("Standardized overfill limit (z):", z_limit, "\n")

# Plot the standard normal curve, with the overfill limit marked.
z <- seq(-4, 4, by = 0.01)
density <- dnorm(z)
plot(z, density,
     type = "l",
     col = "red",
     lwd = 2,
     main = "Standard Normal Curve",
     xlab = "Standard score (z)",
     ylab = "Density")
abline(v = z_limit, col = "blue", lty = 2)
legend("topright",
       legend = paste("Overfill limit: z =", z_limit),
       col = "blue",
       lty = 2,
       bty = "n")
