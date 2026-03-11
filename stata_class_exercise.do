/*******************************************************************************
*
*  STATA PRACTICAL CLASS — Introduction to Data Analysis
*  -------------------------------------------------------
*  Dataset : Class_exercise.xls  (Rice Farming Survey, Philippines)
*  Author  : See lecture notes
*  Updated : March 2026
*
*  Variables in dataset:
*    farmerid   season     country     district    village
*    age        sex        educyear    primoccup   secoccup
*    landtype   area       soiltype    tenure      irrigsource
*    areaws     areads     crop        prodloc     price
*    ricevar    mvtv       cem         plantmonth  plantweek
*    harvestmonth  harvestweek  maturity  seedplant
*    fertilizer pesticide  hiredlabor  others
*
*  INSTRUCTIONS
*  ------------
*  1. Change the working directory in Part 0 to match your own file path.
*  2. Run the file section by section (highlight a block → Ctrl+D / Cmd+D).
*  3. Each exercise block can also be run independently after the setup.
*
*******************************************************************************/


/*******************************************************************************
*  PART 0: SETUP
*******************************************************************************/

** Start a log file to record all output from this session
log using stata_class_exercise, replace

** ─── SET YOUR WORKING DIRECTORY ──────────────────────────────────────────────
** Replace the path below with the folder where your files are saved.
** Avoid spaces in folder names; use underscores instead.
**
**   Windows example:  cd "C:\Users\YourName\Desktop\Stata_Basics"
**   Mac/Linux example: cd "/Users/YourName/Desktop/Stata_Basics"
** ─────────────────────────────────────────────────────────────────────────────
cd "CHANGE_THIS_PATH"

** Confirm the directory was set correctly
pwd


/*******************************************************************************
*  EXERCISE 1: IMPORT THE DATASET
*******************************************************************************/

** Import the Excel file "Class_exercise"
** The 'firstrow' option tells Stata that the first row contains variable names
import excel "Class_exercise.xls", sheet("Sheet1") firstrow clear

** Alternative: if you already have a .dta Stata file, use:
*  use Class_exercise, clear

** Always check your data after importing
** 'describe' gives you variable names, types, and labels
describe

** 'browse' opens the data editor so you can visually inspect the data
browse

** Check the number of observations and variables
count


/*******************************************************************************
*  EXERCISE 2: SUMMARIZE THE DATA
*  Goal: See the mean, standard deviation, min, and max of each variable
*******************************************************************************/

** 'summarize' (or 'sum') gives descriptive statistics for all numeric variables
summarize

** For more detail (including percentiles), add the 'detail' option
** Here we focus on the key continuous variables
summarize age educyear area prodloc price fertilizer pesticide hiredlabor, detail

** NOTE:
**   'prodloc'    = rice yield in kg
**   'area'       = plot size in hectares
**   'fertilizer', 'pesticide', 'hiredlabor', 'others' = expenditures (USD)

** For categorical/string variables, use 'tabulate' instead of 'summarize'
tabulate sex
tabulate primoccup
tabulate landtype
tabulate soiltype
tabulate tenure
tabulate season


/*******************************************************************************
*  EXERCISE 3: CORRELATION AND SCATTER PLOT
*  Goal: Find the correlation between age and education, and plot it
*******************************************************************************/

** If educyear is stored as a string, convert it first:
*  destring educyear, replace

** Correlation between age and years of education
correlate age educyear
pwcorr age educyear, sig

** Full correlation matrix for several variables at once
pwcorr age educyear area prodloc fertilizer, sig

** Scatter plot: age (x-axis) vs. years of education (y-axis)
scatter educyear age, ///
    title("Relationship Between Age and Years of Education") ///
    xtitle("Age (years)") ///
    ytitle("Years of Education") ///
    mcolor(navy) msize(small)

** Scatter plot with a linear fit line
twoway (scatter educyear age, mcolor(navy%60) msize(small)) ///
       (lfit    educyear age, lcolor(red) lwidth(medium)), ///
    title("Age vs. Years of Education") ///
    xtitle("Age (years)") ///
    ytitle("Years of Education") ///
    legend(label(1 "Observations") label(2 "Linear fit"))

** QUESTION: Is the relationship positive or negative? Is it strong or weak?


/*******************************************************************************
*  EXERCISE 4: KERNEL DENSITY PLOT OF YIELD PER ACRE
*  Goal: Visualise the distribution of rice yield
*******************************************************************************/

** 'prodloc' = total production per plot (kg)
** 'area'    = plot size (hectares)
** Generate a yield-per-acre variable for plotting (also used in Exercise 5)
generate yield_acre = prodloc / area

** Kernel density plot — 'normal' overlays a normal curve for comparison
kdensity yield_acre, ///
    normal ///
    title("Kernel Density of Yield per Acre") ///
    xtitle("Yield per Acre (kg)") ///
    ytitle("Density") ///
    lcolor(blue) ///
    legend(label(1 "Kernel density") label(2 "Normal distribution"))

** Explore different graph colour schemes
set scheme s2color
kdensity yield_acre, normal title("Yield per Acre — s2color scheme")

set scheme economist
kdensity yield_acre, normal title("Yield per Acre — Economist scheme")

** To see all available schemes: help schemes
** Reset to a clean scheme for the rest of the class
set scheme s2color

** QUESTION: Is yield per acre normally distributed? What does the shape tell you?


/*******************************************************************************
*  EXERCISE 5: GENERATE A BINARY INDICATOR FOR HIGH YIELD
*  Goal: Create a dummy variable = 1 if yield per acre > 5,000 kg, else 0
*******************************************************************************/

** yield_acre was created in Exercise 4
generate high_yield = (yield_acre > 5000) if !missing(yield_acre)

** How many plots have high yield?
tabulate high_yield

** Label the variable and its values for clarity
label variable high_yield "Yield above 5,000 kg per acre (1=Yes, 0=No)"
label define high_yield_lbl 0 "No" 1 "Yes"
label values high_yield high_yield_lbl

tabulate high_yield

** NOTE: Based on this dataset, very few (or no) plots exceed 5,000 kg/acre.
**       This threshold is intentionally ambitious to illustrate dummy creation.

** QUESTION: What share of plots exceed 5,000 kg per acre?


/*******************************************************************************
*  EXERCISE 6: SIMPLE HISTOGRAM OF FERTILIZER EXPENDITURE
*******************************************************************************/

** If fertilizer is stored as a string: destring fertilizer, replace

histogram fertilizer, ///
    frequency ///
    title("Distribution of Fertilizer Expenditure") ///
    xtitle("Fertilizer Expenditure (USD)") ///
    ytitle("Number of Farmers") ///
    color(teal%70)

** QUESTION: Is fertilizer expenditure skewed? In which direction?


/*******************************************************************************
*  EXERCISE 7: HISTOGRAM OF FERTILIZER BY SEX (OVERLAPPING)
*  Goal: Compare fertilizer expenditure for male and female farmers
*******************************************************************************/

** Check the unique values of the sex variable
tabulate sex

twoway (histogram fertilizer if sex == "Male",   color(blue%40) frequency) ///
       (histogram fertilizer if sex == "Female", color(red%40)  frequency), ///
    title("Fertilizer Expenditure by Sex") ///
    xtitle("Fertilizer Expenditure (USD)") ///
    ytitle("Number of Farmers") ///
    legend(label(1 "Male") label(2 "Female"))

** QUESTION: Do male and female farmers spend different amounts on fertilizer?


/*******************************************************************************
*  EXERCISE 8: GENERATE NEW VARIABLES
*  Goal: Create several useful variables for subsequent analysis
*******************************************************************************/

** ── 8a. Total agro-chemical expenditure ──────────────────────────────────────
generate total_agrochem = fertilizer + pesticide
label variable total_agrochem "Total fertilizer + pesticide expenditure (USD)"
summarize total_agrochem

** ── 8b. Log of yield ──────────────────────────────────────────────────────────
** Log is useful when a variable is right-skewed.
** log(0) is undefined, so we check for zeros first.
tabulate prodloc if prodloc == 0
generate log_yield = log(prodloc) if prodloc > 0
label variable log_yield "Natural log of rice yield (kg)"
summarize log_yield, detail

** ── 8c. Binary variable: male ─────────────────────────────────────────────────
** 'sex' is a string variable ("Male" / "Female"); create a numeric binary
generate male = (sex == "Male") if !missing(sex)
label variable male "Sex: Male (1=Male, 0=Female)"
label define male_lbl 0 "Female" 1 "Male"
label values male male_lbl
tabulate sex male    // cross-check the conversion

** ── 8d. Binary variable: farmer ───────────────────────────────────────────────
tabulate primoccup    // inspect categories first
generate farmer = (primoccup == "farming") if !missing(primoccup)
label variable farmer "Primary occupation is farming (1=Yes, 0=No)"
label define farmer_lbl 0 "Not farmer" 1 "Farmer"
label values farmer farmer_lbl
tabulate primoccup farmer    // cross-check

** ── 8e. Binary variable: ownland ─────────────────────────────────────────────
tabulate tenure       // inspect categories first
generate ownland = (tenure == "Owned") if !missing(tenure)
label variable ownland "Farmer owns the land (1=Yes, 0=No)"
label define ownland_lbl 0 "Does not own" 1 "Owns land"
label values ownland ownland_lbl
tabulate tenure ownland    // cross-check


/*******************************************************************************
*  EXERCISE 9: CREATE DUMMY VARIABLES
*  Goal: One dummy per soil type; one dummy per land type
*******************************************************************************/

** ── 9a. Dummies for each soil type ───────────────────────────────────────────
tabulate soiltype    // check categories

** Method 1: Manual generation (good for learning what dummies are)
generate soil_clay      = (soiltype == "Clay")       if !missing(soiltype)
generate soil_loam      = (soiltype == "Loam")       if !missing(soiltype)
generate soil_sandy     = (soiltype == "Sandy")      if !missing(soiltype)
generate soil_sandyloam = (soiltype == "Sandy loam") if !missing(soiltype)

label variable soil_clay      "Soil type: Clay (1=Yes)"
label variable soil_loam      "Soil type: Loam (1=Yes)"
label variable soil_sandy     "Soil type: Sandy (1=Yes)"
label variable soil_sandyloam "Soil type: Sandy loam (1=Yes)"

** Verify: the four dummies should sum to 1 for every observation
generate soilcheck = soil_clay + soil_loam + soil_sandy + soil_sandyloam
tabulate soilcheck    // should show only value = 1
drop soilcheck

** Method 2: Automatic generation (useful for many categories)
*  tabulate soiltype, gen(soil_d)

** ── 9b. Dummies for each land type ───────────────────────────────────────────
tabulate landtype

generate land_lowland = (landtype == "Lowland") if !missing(landtype)
generate land_medium  = (landtype == "Medium")  if !missing(landtype)
generate land_upland  = (landtype == "Upland")  if !missing(landtype)

label variable land_lowland "Land type: Lowland (1=Yes)"
label variable land_medium  "Land type: Medium elevation (1=Yes)"
label variable land_upland  "Land type: Upland (1=Yes)"

generate landcheck = land_lowland + land_medium + land_upland
tabulate landcheck    // should show only value = 1
drop landcheck

** IMPORTANT: In regression, always omit one dummy category per group
** (the "base" or "reference" category) to avoid perfect multicollinearity.
** Example: include soil_loam, soil_sandy, soil_sandyloam; omit soil_clay.


/*******************************************************************************
*  EXERCISE 10: VILLAGE-LEVEL AVERAGE FERTILIZER EXPENDITURE
*  Goal: Create a variable = average fertilizer expenditure for each village
*******************************************************************************/

** 'bysort' + 'egen' is the standard Stata approach for group statistics
bysort village: egen avg_fert_village = mean(fertilizer)
label variable avg_fert_village "Average fertilizer expenditure in the village (USD)"

** Check: all farmers in the same village should have the same value
sort village
list village fertilizer avg_fert_village in 1/15

** Village-level summary
bysort village: summarize avg_fert_village if _n == 1

** QUESTION: Which villages have the highest/lowest average fertilizer expenditure?
** How might this village-level variable be used as a control in a regression?


/*******************************************************************************
*  EXERCISE 11: T-TEST OF LOG YIELD BY SEX
*  Goal: Test whether average log yield differs significantly between men and women
*******************************************************************************/

** Means by sex
tabstat log_yield, by(sex) statistics(mean sd n)

** Box plot to visualise the difference
graph box log_yield, over(sex) ///
    title("Log Yield by Sex") ///
    ytitle("Log of Yield (kg)") ///
    note("Whiskers show 1.5 × IQR")

** Two-sample t-test (unequal variances — the safer default)
ttest log_yield, by(male) unequal

** H0: mean log yield (men) = mean log yield (women)
** If p-value < 0.05, reject H0 → the means are statistically different

** QUESTION: Is the difference statistically significant at the 5% level?
** What does this tell us about gender differences in rice productivity?


/*******************************************************************************
*  EXERCISE 12: OLS REGRESSION ANALYSIS
*  Goal: Regress log yield on relevant explanatory variables (three models)
*******************************************************************************/

** ── 12a. Define variable groups with global macros ───────────────────────────
** Using macros makes it easy to update variable lists in one place
global baseline   age educyear area fertilizer pesticide hiredlabor
global controls   male farmer ownland avg_fert_village
global geo_dummies land_lowland land_medium soil_loam soil_sandy soil_sandyloam

** NOTE: land_upland and soil_clay are omitted as the reference categories

** ── 12b. Model 1: Baseline inputs only ───────────────────────────────────────
quietly reg log_yield $baseline
estimates store m1, title("Model 1: Baseline")

** ── 12c. Model 2: Add household characteristics ──────────────────────────────
quietly reg log_yield $baseline $controls
estimates store m2, title("Model 2: + Household controls")

** ── 12d. Model 3: Full model with geographic/agro-ecological controls ────────
quietly reg log_yield $baseline $controls $geo_dummies
estimates store m3, title("Model 3: Full model")

** ── 12e. Display models side-by-side with esttab ────────────────────────────
** Install once if needed:  ssc install estout
esttab m1 m2 m3, ///
    cells(b(star fmt(%9.3f)) se(par fmt(%9.3f))) ///
    stats(r2_a N, fmt(%9.3f %9.0g) labels("Adj. R-squared" "Observations")) ///
    legend label collabels(none) ///
    varlabels(_cons Constant) ///
    title("OLS Regression Results: Determinants of Log Rice Yield") ///
    note("Standard errors in parentheses. * p<0.10, ** p<0.05, *** p<0.01")

** ── 12f. Export table to Word/Excel with outreg2 ────────────────────────────
** Install once if needed:  ssc install outreg2
quietly reg log_yield $baseline
outreg2 using yield_regression, cttop(Model 1) excel word lab(proper) dec(3) replace

quietly reg log_yield $baseline $controls
outreg2 using yield_regression, cttop(Model 2) excel word lab(proper) dec(3) append

quietly reg log_yield $baseline $controls $geo_dummies
outreg2 using yield_regression, cttop(Model 3) excel word lab(proper) dec(3) append

** Output file 'yield_regression.doc' / '.xls' will appear in your working directory

** ── 12g. Robustness: Interaction effect ──────────────────────────────────────
** Does the return to fertilizer differ for male vs. female farmers?
reg log_yield $baseline $controls $geo_dummies c.fertilizer#male

** ── 12h. Post-regression diagnostics ────────────────────────────────────────
quietly reg log_yield $baseline $controls $geo_dummies

** Residual-versus-fitted plot (checks for heteroskedasticity)
rvfplot, yline(0) title("Residuals vs. Fitted Values")

** Variance inflation factors (VIF) — values > 10 suggest multicollinearity
vif

** QUESTIONS:
**   - Which variables are most strongly associated with log yield?
**   - Are the coefficient signs what you would expect?
**   - Is there evidence of multicollinearity or heteroskedasticity?


/*******************************************************************************
*  PART 13: BONUS COMMANDS
*******************************************************************************/

** ── Using the i. prefix for categorical variables in regression ──────────────
** Stata automatically drops one category as the base
reg log_yield age area i.male i.farmer i.ownland

** ── Interaction terms ─────────────────────────────────────────────────────────
** Continuous × binary interaction
reg log_yield $baseline c.fertilizer#i.male

** ── Encode: create a numeric ID from a string variable ───────────────────────
** Useful for xtset (panel data) or absorb() in areg
encode village, gen(village_num)
tabulate village_num, missing

** ── Fixed-effects regression (controlling for village) ───────────────────────
** Absorbs all time-invariant village characteristics
areg log_yield $baseline $controls, absorb(village_num)

** ── Explore graph schemes ─────────────────────────────────────────────────────
help schemes


/*******************************************************************************
*  CLOSE LOG FILE
*******************************************************************************/

log close


/*******************************************************************************
*  FUN COMMANDS (optional — uncomment to use, requires internet connection)
*******************************************************************************/

*  ssc install dadjoke
*  dadjoke

*  ssc install motivate
*  motivate

*  ssc install nicewords
*  nicewords, smiley

*  ssc install heart
*  heart, scatter

** ── GOOD LUCK! ──
