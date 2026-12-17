# Regression Diagnostics, Logistic Modeling & Decision Trees | R

**OLS & WLS · Breusch-Pagan Testing · Gaussian GLM · Logistic Regression · Decision Trees**

## Executive Overview

How do analysts choose a model, test its assumptions, and communicate statistical findings responsibly? This R case study adapts one academic exercise into two case studies: estimating professional baseball salaries and examining factors associated with childhood myopia. The emphasis is on analytical judgment, interpretable modeling, and reproducible reporting, **not** deployment-ready predictions.

## At a Glance

| Dimension | Details |
| --- | --- |
| Language | R |
| Packages | `ISLR`, `lmtest`, `tree`, `knitr` (Quarto report) |
| Techniques | OLS diagnostics, Breusch-Pagan, WLS, weighted GLM, logistic regression, regression and classification trees |
| Data | `Hitters` (baseball pay); supplied `myopia.csv` (0/1 outcome) |
| Outputs | Annotated R script, Quarto report, model diagnostics, tree plots |

## Case Study 1: Baseball Salary Modeling

Using the `ISLR::Hitters` data, I examined how baseball performance is associated with annual salary, starting with an OLS baseline, testing for heteroskedasticity, and estimating WLS and a weighted Gaussian GLM.

**Findings from the Original Report**
- **OLS R²:** 0.311 (in-sample, unweighted).
- **Breusch-Pagan Test:** BP = 15.456; p = 0.01699, suggesting nonconstant residual variance.
- **WLS R²:** 0.1747 (weighted measure; **not directly comparable** with OLS R²).
- **WLS and Weighted Gaussian GLM:** matching coefficients using the same model formula and weights.

**Analytical Takeaway:** Model assumptions matter. WLS changes how observations contribute to estimation; it should be accompanied by post-fit diagnostics, not automatically treated as a validated correction.

## Case Study 2: Logistic Regression for Myopia

I used a binary logistic model to examine associations between myopia and age, gender indicator, weekly sports/reading hours, and parental myopia. The user-supplied CSV codes `myopic` as **1 = yes** and **0 = no**.

**Conditional Associations from the Original Report**
- **Reading (per additional hour/week):** coefficient 0.799; odds ratio **2.22**.
- **Maternal myopia indicator:** coefficient 2.937; odds ratio **18.87**.

These values reflect estimated **odds ratios**, not changes in probability or causal effects. They are particularly important to describe carefully in health-related analysis.

## Case Study 3: Interpretable Tree Methods

- **Regression Tree:** partitions baseball player characteristics to estimate salary.
- **Classification Tree:** partitions activity and family-history characteristics to classify myopia status. The Quarto/R script converts the 0/1 outcome to an R **factor** so a true classification tree is fitted.

The original exercise did not include pruning, cross-validation, or holdout evaluation; thus, no out-of-sample performance is claimed.

## 📊 Statistical Visualizations & Model Diagnostics

This project uses R to visualize model assumptions, evaluate regression performance, and demonstrate predictive modeling techniques. The visualizations illustrate the progression from traditional regression to weighted estimation and decision-tree models.

### 1. OLS Regression | Residual Diagnostics
<img width="1017" height="661" alt="OLS Residuals vs Fitted" src="https://github.com/user-attachments/assets/836e23db-ede4-4d09-a46a-bda568e1be18" />

**Analytical Purpose:** Evaluate whether the Ordinary Least Squares (OLS) model satisfies regression assumptions.

**Key Findings:**
- The residual plot reveals systematic patterns that warrant further investigation.
- The Breusch-Pagan test produces a statistically significant result (p = 0.01699), indicating evidence of heteroskedasticity.
- Nonconstant error variance can affect the reliability of conventional OLS standard errors and statistical inference.

**Business Insight:** Identifying model limitations is essential for developing reliable compensation forecasts and interpreting relationships between player performance and salary.

### 2. Weighted Least Squares | Auxiliary Regression
<img width="840" height="801" alt="Auxiliary Regression for WLS" src="https://github.com/user-attachments/assets/a2fae8b7-b145-4bb0-9e76-b6e17282a713" />

**Analytical Purpose:** Examine how residual variation changes across predicted salary values to develop a weighting approach.

**Key Findings:**
- Absolute OLS residuals are modeled against fitted salary values.
- The auxiliary regression provides estimated residual magnitudes used to construct weights.
- Weighted Least Squares (WLS) adjusts the influence of observations during model estimation.

**Business Insight:** WLS demonstrates how alternative estimation techniques can address unequal error variance. Additional diagnostics are necessary to confirm whether the weighting approach adequately improves model assumptions.

### 3. Baseball Salary Regression Tree
<img width="907" height="447" alt="Baseball Salary Regression Tree" src="https://github.com/user-attachments/assets/20f8defb-aa4b-4bca-8f4c-333ea6784884" />

**Analytical Purpose:** Predict baseball player salaries using performance-related characteristics.

**Key Findings:**
- The regression tree segments players based on performance variables.
- Decision-tree models capture potentially nonlinear relationships without requiring a single linear equation.
- The model illustrates how combinations of performance characteristics can produce different predicted salary levels.

**Business Insight:** Regression trees provide an interpretable framework for exploring salary drivers and communicating model-based predictions to business stakeholders.

### 4. Myopia Classification Tree
<img width="947" height="442" alt="Myopia Classification Tree" src="https://github.com/user-attachments/assets/cb9bd831-82f6-4743-a078-b905b2228a66" />

**Analytical Purpose:** Classify childhood myopia outcomes using demographic, behavioral, and parental characteristics.

**Key Findings:**
- The classification tree evaluates variables including age, reading hours, sports participation, and parental myopia.
- Recursive splits create groups with different predicted myopia outcomes.
- The visual tree structure makes classification logic easier to interpret.

**Analytical Insight:** Classification trees demonstrate how predictive models can identify patterns in categorical outcomes. Model validation is necessary before evaluating their practical predictive reliability.

### Overall Analytical Takeaway

These visualizations demonstrate proficiency in:

- Regression diagnostics and statistical hypothesis testing
- Heteroskedasticity assessment and weighted regression
- Predictive modeling for continuous and categorical outcomes
- Decision-tree development and interpretation
- Translating technical model outputs into meaningful analytical insights

Together, these techniques demonstrate a structured approach to model development, evaluation, and interpretation using R.

## Repository Files

| Path | Purpose |
| --- | --- |
| `README.md` | Project context, findings, limitations, and reproducibility |
| `Regression Logistic Decision Trees.R` | Executable R analysis and plots |
| `Regression Logistic Decision Trees.qmd` | Quarto analytical report |
| `myopia.csv` | Supplied sample data, **only if redistribution is permitted** |

## Reproduce the Analysis

1. Install R, RStudio, and (for rendering) Quarto.
2. Install packages `ISLR`, `lmtest`, `tree`, and `knitr` if needed.
3. Place `myopia.csv` in the repository root if you have permission to distribute it, or obtain an authorized personal copy locally.
4. Open `Regression Logistic Decision Trees.R` in RStudio and run from the repository root. Alternatively, render `Regression Logistic Decision Trees.qmd`.

The R files were adapted from my January 16, 2026 coursework.

## Opportunities to Extend the Analysis

- Compare residual diagnostics and heteroskedasticity-robust standard errors.
- Test alternative WLS variance functions and inspect weighting stability.
- Assess logistic model calibration and out-of-sample classification performance.
- Cross-validate/prune both trees and compare their predictions with baseline models.

## Data Attribution

- [`Hitters` dataset, ISLR](https://rdrr.io/cran/ISLR/man/Hitters.html), salary in thousands of US dollars.
- [Myopia source dataset, `aplore3`](https://rdrr.io/cran/aplore3/man/myopia.html). This exercise uses a separately supplied **recoded CSV**; do not interchange the factor and numeric coding without checking.

*Findings are descriptive/model-based associations, not financial or medical recommendations.*

**Author:** Alexis Peartree
