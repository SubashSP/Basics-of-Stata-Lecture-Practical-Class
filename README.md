# Basics of Stata — Lecture & Practical Class

> **Workshop:** Winter School on *Advanced Tools for Impact Assessment of Agricultural Technologies and Policy Analysis*  
> **Venue:** ICAR–National Institute of Agricultural Economics and Policy Research (NIAP)  
> **Dates:** March 10–30, 2026

---

## 📚 Overview

This repository contains all materials for the **Introduction to Stata** lecture and hands-on practical session. By the end of this class, students will be able to:

- Navigate the Stata interface and understand its core windows
- Import, describe, and browse datasets
- Produce descriptive statistics and frequency tables
- Create scatter plots, histograms, and kernel density plots
- Generate and label new variables (continuous, binary, dummy)
- Run correlations, t-tests, and OLS regression
- Export results to Word and Excel using `esttab` and `outreg2`

---

## 🗂️ Repository Structure

```
stata-basics/
│
├── README.md                        ← You are here
│
├── lecture-notes/
│   └── Stata_Introduction.md        ← Full lecture notes (Markdown)
│
├── code/
│   └── stata_class_exercise.do      ← Annotated do-file (12 exercises)
│
├── data/
│   └── Class_exercise.xls           ← Rice farming survey data (Philippines)
│
└── outputs/                         ← Placeholder for your results
    └── .gitkeep
```

---

## 📊 Dataset

**`Class_exercise.xls`** — Rice Farming Survey, Philippines

| Feature | Detail |
|---------|--------|
| Unit of observation | Farm plot (farmer–season) |
| Key variables | `farmerid`, `season`, `village`, `age`, `sex`, `educyear`, `area`, `soiltype`, `tenure`, `prodloc`, `price`, `fertilizer`, `pesticide`, `hiredlabor` |
| Outcome variable | `prodloc` — rice production per plot (kg) |

---

## 🔢 Exercises at a Glance

| # | Exercise | Key Commands |
|---|----------|--------------|
| 0 | Setup: log file & working directory | `log using`, `cd` |
| 1 | Import dataset | `import excel`, `describe`, `browse` |
| 2 | Descriptive statistics | `summarize`, `tabulate`, `tabstat` |
| 3 | Correlation & scatter plot | `correlate`, `pwcorr`, `scatter`, `twoway lfit` |
| 4 | Kernel density plot of yield | `kdensity`, `set scheme` |
| 5 | Binary indicator for high yield | `generate`, `label variable`, `label values` |
| 6 | Histogram of fertilizer | `histogram` |
| 7 | Overlapping histograms by sex | `twoway histogram` |
| 8 | Generate new variables | `generate`, `log()`, string-to-numeric |
| 9 | Dummy variables | manual dummies, `tabulate, gen()` |
| 10 | Village-level averages | `bysort`, `egen mean()` |
| 11 | T-test by sex | `ttest`, `graph box` |
| 12 | OLS regression (3 models) | `regress`, `esttab`, `outreg2`, `vif`, `rvfplot` |
| 13 | Bonus commands | `encode`, `areg`, `i.` prefix, macros |

---

## 🚀 Getting Started

### 1. Clone this repository

```bash
git clone https://github.com/YOUR-USERNAME/stata-basics.git
```

### 2. Set your working directory in Stata

Open Stata and change the working directory to the cloned folder:

```stata
cd "C:\path\to\stata-basics"
```

> **Tip:** Avoid spaces in folder names — use underscores instead.

### 3. Open the do-file

```stata
doedit code/stata_class_exercise.do
```

Or open it from the Stata toolbar: **Window → Do-file Editor → Open**.

### 4. Run the exercises

You can run all exercises at once (Ctrl+D / Cmd+Shift+D) or highlight individual blocks and run them section by section.

---

## 📦 Required Stata Packages

The following user-written packages are used in Exercise 12. Install them once with:

```stata
ssc install estout    // for esttab (regression tables)
ssc install outreg2   // for exporting tables to Word/Excel
```

---

## 📋 Prerequisites

- Stata 14 or later (any flavour: IC, SE, MP)
- No prior Stata knowledge assumed
- Basic familiarity with spreadsheet data is helpful

---

## 📝 Lecture Notes

Full lecture notes are available in [`lecture-notes/Stata_Introduction.md`](lecture-notes/Stata_Introduction.md). They cover:

- The Stata computing environment
- Core commands: `help`, `search`, `findit`
- Importing, browsing, and saving data
- Do-files and log files
- Variable types (string vs. numeric)
- Data management: `gen`, `replace`, `sort`, `keep`, `drop`
- Regression, graphs, and dummy variable creation

---

## 🤝 Contributing

This material is intended for classroom use. If you spot a bug or want to suggest an improvement, please open an issue or submit a pull request.

---

## 📄 License

These teaching materials are shared for educational purposes. The dataset is from a rice farming survey in the Philippines and is used solely for instructional demonstration.
