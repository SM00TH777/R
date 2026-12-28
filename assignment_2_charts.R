# Assignment 2: Histogram, bar diagrams, and pie chart
# Run this file from RStudio or with: Rscript R_Programs/assignment_2_charts.R
# Each plot appears in RStudio's Plots pane (or the active graphics device).

# Q4. Weekly TV viewing times for 20 people (hours)
tv <- c(25, 41, 27, 32, 43, 66, 35, 31, 15, 5,
        34, 26, 32, 38, 16, 30, 38, 30, 20, 21)

hist(tv,
     col = "green",
     main = "Weekly TV Viewing Times",
     xlab = "Hours per Week",
     ylab = "Number of People")
# With this data and R's default breaks, the tallest bar is 30-40 hours.

# Q5. Mobile phone users in College A and College B
brands <- c("Samsung", "Oppo", "Apple")
college_a <- c(590, 880, 100)
college_b <- c(800, 750, 150)
users <- rbind(college_a, college_b)
colnames(users) <- brands

# (i) Multiple (side-by-side) bar diagram
barplot(users,
        beside = TRUE,
        col = c("steelblue", "orange"),
        main = "Mobile Users: Multiple Bar Diagram",
        ylab = "Number of Students",
        legend.text = c("College A", "College B"))

# (ii) Subdivided (stacked) bar diagram
barplot(users,
        beside = FALSE,
        col = c("steelblue", "orange"),
        main = "Mobile Users: Subdivided Bar Diagram",
        ylab = "Number of Students",
        legend.text = c("College A", "College B")
)

# (iii) Pie chart for College A
names(college_a) <- brands
pie(college_a,
    main = "College A Mobile Users",
    col = c("steelblue", "orange", "tomato"))
