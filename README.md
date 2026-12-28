# FYBCA Applied Mathematics & Statistics Lab — R Programs

These beginner-friendly R scripts cover all six assignments in the practical exam reference. They use base R, so no extra packages are needed.

## Files

- `assignment_1_vectors_data_frames.R` — vector arithmetic, data frame filtering, and vector selection (Q1–Q3)
- `assignment_2_charts.R` — histogram, multiple and stacked bar diagrams, and pie chart (Q4–Q5)
- `assignment_3_central_tendency_dispersion.R` — mean, median, mode, quartiles, range, quartile deviation, and population standard deviation (Q6)
- `assignment_4_skewness_kurtosis.R` — CSV import, Pearson and Bowley skewness, and moment-based skewness/kurtosis (Q7)
- `assignment_5_correlation_regression.R` — scatter plot, correlation, and regression line (Q8)
- `assignment_6_distributions.R` — binomial and normal probabilities plus a standard normal plot (Q9–Q10)
- `data/skewness_values.csv` — sample data used by Assignment 4

## Run a program

Open a script in RStudio and click **Source**, or open a terminal in the project folder and run, for example:

```sh
Rscript R_Programs/assignment_1_vectors_data_frames.R
```

Replace the script name to run a different assignment. Run Assignment 4 from the project folder so it can find its sample CSV. Plots appear in RStudio's **Plots** pane; when using `Rscript`, R may save them to `Rplots.pdf` in the current folder.

## Quick reference and viva answers

- `c()` creates a vector; `mean()`, `median()`, `quantile()`, `table()`, and `var()` summarize data.
- R is case-sensitive: `x` and `X` are different names. `#` starts a comment.
- When vector lengths differ, R recycles the shorter vector. A warning occurs if the longer length is not an exact multiple of the shorter length.
- In R, `var(x)` is the sample variance and divides by $n-1$. Multiply by $(n-1)/n$ to get the population variance; take its square root for population SD.
- For a distribution function, `d` gives density/probability, `p` gives cumulative probability, `q` gives a quantile, and `r` generates random values (for example, `dnorm`, `pnorm`, `qnorm`, `rnorm`).
- `read.csv()` imports a CSV file. `read.table()` imports a delimited text file; use `header = TRUE` when its first row contains column names.
- Positive skewness means a longer right tail; negative skewness means a longer left tail; zero means symmetric. For kurtosis, compare $\beta_2$ with 3: above 3 is leptokurtic, equal to 3 is mesokurtic, and below 3 is platykurtic.

## Small correction to the supplied calculations

For the 13 heights listed in Q6, R gives population variance **2.7456** and population standard deviation **1.6570** (about **1.66**). The reference's comments of 2.90 and 1.70 do not match those listed values. The script calculates the result directly from the data.

For the Price and Supply values in Q8, the correlation is **0.8504**, not approximately 0.875 as noted in the reference. It still indicates a strong positive relationship.
