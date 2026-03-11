# Lecture Notes: Introduction to Stata

> **Workshop:** Winter School on *Advanced Tools for Impact Assessment of Agricultural Technologies and Policy Analysis*  
> **Venue:** ICAR–National Institute of Agricultural Economics and Policy Research (NIAP), March 2026

---

## Table of Contents

1. [What is Stata?](#1-what-is-stata)
2. [The Stata Computing Environment](#2-the-stata-computing-environment)
3. [Getting Help](#3-getting-help)
4. [Mathematical and Logical Operators](#4-mathematical-and-logical-operators)
5. [Importing Data](#5-importing-data)
6. [Do-Files and Log Files](#6-do-files-and-log-files)
7. [Browsing Data](#7-browsing-data)
8. [String and Numeric Variables](#8-string-and-numeric-variables)
9. [Saving a Dataset](#9-saving-a-dataset)
10. [Data Management Commands](#10-data-management-commands)
11. [Graphs and Plots](#11-graphs-and-plots)
12. [Class Exercises](#12-class-exercises)

---

## 1. What is Stata?

Stata is a statistical software package that provides a large number of statistical and econometric estimation procedures. With Stata, you can:

- Manage and clean datasets efficiently
- Apply standard statistical methods (means, correlations, t-tests)
- Run econometric models such as OLS regression, probit, logit, and fixed effects
- Work with cross-sectional or longitudinal (panel) data
- Produce publication-quality graphs and tables

Stata can be used either through typed **commands** or a point-and-click **drop-down menu**. Using commands — and saving them in a **do-file** — is strongly recommended because it makes your analysis transparent, reproducible, and easy to share.

---

## 2. The Stata Computing Environment

When you open Stata, you see four main windows:

| Window | Purpose |
|--------|---------|
| **Command** | Type commands here and press Enter to execute |
| **Results** | Displays all output from commands |
| **Variables** | Lists the variables in the current dataset |
| **Review** | Shows the history of commands you have run |

> **Tip:** You can resize and rearrange these windows. The layout in Stata 16+ is slightly different but the four windows are always present.

---

## 3. Getting Help

### `help` — look up a specific command

```stata
help summarize
help regress
help generate
```

This opens the Stata help file for that command, including syntax, options, and worked examples.

### `search` — find commands when you don't know the name

```stata
search factor analysis
search survival analysis
```

### `findit` — find and install user-written packages

Stata has a rich ecosystem of user-contributed commands published in the *Stata Journal* and available via SSC.

```stata
findit psmatch2
findit esttab
```

The results panel shows matching packages. Click the link to install.

You can also install directly if you know the package name:

```stata
ssc install estout
ssc install outreg2
```

---

## 4. Mathematical and Logical Operators

### Mathematical operators

Stata operators are similar to those in Excel:

```stata
display 2 + 3          // addition
display 10 - 4         // subtraction
display 6 * 7          // multiplication
display 15 / 4         // division
display (2/3)^2        // exponentiation
display sqrt(81)       // square root
display log(100)       // natural logarithm
display log10(100)     // base-10 logarithm
```

### Relational operators

| Symbol | Meaning |
|--------|---------|
| `>`    | greater than |
| `<`    | less than |
| `>=`   | greater than or equal to |
| `<=`   | less than or equal to |
| `==`   | equal to (note: **two** equals signs) |
| `!=`   | not equal to |

### Logical operators

| Symbol | Meaning |
|--------|---------|
| `&`    | AND |
| `\|`   | OR |
| `!`    | NOT |

**Example:**

```stata
list age sex if age >= 30 & sex == "Male"
```

---

## 5. Importing Data

### Opening a Stata `.dta` file

```stata
use "Class_exercise.dta", clear
```

Or set the working directory first, then open:

```stata
cd "C:\Users\YourName\Desktop\Stata_Class"
use Class_exercise, clear
```

> **Note:** Avoid spaces in folder names; use underscores instead (e.g., `Stata_Class` not `Stata Class`).

### Importing from Excel

```stata
import excel "Class_exercise.xls", sheet("Sheet1") firstrow clear
```

- `firstrow` tells Stata that the first row contains variable names.
- `clear` removes any dataset already loaded in memory.

### Importing from CSV

```stata
import delimited "mydata.csv", clear
```

### After importing — always check your data

```stata
describe          // variable names, types, labels
browse            // open the Data Editor to view the data visually
count             // number of observations
```

---

## 6. Do-Files and Log Files

### Do-files

A **do-file** is a plain text file (`.do`) that stores a sequence of Stata commands. Running a do-file replays all commands in order — this is the foundation of reproducible research.

**To create and open a do-file:**

1. Click the **Do-file Editor** button in the toolbar (or go to **Window → Do-file Editor**)
2. Select **File → New**
3. Type your commands
4. Save the file (e.g., `analysis.do`)
5. Run with **Ctrl+D** (Windows) or **Cmd+Shift+D** (Mac), or click the **Run** button

**To run a do-file from the command line:**

```stata
do "analysis.do"
```

> **Best practice:** Start every do-file with a comment header that explains what it does, who wrote it, and when.

```stata
/*************************************************************
*  Project:  Stata Basics Class
*  Author:   Your Name
*  Date:     March 2026
*  Purpose:  Introduction to data management and regression
*************************************************************/
```

### Log files

A **log file** records everything that appears in the Results window — both commands and output. Many journals require log files to accompany submitted code.

```stata
log using "results_log.smcl", replace    // open a log (Stata format)
log using "results_log.txt", text replace // open a log (plain text)

* ... run your analysis ...

log close                                 // close the log
```

> **Good practice:** Open a log file at the top of every do-file and close it at the bottom.

---

## 7. Browsing Data

```stata
browse                          // open Data Editor (all variables)
browse age sex village          // browse selected variables only
list age sex in 1/10            // list first 10 rows in Results window
```

**Conditional browsing:**

```stata
browse if sex == "Female"
browse if age >= 40 & village == "Laguna"
list age sex if age == 18 | age == 17
```

---

## 8. String and Numeric Variables

Variables in Stata are either **numeric** (integers or decimals) or **string** (text). Most statistical commands require numeric variables.

**Check variable type:**

```stata
describe sex          // "str" = string, "float/int/double" = numeric
```

**Convert string to numeric:**

```stata
destring age, replace                    // converts in place
destring hhid, generate(hhid_num)        // creates new variable
```

**Convert numeric to string:**

```stata
tostring hhid_num, generate(hhid_str)
```

**Create a numeric version of a string categorical variable:**

```stata
encode village, generate(village_num)   // assigns a number to each category
```

> **Note:** Values of string variables must be enclosed in quotation marks in commands:
> `if sex == "Male"` (not `if sex == Male`)

---

## 9. Saving a Dataset

```stata
save "Class_exercise_clean.dta", replace
```

- `replace` overwrites the file if it already exists (without it, Stata will return an error if the file exists).

---

## 10. Data Management Commands

### Generating new variables

```stata
gen illiterate = 1 if educyear == 0          // conditional generation
gen total_exp = fertilizer + pesticide       // arithmetic
gen log_yield = log(prodloc) if prodloc > 0  // log transformation (avoid log(0))
```

**`egen`** — extended generate, for group statistics and other complex operations:

```stata
egen mean_age      = mean(age)
egen stdev_age     = std(age)
egen rank_yield    = rank(prodloc)
bysort village: egen avg_fert = mean(fertilizer)   // group mean
```

### Replacing values

```stata
replace sex_dummy = 0 if missing(sex_dummy)
replace age = . if age < 0                   // set invalid values to missing
```

### Labelling variables and values

```stata
label variable log_yield "Natural log of rice yield (kg)"

label define sex_lbl 0 "Female" 1 "Male"
label values male sex_lbl
```

### Sorting

```stata
sort age                   // ascending
gsort -age                 // descending
sort village farmerid      // sort by multiple variables
```

### Keeping and dropping variables/observations

```stata
keep age sex village prodloc                  // keep only these variables
drop hhid                                     // drop one variable
keep if age >= 18                             // keep observations by condition
drop if prodloc == 0                          // drop observations
```

### Tabulating and summarising

```stata
tabulate sex                                  // frequency table
tabulate sex, missing                         // include missing values
tabstat age educyear, statistics(mean sd min max n)
tabstat age, by(sex) statistics(mean sd n)
```

### Probit and logit

```stata
logit high_yield age educyear fertilizer male
probit high_yield age educyear fertilizer male
margins, dydx(*)                              // marginal effects
```

---

## 11. Graphs and Plots

Stata can produce a wide range of publication-quality graphs.

### Scatter plot

```stata
scatter educyear age, title("Age vs. Education") xtitle("Age") ytitle("Years of education")
```

### Scatter with fitted line

```stata
twoway (scatter educyear age, mcolor(navy%60)) ///
       (lfit educyear age, lcolor(red)), ///
       title("Age vs. Education with Linear Fit")
```

### Histogram

```stata
histogram fertilizer, frequency title("Fertilizer Expenditure")
```

### Kernel density plot

```stata
kdensity prodloc, normal title("Distribution of Rice Yield")
```

### Box plot

```stata
graph box log_yield, over(sex) title("Log Yield by Sex")
```

### Graph schemes

Stata offers several built-in visual styles:

```stata
set scheme s2color       // default coloured style
set scheme economist     // Economist magazine style
set scheme s1mono        // black-and-white
help schemes             // see all available options
```

---

## 12. Class Exercises

The following exercises use the **`Class_exercise.xls`** dataset (rice farming survey, Philippines). Work through the do-file `code/stata_class_exercise.do` to complete them.

1. Import the dataset `Class_exercise`
2. Summarise the data — find the mean, SD, min, and max of each variable
3. Find the correlation between age and education; plot their relationship
4. Create a kernel density (`kdensity`) plot of yield per acre
5. Generate a binary variable equal to 1 if yield per acre > 5,000 kg
6. Create a histogram of fertilizer expenditure
7. Create overlapping histograms of fertilizer expenditure for males and females
8. Generate the following new variables:
   - Total expenditure on fertilizer and pesticide
   - The natural log of yield
   - A numeric variable for sex called `male`
   - A dummy called `farmer` (primary occupation = farming)
   - A dummy called `ownland` (respondent owns their plot)
9. Create dummy variables for (a) each soil type and (b) each land type
10. Create a variable with the average fertilizer expenditure in each village
11. Test whether average log yield differs significantly between men and women
12. Regress log yield onto the variables you consider most relevant (at least three models)

---

*Notes prepared for the Winter School Program, ICAR-NIAP, March 2026.*
