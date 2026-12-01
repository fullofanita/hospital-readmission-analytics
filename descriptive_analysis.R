# Title: Hosptial Readmission Analysis 
# Descriptive Statistical analysis using R

# Import library
library(readr)

# Import CSV
diabetic_data <- read_csv("Hospital-Readmission-Analytics/Original Data/diabetic_data.csv")

# View Data set
View(diabetic_data)

# Display the first six observations.
head(diabetic_data, 10)

# Determine the number of rows.
nrow(diabetic_data)

# Determine the number of columns.
ncol(diabetic_data)

# Display all column names
names(diabetic_data)

# Inspect the dataset structure and variable types.
str(diabetic_data)

# Generate an overall statistical summary.
summary(diabetic_data)

# Numerical Descriptive stats

# Calculate the mean length of hospital stay.
mean(diabetic_data$time_in_hospital, na.rm = TRUE)

# Calculate the median length of hospital stay.
median(diabetic_data$time_in_hospital, na.rm = TRUE)

# Calculate the minimum length of hospital stay.
min(diabetic_data$time_in_hospital, na.rm = TRUE)

# Calculate the maximum length of hospital stay.
max(diabetic_data$time_in_hospital, na.rm = TRUE)

# Calculate the standard deviation of hospital stay.
sd(diabetic_data$time_in_hospital, na.rm = TRUE)

# Calculate the first and third quartiles of hospital stay.
quantile(diabetic_data$time_in_hospital, probs = c(0.25, 0.75), na.rm = TRUE)

# Calculate the interquartile range of hospital stay.
IQR(diabetic_data$time_in_hospital, na.rm = TRUE)

# Calculate the mean number of medications.
mean(diabetic_data$num_medications, na.rm = TRUE)

# Calculate the median number of medications.
median(diabetic_data$num_medications, na.rm = TRUE)

# Categorical Descriptive Analysis

# Generate a frequency table for readmission status.
freq_readmission <- table(diabetic_data$readmitted)
freq_readmission

# Calculate the proportion of encounters in each readmission category.
prop_readmission <- prop.table(freq_readmission)
prop_readmission

# Convert the readmission proportions into percentages.
pct_prop_readmission <- prop_readmission * 100
round(pct_prop_readmission, 2) # Round 2 decimal places

# Generate a frequency table for gender.
freq_gender <- table(diabetic_data$gender)
freq_gender

# Generate a frequency table for age groups.
freq_age <- table(diabetic_data$age)
freq_age

#Statistical findings:

# 1. Length of Hospital Stay
# The mean length of hospital stay was 4.40 days (sd = 2.99), with a median of 4 days. 
# Hospital stays ranged from 1 to 14 days, with an IQR of 4 days.
# The middle 50% of hospital stays were between 2 and 6 days. The mean being slightly higher than the median suggest a potentially right-skewed distribution

# 2. Medication utilization
# The mean number of medication administered per hospital encounter was 16.02 with a median of 15 medications.
# The mean being slightly higher than the median suggests that encounter involving larger numbers of medication may have influence the average.

# 3. Hospital readmission
# Of the 101,766 hospital encounters analyzed, 54,864(53.91%) had no recorded readmission, 
# 355,545 (34.93%) has a readmission recorded after 30 days, and 11,357 (11.16%) had a readmission within 30 days. 
# More than half the hospital encounter had no recorded readmission.

# 4. Gender distribution
# Of the hospital encounter analyzed, 54,708 were recorded as female and 47,055 as male, while three had an unknown or invalid gender classification.
# Female encounter accounted for the larger proportion of the dataset.

# 5. Age distribution
# The most frequently represented age group was 70-79 years, accounting for 26,068 hospital encounters followed by the 60-69 age group with 22,483 encounters.
# The least represented age group was 0 - 9 years with 161 encounters.