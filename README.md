# Life Expectancy Data Analysis

## Overview

This project analyzes global life expectancy data to understand how health, socioeconomic, and development-related factors influence longevity across countries.

The analysis covers data cleaning, exploratory data analysis (EDA), statistical analysis, feature engineering, dimensionality reduction, and predictive modeling using R.

## Dataset

- **Source:** Kaggle – Life Expectancy (WHO) Dataset
- **Time Period:** 2000–2015
- **Records:** 2,938
- **Attributes:** 22
- **Target Variable:** Life Expectancy

The dataset contains health and socioeconomic indicators including schooling, adult mortality, GDP, BMI, HIV/AIDS prevalence, income composition of resources, and development status.

## Tools & Technologies

- **Language:** R
- **Data Manipulation:** dplyr
- **Data Visualization:** ggplot2, corrplot
- **Machine Learning:** caret, rpart
- **Techniques:** EDA, Statistical Analysis, Hypothesis Testing, PCA, Linear Regression, Decision Tree Regression

## Data Cleaning & Preprocessing

The dataset was prepared for analysis by:

- Identifying and handling missing values using mean imputation
- Checking for duplicate records
- Converting development status into a categorical variable
- Standardizing numerical features for PCA
- Preparing structured training and testing datasets

## Exploratory Data Analysis

EDA was performed to understand distributions, patterns, and relationships between variables.

The analysis included:

- Distribution of life expectancy
- Comparison of developed and developing countries
- Relationship between schooling and life expectancy
- Correlation analysis of important socioeconomic and health indicators

## Statistical Analysis

Statistical techniques were used to evaluate relationships within the data.

Key results include:

- **Mean Life Expectancy:** 69.22 years
- **Standard Deviation:** 9.50 years
- **Schooling vs. Life Expectancy Correlation:** ~0.71
- A hypothesis test showed a statistically significant relationship between schooling and life expectancy
- A 95% confidence interval was calculated for mean life expectancy

## Machine Learning

Two regression approaches were explored:

### Multiple Linear Regression

Used to model life expectancy using health and socioeconomic indicators.

### Decision Tree Regression

Used to capture nonlinear relationships and provide interpretable decision rules.

The dataset was divided into:

- **80% Training Data**
- **20% Testing Data**

## Model Performance

The linear regression predictions were evaluated using:

- **RMSE:** 4.0719 years
- **R²:** 0.8245

The results indicate that the model captured a substantial portion of the variation in life expectancy within the analyzed dataset.

## Key Insights

- Schooling showed a strong positive relationship with life expectancy.
- Higher income composition was associated with higher life expectancy.
- Adult mortality showed a strong negative relationship with life expectancy.
- HIV/AIDS prevalence was negatively associated with life expectancy.
- Developed countries generally showed higher life expectancy than developing countries.
- Life expectancy appears to be influenced by a combination of educational, economic, and health-related factors rather than a single variable.

## Repository Contents

| File | Description |
|------|-------------|
| `life_expectancy_analysis.R` | Complete R analysis and modeling code |
| `Life Expectancy Data.csv` | Dataset used for the analysis |
| `LifeExpectancy_Report.pdf` | Detailed project report |
| `Life-Expectancy-Data-Analysis.pptx` | Project presentation |

## How to Run

1. Clone or download this repository.
2. Open `life_expectancy_analysis.R` in R or RStudio.
3. Keep `Life Expectancy Data.csv` in the same working directory.
4. Install the required R packages if they are not already installed:

```r
install.packages(c("dplyr", "ggplot2", "corrplot", "caret", "rpart", "rpart.plot"))
```

5. Run the script from top to bottom.

## Author

**Jashandeep Kaur**  
BCA – Data Science, UPES
