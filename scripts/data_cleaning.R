# PUBH 422 - Final Project
# December 14, 2026
# Data Source: CDC BRFSS 2023

# Load required packages
library(haven)
library(dplyr)
library(ggplot2)
library(skimr)
library(corrplot)
library(knitr)

# Import raw dataset
brfss <- read_xpt("LLCP2023XPT/LLCP2023.XPT")

# Examine dataset dimensions
dim(brfss)

# Select variables for analysis
health_data <- brfss %>%
  select(
    `_AGE80`,
    `_BMI5`,
    PHYSHLTH,
    EXERANY2,
    BPHIGH6,
    SEXVAR
  )

# Examine selected variables
head(health_data)
summary(health_data)

# Examine categorical response codes
table(health_data$EXERANY2, useNA = "ifany")
table(health_data$BPHIGH6, useNA = "ifany")
table(health_data$SEXVAR, useNA = "ifany")
table(health_data$PHYSHLTH, useNA = "ifany")
# Clean and recode selected variables

clean_data <- health_data %>%
  mutate(
    Age = as.numeric(`_AGE80`),
    BMI = as.numeric(`_BMI5`) / 100,
    
    # Recode poor physical health days
    PhysicalHealthDays = case_when(
      PHYSHLTH == 88 ~ 0,
      PHYSHLTH %in% 1:30 ~ as.numeric(PHYSHLTH),
      TRUE ~ NA_real_
    ),
    
    # Recode physical activity
    PhysicalActivity = factor(
      EXERANY2,
      levels = c(1, 2),
      labels = c("Active", "Inactive")
    ),
    
    # Recode high blood pressure
    Hypertension = factor(
      BPHIGH6,
      levels = c(1, 3),
      labels = c("Yes", "No")
    ),
    
    # Label sex categories
    Sex = factor(
      SEXVAR,
      levels = c(1, 2),
      labels = c("Male", "Female")
    )
  ) %>%
  select(Age, BMI, PhysicalHealthDays,
         PhysicalActivity, Hypertension, Sex)

# Count missing values before removal
colSums(is.na(clean_data))

# Remove incomplete observations
clean_data <- clean_data[complete.cases(clean_data), ]

# Verify cleaned dataset
dim(clean_data)
summary(clean_data)
head(clean_data)

# Calculate number of excluded observations
nrow(brfss) - nrow(clean_data)
# Descriptive statistics for quantitative variables

quantitative_data <- clean_data %>%
  select(Age, BMI, PhysicalHealthDays)

descriptive_stats <- data.frame(
  Variable = names(quantitative_data),
  Mean = sapply(quantitative_data, mean),
  SD = sapply(quantitative_data, sd),
  Median = sapply(quantitative_data, median),
  Minimum = sapply(quantitative_data, min),
  Maximum = sapply(quantitative_data, max),
  Q1 = sapply(quantitative_data, quantile, probs = 0.25),
  Q3 = sapply(quantitative_data, quantile, probs = 0.75)
)

print(descriptive_stats)
# Frequency tables for categorical variables

frequency_table <- function(variable) {
  counts <- table(variable)
  
  data.frame(
    Category = names(counts),
    Count = as.numeric(counts),
    Proportion = round(as.numeric(prop.table(counts)), 4),
    Percentage = round(as.numeric(prop.table(counts)) * 100, 2)
  )
}

# Physical activity frequency
frequency_table(clean_data$PhysicalActivity)

# Hypertension frequency
frequency_table(clean_data$Hypertension)

# Sex frequency
frequency_table(clean_data$Sex)
# Univariate visualization 1: BMI distribution

plot1 <- ggplot(clean_data, aes(x = BMI)) +
  geom_histogram(binwidth = 2,
                 fill = "steelblue",
                 color = "white") +
  labs(
    title = "Distribution of Body Mass Index",
    x = "BMI (kg/m²)",
    y = "Number of Respondents"
  ) +
  theme_minimal()

print(plot1)
# Univariate visualization 2: Physical activity

plot2 <- ggplot(clean_data,
                aes(x = PhysicalActivity,
                    fill = PhysicalActivity)) +
  geom_bar() +
  scale_fill_manual(values = c(
    "Active" = "steelblue",
    "Inactive" = "darkorange"
  )) +
  labs(
    title = "Physical Activity Status",
    x = "Physical Activity",
    y = "Number of Respondents"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

print(plot2)
# Bivariate visualization 1: BMI and activity

plot3 <- ggplot(clean_data,
                aes(x = PhysicalActivity,
                    y = BMI,
                    fill = PhysicalActivity)) +
  geom_boxplot(alpha = 0.8) +
  scale_fill_manual(values = c(
    "Active" = "steelblue",
    "Inactive" = "darkorange"
  )) +
  labs(
    title = "BMI by Physical Activity Status",
    x = "Physical Activity",
    y = "BMI (kg/m²)"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

print(plot3)
# Bivariate visualization 2: Activity and hypertension

plot4 <- ggplot(clean_data,
                aes(x = PhysicalActivity,
                    fill = Hypertension)) +
  geom_bar(position = "fill") +
  scale_fill_manual(values = c(
    "Yes" = "darkorange",
    "No" = "steelblue"
  )) +
  scale_y_continuous(labels = scales::percent) +
  labs(
    title = "Hypertension by Physical Activity Status",
    x = "Physical Activity",
    y = "Percentage of Respondents",
    fill = "Hypertension"
  ) +
  theme_minimal()

print(plot4)
# Multivariate visualization 1

plot5 <- ggplot(clean_data,
                aes(x = PhysicalActivity,
                    y = BMI,
                    fill = PhysicalActivity)) +
  geom_boxplot() +
  facet_wrap(~ Sex) +
  scale_fill_manual(values = c(
    "Active" = "steelblue",
    "Inactive" = "darkorange"
  )) +
  labs(
    title = "BMI by Physical Activity and Sex",
    x = "Physical Activity",
    y = "BMI (kg/m²)"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

print(plot5)
# Multivariate visualization 2

plot6 <- ggplot(clean_data,
                aes(x = PhysicalActivity,
                    fill = Hypertension)) +
  geom_bar(position = "fill") +
  facet_wrap(~ Sex) +
  scale_fill_manual(values = c(
    "Yes" = "darkorange",
    "No" = "steelblue"
  )) +
  scale_y_continuous(labels = scales::percent) +
  labs(
    title = "Hypertension by Physical Activity and Sex",
    x = "Physical Activity",
    y = "Percentage of Respondents",
    fill = "Hypertension"
  ) +
  theme_minimal()

print(plot6)
# Correlation matrix for quantitative variables

correlation_matrix <- cor(
  clean_data %>%
    select(Age, BMI, PhysicalHealthDays)
)

print(correlation_matrix)

corrplot(
  correlation_matrix,
  method = "color",
  type = "upper",
  addCoef.col = "black",
  tl.col = "black",
  tl.srt = 45,
  diag = FALSE
)
# Inferential statistical analysis

# Create contingency table
activity_hypertension <- table(
  clean_data$PhysicalActivity,
  clean_data$Hypertension
)

print(activity_hypertension)

# Calculate percentages within activity groups
round(prop.table(activity_hypertension, 1) * 100, 2)

# Perform Pearson chi-square test
chi_result <- chisq.test(
  activity_hypertension,
  correct = FALSE
)

print(chi_result)

# Check expected cell counts
print(chi_result$expected)

# Calculate effect size (Cramer's V)
cramers_v <- sqrt(
  as.numeric(chi_result$statistic) /
    (sum(activity_hypertension) *
       (min(dim(activity_hypertension)) - 1))
)

print(cramers_v)
# Create output folders
dir.create("output", showWarnings = FALSE)

dir.create("output/figures",
           showWarnings = FALSE)

# Save cleaned dataset
write.csv(clean_data,
          "output/clean_data.csv",
          row.names = FALSE)

# Save descriptive statistics
write.csv(descriptive_stats,
          "output/descriptive_statistics.csv",
          row.names = FALSE)

# Save contingency table
write.csv(as.data.frame.matrix(activity_hypertension),
          "output/activity_hypertension.csv")

# Save all six ggplot visualizations
for (i in 1:6) {
  ggsave(
    filename = paste0("output/figures/plot", i, ".png"),
    plot = get(paste0("plot", i)),
    width = 8,
    height = 6,
    dpi = 300
  )
}

# Save correlation matrix visualization
png("output/figures/correlation_matrix.png",
    width = 2400,
    height = 1800,
    res = 300)

corrplot(
  correlation_matrix,
  method = "color",
  type = "upper",
  addCoef.col = "black",
  tl.col = "black",
  tl.srt = 45,
  diag = FALSE
)

dev.off()

# Verify saved files
list.files("output", recursive = TRUE)
# Base R histogram of BMI
hist(
  clean_data$BMI,
  breaks = 40,
  main = "Distribution of Body Mass Index",
  xlab = "BMI (kg/m2)",
  ylab = "Frequency",
  col = "steelblue",
  border = "white"
)
# Save base R histogram
png("output/figures/base_histogram.png",
    width = 2400,
    height = 1800,
    res = 300)

hist(
  clean_data$BMI,
  breaks = 40,
  main = "Distribution of Body Mass Index",
  xlab = "BMI (kg/m2)",
  ylab = "Frequency",
  col = "steelblue",
  border = "white"
)

dev.off()
