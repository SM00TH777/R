# C Programming Practical Exam Programs

This folder contains a separate C source file for every distinct programming question in the attached **24BCA11102 Solved Practical Exam Papers (Sets 1–3)** PDF. Questions repeated in multiple sets point to the same source file below.
## Set 1

| Question | Program | Topic |
## Set 2

| Question | Program | Topic |
## Set 3

| Question | Program | Topic |
## Build and run

Compile a program from this folder, then run its executable. For example:
The following additional C practice programs are present but are not questions in the attached PDF:

- `vector.c` — vector addition, division, and multiplication
The statistics practice programs that use math functions require linking the math library, for example: `gcc central.c -o central -lm`.
# Simple R Programs

These beginner-friendly programs use base R and follow the attached practical exam reference.
- `vectors.R` — add, divide, and multiply vectors
- `data_frame.R` — make and filter data frames
- `histogram.R` — draw a histogram
Run a program from the main project folder with `Rscript C/name.R`, replacing `name.R` with the program you want. For example, run `Rscript C/vectors.R`.

Plots open in RStudio's Plots pane. When running with `Rscript`, R may save plots to `Rplots.pdf`.
## C Programs

The following C programs are also based on the practical reference. Existing R files are kept unchanged.
- `vector.c` — vector addition, division, and multiplication
- `data.c` — state-yield and student-marks tables
- `charts.c` — text histogram, bar table, and pie-chart percentages
Compile and run a C program from this folder. For example:

```sh
gcc vector.c -o vector
./vector
```

Programs that use square-root or other math functions need `-lm`, for example `gcc central.c -o central -lm`.
# Simple R Programs

These beginner-friendly programs use base R and follow the attached practical exam reference.

- `vectors.R` — add, divide, and multiply vectors
- `data_frame.R` — make and filter data frames
- `histogram.R` — draw a histogram
- `skewness.R` — calculate Pearson and moment skewness
- `correlation.R` — calculate correlation and fit a regression line

Run a program from the main project folder with `Rscript C/name.R`, replacing `name.R` with the program you want. For example, run `Rscript C/vectors.R`.

Plots open in RStudio's Plots pane. When running with `Rscript`, R may save plots to `Rplots.pdf`.

## C Programs

The following C programs are also based on the practical reference. Existing R files are kept unchanged.

- `vector.c` — vector addition, division, and multiplication
- `data.c` — state-yield and student-marks tables
- `charts.c` — text histogram, bar table, and pie-chart percentages
- `central.c` — mean, median, mode, quartiles, range, and population SD
- `skewness.c` — Pearson and moment skewness
- `correlation.c` — correlation and regression of demand on price
- `distributions.c` — binomial and normal probabilities

Compile and run a C program from this folder. For example:

```sh
gcc vector.c -o vector
./vector
```

Programs that use square-root or other math functions need `-lm`, for example `gcc central.c -o central -lm`.
