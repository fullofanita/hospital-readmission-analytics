-- Create Database --

Create Database HosptialReadmissionDB

/* Exaime Data 

50 Column In the Dataset 
Missing values in Columns:
C: Race
F: Weight 
K: Payer Code
L: Medical Specialty
T: Diagnoses 2
U: Diagnose 3
*/

-- Retrive the First 100 Records from the dataset --
Use HosptialReadmissionDB;

Select Top 100 * From diabetic_data;

-- Determine the total number of hospital encounters. --
Select Count(Distinct encounter_id) As hospital_encounters
From diabetic_data;

-- Determine the total number of distinct patients --
Select Count(Distinct patient_nbr) As distinct_id
From diabetic_data;

-- Identify all recorded age categories --
Select Distinct age
From diabetic_data;

-- Identify all recored readmission outcome categories --
Select Distinct readmitted
From diabetic_data;

-- Retrieve encounters involving readmission within 30 days --
Select count(*) As early_readmission_encounters
from diabetic_data
Where readmitted IN ('<30');

-- Retrieve encounter involving hospital stays longer than seven days --
Select count(*) As encounters_over_seven_days
From diabetic_data
Where time_in_hospital > 7;

-- Retreive encounters involving female pateint who staye longer than seven days. --
Select count(*) As female_encounters_over_seven_days
From diabetic_data
Where gender = 'Female' AND time_in_hospital > 7;

-- Display the 10 encounters with the highest number of medications --
Select Top 10 * From diabetic_data
Order By num_medications desc;

-- Calculate the average length of hospital stay across all encounters --
Select Avg(cast(time_in_hospital as decimal(10,2))) as avg_days
From diabetic_data;

-- Determine the number of encounter within each readmission outcome category --
Select readmitted, Count(encounter_id) As total_pt_readmission
From diabetic_data
group by readmitted;

-- Determine whether the encounter identifier contains duplicate values --
Select encounter_id, count(*) As dupe
From diabetic_data
group by encounter_id
having count(*) > 1

-- Calculate the percentage of encounter resulting in readmission with 30 days --
SELECT 
    COUNT(*) AS total_encounters,
    SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) 
        AS readmitted_within_30_days,
    ROUND(
        SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) 
        * 100.0 / COUNT(*), 2
    ) AS readmission_rate_pct
FROM diabetic_data;

/* Findings 
The dataset contains 101,766 hospital encounters involving 71,518 unique patients.
Patient ages are recorded using categorical age ranges rather than exact ages.
A total of 11,357 hospital encounters resulted in readmission within 30 days, representing 11.16% of all recorded encounters.
A total of 15,290 hospital encounters involved stays exceeding seven days.
Of the encounters involving hospital stays exceeding seven days, 8,425 involved female patients.

These findings represent preliminary encounter-level descriptive statistics. 
Further data quality assessment and statistical analysis are required before drawing conclusions about factors associated with hospital readmissions.
/*
