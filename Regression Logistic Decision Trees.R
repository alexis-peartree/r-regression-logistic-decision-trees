# Basic Regression, Logistic Modeling & Decision Trees in R
# Alexis Peartree | Portfolio adaptation of ITEC 621 Exercise 3 (2026-01-16)
# Required: ISLR, lmtest, tree. Run from the directory containing myopia.csv.

required <- c("ISLR", "lmtest", "tree")
missing_packages <- required[!vapply(required, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_packages)) stop("Install packages: ", paste(missing_packages, collapse = ", "))

# Case study A: Baseball salary modeling
library(ISLR)
Hitters_clean <- na.omit(ISLR::Hitters)
formula_salary <- Salary ~ AtBat + Hits + Walks + PutOuts + Assists + HmRun
fit_ols <- lm(formula_salary, data = Hitters_clean)
cat("OLS model (salary in $1,000s):\n")
print(summary(fit_ols))
cat("Breusch-Pagan test:\n")
print(lmtest::bptest(fit_ols))
plot(fit_ols, which = 1)

# Auxiliary regression models size of OLS residuals as a function of fitted salary.
abs_res <- abs(residuals(fit_ols))
fitted_ols <- fitted(fit_ols)
fit_absres <- lm(abs_res ~ fitted_ols)
plot(fitted_ols, abs_res, xlab = "Fitted salary (OLS, $1,000s)",
     ylab = "Absolute OLS residuals", main = "Auxiliary regression for WLS")
abline(fit_absres, col = "red", lwd = 2)

# Positive safeguard prevents zero or negative estimated residual scales.
estimated_scale <- pmax(abs(fitted(fit_absres)), 1e-6)
wts <- 1 / estimated_scale^2
fit_wls <- lm(formula_salary, data = Hitters_clean, weights = wts)
fit_wglm <- glm(formula_salary, data = Hitters_clean,
                weights = wts, family = gaussian())
cat("WLS estimates:\n")
print(summary(fit_wls))
cat("Weighted Gaussian GLM estimates:\n")
print(summary(fit_wglm))
cat("BP test on WLS residuals (diagnostic, not proof of correction):\n")
print(lmtest::bptest(fit_wls))

# Case study B: Myopia logistic modeling
if (!file.exists("myopia.csv")) stop("Place myopia.csv next to this script.")
myopia <- read.csv("myopia.csv", row.names = 1, check.names = TRUE)
needed <- c("myopic", "age", "female", "sports.hrs", "read.hrs", "mommy", "dadmy")
if (!all(needed %in% names(myopia))) stop("myopia.csv is missing required columns.")
if (!all(na.omit(myopia$myopic) %in% c(0, 1))) stop("myopic must be coded 0/1.")
myopia <- na.omit(myopia[, needed])

formula_myopia <- myopic ~ age + female + sports.hrs + read.hrs + mommy + dadmy
fit_logit <- glm(formula_myopia, family = binomial(link = "logit"), data = myopia)
cat("Logistic regression:\n")
print(summary(fit_logit))
odds_table <- cbind(log_odds = coef(fit_logit), odds_ratio = exp(coef(fit_logit)))
print(round(odds_table, 3))

# Case study C: Trees; a factor response is REQUIRED for classification.
fit_tree_salary <- tree::tree(formula_salary, data = Hitters_clean)
plot(fit_tree_salary)
text(fit_tree_salary, pretty = 0)
title("Baseball Salary Regression Tree")

myopia$myopic_class <- factor(myopia$myopic, levels = c(0, 1), labels = c("No", "Yes"))
formula_class <- myopic_class ~ age + female + sports.hrs + read.hrs + mommy + dadmy
fit_tree_myopia <- tree::tree(formula_class, data = myopia)
plot(fit_tree_myopia)
text(fit_tree_myopia, pretty = 0)
title("Myopia Classification Tree")

# Educational models only: no holdout evaluation, calibration, or cross-validation.
