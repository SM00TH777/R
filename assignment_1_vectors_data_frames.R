# Assignment 1: Vectors, matrices, and data frames
# Run this file from RStudio or with: Rscript R_Programs/assignment_1_vectors_data_frames.R

# Q1. Vector arithmetic and R's recycling rule
x <- c(4, 6, 2, 7, 1, 8)
y <- c(4, 8)

cat("Q1: x + y\n")
print(x + y)
cat("Q1: x / y\n")
print(x / y)
cat("Q1: x * y\n")
print(x * y)
# R repeats the shorter vector. Here 6 is an exact multiple of 2,
# so y is reused without a warning.

# Q2. Make a data frame and find states with yield below 1500 kg/acre
State <- c("Punjab", "Haryana", "U.P", "Gujarat", "Bihar", "Karnataka")
Yield <- c(728, 1753, 1475, 1980, 2210, 2270)
yield_data <- data.frame(State, Yield)

cat("\nQ2: All states and yields\n")
print(yield_data)
cat("States with yield below 1500 kg/acre:\n")
print(yield_data[yield_data$Yield < 1500, ])

# Q3. Select elements by position and by condition
x <- c(31, 26, 36, 14, 45, 28, 39, 51, 33, 34, 21, 11, 12, 35, 20)
y <- x[c(3, 7, 8, 13)]
z <- x[x > 25]

cat("\nQ3: Elements at positions 3, 7, 8, and 13\n")
print(y)
cat("Elements greater than 25\n")
print(z)
