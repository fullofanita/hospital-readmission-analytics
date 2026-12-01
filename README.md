# hospital-readmission-analytics
An end-to-end healthcare analytics project investigating hospital readmission patterns using SQL, Excel, Python, Power BI, R and SAS.

## Phase 2: Python Exploratory Data Analysis and Data Quality Assessment

### Tools Used
- Python
- Pandas
- Visual Studio Code
- Jupyter Notebook
  
### Analysis Performed
- Dataset import and preliminary exploration
- Dataset dimensions and variable identification
- Data type assessment
- Descriptive statistical analysis
- Missing value and question mark placeholder identification
- Duplicate encounter ID assessment
- Unique patient identification
- Repeat encounter analysis
- Readmission frequency analysis

## Phase 3: Power BI Visualization

An interactive Power BI dashboard was developed to summarize hospital encounters and readmission patterns among patients with diabetes.

### Dashboard Components
- Total hospital encounters
- Average length of hospital stay
- Hospital encounters by readmission status
- Hospital encounters by age group

### Preliminary Findings
- Approximately 102,000 hospital encounters were recorded.
- The average length of hospital stay was 4.4 days.
- Encounters without readmission represented the largest readmission category.
- The 70–79 age group recorded the highest encounter volume.

### Project Files
- [Python Analysis Notebook](data_exploration_analysis.ipynb)
- [Power BI Report](Hospital%20Readmission%20Analytics.pbix)
- [Dashboard Preview](Hospital%20Readmission%20Analytics.pdf)

### Project Status
In Progress — Additional data cleaning, statistical analysis and dashboard enhancements will be conducted in subsequent phases.

## Phase 4: Descriptive Statistical Analysis Using R

### Objective

Conduct descriptive statistical analysis of hospital encounter data to characterize hospital length of stay, medication utilization, demographic characteristics, and readmission outcomes.

### Methodology

- Imported and explored the dataset using R and the `readr` package.
- Examined dataset dimensions, structure, and variable classifications.
- Calculated measures of central tendency and dispersion.
- Generated frequency distributions, proportions, and percentages for categorical variables.

### Key Statistical Findings

- **Length of hospital stay:** The mean hospital stay was 4.40 days (SD = 2.99), with a median of 4 days and an IQR of 4 days. Hospital stays ranged from 1 to 14 days.
- **Medication utilization:** The average number of medications administered per encounter was 16.02, with a median of 15 medications.
- **Readmission outcomes:** Of the 101,766 hospital encounters, 53.91% had no recorded readmission, 34.93% had readmission after 30 days, and 11.16% had readmission within 30 days.
- **Gender distribution:** Female encounters accounted for 54,708 records, compared with 47,055 male encounters and three unknown or invalid records.
- **Age distribution:** The 70–79 age group was the most frequently represented, accounting for 26,068 encounters.

### Limitations

- The unit of analysis is a hospital encounter rather than a unique patient.
- Descriptive statistics do not establish causal relationships.
- Potential missing values, repeated patient encounters, and confounding variables require further investigation.
- Distributional characteristics require additional graphical or statistical assessment.

### Tools and Techniques

R, RStudio, readr, exploratory data analysis, descriptive statistics, frequency analysis, and statistical interpretation.
