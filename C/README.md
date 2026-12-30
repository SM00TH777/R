# C Programming Practical Exam Programs

This folder contains a separate C source file for every distinct programming question in the attached **24BCA11102 Solved Practical Exam Papers (Sets 1–3)** PDF. Questions repeated in multiple sets point to the same source file below.




================================================================================

PAPER SET 1
Q.1 (a) WAP that takes two numbers as input from user and prints the maximum
number. [5 Marks]
#include <stdio.h>
int main(void) {
int a, b;
printf("Enter two numbers: ");
scanf("%d %d", &a, &b);
if (a > b)
printf("Maximum number is: %d\n", a);
else if (b > a)
printf("Maximum number is: %d\n", b);
else
printf("Both numbers are equal: %d\n", a);
return 0;
}
Sample Output:
Enter two numbers: 45 78
Maximum number is: 78





Q.1 (b) [OR] WAP to accept radius from user and find area of circle. [5 Marks]
#include <stdio.h>
int main(void) {
float radius, area;
printf("Enter radius of circle: ");
scanf("%f", &radius);
area = 3.14159f * radius * radius;
printf("Area of circle = %.2f\n", area);
return 0;
}
Sample Output:
Enter radius of circle: 5
Area of circle = 78.54
Q.2 (a) WAP to find the factorial of an integer using Recursion. [10 Marks]
#include <stdio.h>
long int factorial(int n) {
if (n == 0 || n == 1)
return 1;
return n * factorial(n - 1);
}
int main(void) {
int n;
printf("Enter a non-negative integer: ");
scanf("%d", &n);
if (n < 0)
printf("Factorial is not defined for negative numbers.\n");
else
printf("Factorial of %d = %ld\n", n, factorial(n));
return 0;
}
Sample Output:
Enter a non-negative integer: 5
Factorial of 5 = 120






Q.2 (b) [OR] WAP to create a simple calculator using switch case. [10 Marks]

#include <stdio.h>
int main(void) {
char op;
double num1, num2;
printf("Enter an operator (+, -, *, /): ");
scanf(" %c", &op);
printf("Enter two operands: ");
scanf("%lf %lf", &num1, &num2);
switch (op) {
case '+':
printf("%.2lf + %.2lf = %.2lf\n", num1, num2, num1 + num2);
break;
case '-':
printf("%.2lf - %.2lf = %.2lf\n", num1, num2, num1 - num2);
break;
case '*':
printf("%.2lf * %.2lf = %.2lf\n", num1, num2, num1 * num2);
break;
case '/':
if (num2 != 0)
printf("%.2lf / %.2lf = %.2lf\n", num1, num2, num1 / num2);
else
printf("Error: Division by zero is not allowed.\n");
break;
default:
printf("Error: Invalid operator.\n");
}
return 0;
}



Sample Output:
Enter an operator (+, -, *, /): *
Enter two operands: 12 5
12.00 * 5.00 = 60.00
Q.3 (a) WAP to declare the integer array to store marks of 5 students by
using the index of each element and display all marks using for loop.
[10 Marks]


#include <stdio.h>
int main(void) {
int marks[5], i;
marks[0] = 78;
marks[1] = 85;
marks[2] = 69;
marks[3] = 92;
marks[4] = 74;
printf("Marks of 5 students:\n");
for (i = 0; i < 5; i++) {
printf("Student %d: %d\n", i + 1, marks[i]);
}
return 0;
}
Sample Output:
Marks of 5 students:
Student 1: 78
Student 2: 85
Student 3: 69
Student 4: 92
Student 5: 74




Q.3 (b) [OR] WAP to check whether a given number is Armstrong number or not.
[10 Marks]

#include <stdio.h>
int main(void) {
int num, original, rem, sum = 0;
printf("Enter a 3-digit integer: ");
scanf("%d", &num);
original = num;
while (num > 0) {
rem = num % 10;
sum = sum + (rem * rem * rem);
num = num / 10;
}
if (original == sum)
printf("%d is an Armstrong number.\n", original);
else
printf("%d is NOT an Armstrong number.\n", original);
return 0;
}


Sample Output:
Enter a 3-digit integer: 153
153 is an Armstrong number.
PAPER SET 2



Q.1 (a) Write a C program to accept a number from user and check if it is even
or odd. [5 Marks]



#include <stdio.h>
int main(void) {
int num;
printf("Enter an integer: ");
scanf("%d", &num);
if (num % 2 == 0)
printf("%d is an Even number.\n", num);
else
printf("%d is an Odd number.\n", num);
return 0;
}

Sample Output:
Enter an integer: 17
17 is an Odd number.
Q.1 (b) [OR] Write a C program to find simple interest. [5 Marks]



#include <stdio.h>
int main(void) {
float p, t, r, si;
printf("Enter Principal amount: ");
scanf("%f", &p);
printf("Enter Time (in years): ");
scanf("%f", &t);
printf("Enter Rate of interest: ");
scanf("%f", &r);
si = (p * t * r) / 100.0f;
printf("Simple Interest = %.2f\n", si);
return 0;
}

Sample Output:
Enter Principal amount: 5000
Enter Time (in years): 2
Enter Rate of interest: 6.5
Simple Interest = 650.00



Q.2 (a) Write a program to accept and display matrix of size 3x2. [10 Marks]

#include <stdio.h>
int main(void) {
int mat[3][2], i, j;
printf("Enter elements for 3x2 matrix:\n");
for (i = 0; i < 3; i++) {
for (j = 0; j < 2; j++) {
scanf("%d", &mat[i][j]);
}
}
printf("Matrix (3 x 2):\n");
for (i = 0; i < 3; i++) {
for (j = 0; j < 2; j++) {
printf("%d\t", mat[i][j]);
}
printf("\n");
}
return 0;
}


Sample Output:
Enter elements for 3x2 matrix:
1 2 3 4 5 6
Matrix (3 x 2):
1	2
3	4
5	6
Q.2 (b) [OR] WAP to create a simple calculator using switch case. [10 Marks]

-> Refer to Paper Set 1, Q.2 (b) above.
Q.3 (a) Write a program to find whether a given number is Armstrong or not.
[10 Marks]
-> Refer to Paper Set 1, Q.3 (b) above.
Q.3 (b) [OR] WAP to print maximum of two numbers using function. [10 Marks]





#include <stdio.h>
int findMax(int a, int b) {
return (a > b) ? a : b;
}
int main(void) {
int x, y;
printf("Enter two numbers: ");
scanf("%d %d", &x, &y);
printf("Maximum number is: %d\n", findMax(x, y));
return 0;
}
Sample Output:
Enter two numbers: 38 72
Maximum number is: 72
PAPER SET 3



Q.1 (a) Write a C program to accept two numbers from user (3 and 5) and display
their product. [5 Marks]
#include <stdio.h>
int main(void) {
int num1, num2, product;
printf("Enter first number: ");
scanf("%d", &num1);
printf("Enter second number: ");
scanf("%d", &num2);
product = num1 * num2;
printf("Product = %d\n", product);
return 0;
}
Sample Output:
Enter first number: 3
Enter second number: 5
Product = 15
Q.1 (b) [OR] Write a C program to find area of circle. [5 Marks]
-> Refer to Paper Set 1, Q.1 (b) above.

Q.2 (a) WAP to accept two numbers from user and print maximum number. [10 Marks]


#include <stdio.h>
int main() {
int a, b;
printf("Enter two numbers: ");
scanf("%d %d", &a, &b);
if (a > b) {
printf("Maximum number is: %d", a);
}
else {
printf("Maximum number is: %d", b);
}
return 0;
}
Sample Output:
Enter two numbers: 48 92
Maximum number is: 92


Q.2 (b) [OR] WAP to accept the weekday as number from user and display Monday
to Sunday using switch case. [10 Marks]



#include <stdio.h>
int main(void) {
int day;
printf("Enter weekday number (1 to 7): ");
scanf("%d", &day);
switch (day) {
case 1: printf("Monday\n"); break;
case 2: printf("Tuesday\n"); break;
case 3: printf("Wednesday\n"); break;
case 4: printf("Thursday\n"); break;
case 5: printf("Friday\n"); break;
case 6: printf("Saturday\n"); break;
case 7: printf("Sunday\n"); break;
default: printf("Invalid weekday number! Enter 1 to 7.\n");
}
return 0;
}


Sample Output:
Enter weekday number (1 to 7): 4
Thursday
Q.3 (a) WAP to check whether a given number is prime number. [10 Marks]


#include <stdio.h>
int main(void) {
int num, i, isPrime = 1;
printf("Enter a positive integer: ");
scanf("%d", &num);
if (num <= 1) {
isPrime = 0;
} else {
for (i = 2; i <= num / 2; i++) {
if (num % i == 0) {
isPrime = 0;
break;
}
}
}
if (isPrime == 1)
printf("%d is a Prime number.\n", num);
else
printf("%d is NOT a Prime number.\n", num);
return 0;
}

Sample Output:
Enter a positive integer: 29
29 is a Prime number.

Q.3 (b) [OR] WAP to print cube of a number using function. [10 Marks]
#include <stdio.h>


void cube(int n) {
printf("Cube of %d is: %d\n", n, n * n * n);
}
int main(void) {
int num;
printf("Enter an integer: ");
scanf("%d", &num);
cube(num);
return 0;
}
Sample Output:
Enter an integer: 4
Cube of 4 is: 64


Q.4 COMMON VIVA QUESTIONS & QUICK ANSWERS [5 Marks]

What is the difference between = and ?
Ans: '=' is the assignment operator; '' is the equality comparison operator.
Why do we use break; in a switch statement?
Ans: Without break;, execution falls through to the next case block.
What is a base case in recursion?
Ans: The stopping condition that prevents infinite recursive calls and stack
overflow (e.g., n == 0 || n == 1 in factorial).
Why is there a leading space in scanf(" %c", &ch)?
Ans: It skips leftover whitespace or newline characters in the input buffer.
What is the index range of an array declared as int marks[5]?
Ans: Indices run from 0 to 4.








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
