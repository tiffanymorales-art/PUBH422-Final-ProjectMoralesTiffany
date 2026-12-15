# PUBH 422 - Final Project

## Association Between Physical Activity, BMI, and Hypertension: An Analysis of 2023 BRFSS Data

**Student:** Tiffany Morales

**Course:** PUBH 422 - Statistical Programming in Health Data Management and Visualization

**Instructor:** Dr. Lohuwa Mamudu

**Date:** December 2026

## Project Overview

This project examines the association between physical activity, body mass index (BMI), and hypertension using data from the 2023 Behavioral Risk Factor Surveillance System (BRFSS).

## Research Question

Is physical activity status associated with hypertension among adults participating in the 2023 BRFSS survey, and how does BMI differ between physically active and inactive respondents?

## Dataset

The original dataset was obtained from the Centers for Disease Control and Prevention (CDC).

Source: https://www.cdc.gov/brfss/annual_data/annual_2023.html

- Original observations: 433,323
- Original variables: 350
- Excluded observations: 58,003
- Final analytical sample: 375,320
- Selected variables: 6
- Percentage of observations retained: 86.61%

## Selected Variables

- Age
- Body Mass Index (BMI)
- Days of poor physical health
- Physical activity status
- Hypertension status
- Sex

## Statistical Methods

- Data management and cleaning
- Variable selection and recoding
- Descriptive statistics
- Frequency and proportion tables
- Univariate, bivariate, and multivariate visualizations
- Pearson correlation analysis
- Pearson chi-square test of independence
- Cramer's V effect size

## Key Findings

- The average BMI was 28.46 kg/m².
- 76.27% of respondents reported physical activity.
- 41.65% of respondents reported hypertension.
- Hypertension was reported by 38.06% of active respondents and 53.21% of inactive respondents.
- Pearson chi-square statistic: 6415.9
- Degrees of freedom: 1
- P-value: less than 2.2e-16
- Cramer's V: 0.1307

The results suggest a statistically significant but relatively weak association between physical activity and hypertension under conventional test assumptions.

## Repository Organization

- `data/`: CDC codebook
- `scripts/`: R analysis script
- `output/`: Cleaned dataset, statistical tables, and figures
- `Final_Report.Rmd`: R Markdown source report
- `Final_Report.html`: Completed HTML report
- `README.md`: Project documentation

## Software and Packages

- R
- RStudio
- haven
- dplyr
- ggplot2
- skimr
- corrplot
- rmarkdown
- knitr

## Reproducibility

The original BRFSS dataset is not included in this repository because of its large file size.

To obtain the original dataset:

1. Visit the CDC 2023 BRFSS data webpage.
2. Download the SAS Transport Format dataset.
3. Extract the ZIP file.
4. Place the extracted LLCP2023.XPT file inside a folder named LLCP2023XPT in the repository root.

The cleaned dataset is provided in output/clean_data.csv.

The R analysis script and R Markdown report are provided to support reproducibility.

## Limitations

The analysis uses self-reported, cross-sectional survey data. Missing observations were excluded through complete-case analysis. The results are unweighted and do not account for the complex BRFSS survey design. Therefore, the findings should not be interpreted as nationally representative estimates or evidence of causation.

## References

Centers for Disease Control and Prevention. 2023 BRFSS Survey Data and Documentation.

R Core Team. R: A Language and Environment for Statistical Computing.

Wickham, H. (2016). ggplot2: Elegant Graphics for Data Analysis. Springer.
