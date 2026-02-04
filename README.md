# Healthcare Dataset Analysis (Synthetic)

## Project Background

Healthcare organizations generate large volumes of patient and billing data that can be leveraged to improve operational efficiency, cost management, and quality of care. However, deriving meaningful insights from this data requires strong data querying and analytical skills.
This project uses a synthetic healthcare dataset to simulate real-world hospital operations, including patient demographics, admission details, medical conditions, insurance providers, length of stay, and billing information. The analysis focuses on using SQL to explore patterns, trends, and relationships within the data while practicing data cleaning, aggregation, and analytical querying techniques.

## Project Objectives

The objectives of this project are to:

-  Analyze patient demographics (age, gender) and their relationship with medical conditions and billing amounts.

-  Evaluate hospital performance by examining patient volume, revenue generation, cost efficiency, and length of stay.

-  Assess insurance provider behavior by comparing patient distribution and average claim amounts.

-  Identify trends in healthcare revenue over time using admission dates.

-  Practice core SQL skills including SELECT statements, filtering, aggregations, subqueries, window functions, ranking, and data cleaning.

## Project Goal

The primary goal of this project is to demonstrate practical SQL analytics skills by answering real-world healthcare business questions using structured data. The project aims to transform raw healthcare data into actionable insights that support decision-making related to cost control, operational efficiency, and patient care, while serving as a strong SQL portfolio project for data analyst roles.

## Project Stucture

### Dataset Description

The dataset contains simulated healthcare records, including patient demographics (age, gender, name), admission and discharge dates, medical conditions, hospitals, Insurance providers, billing amounts amd admission types.

### Business Questions

1.  List all patients along with their age, gender, and medical condition.

2.  Show all records where the patient is older than 60 years.

3.  Retrieve patients admitted to a specific hospital (e.g., General Hospital).

4.  Display distinct medical conditions available in the dataset.

5.  Find patients whose billing amount exceeds 30,000.

6.  Sort patients by billing amount from highest to lowest.

7.  Show patients admitted after January 1, 2023.

8.  Count how many male and female patients exist.

9.  How many patients were treated for each medical condition?

10.  What is the average billing amount per medical condition?

11.  Which hospital treated the highest number of patients?

12.  What is the total billing amount per hospital?

13.  Find the average age of patients by gender.

14.  Which insurance provider covers the most patients?

15.  Calculate the minimum, maximum, and average billing amount.

16.  How many patients were admitted each month?

17.  What is the average length of stay (discharge_date − admission_date)?

18.  Which medical condition has the highest average length of stay?

19.  Identify the top 5 most expensive medical conditions by average billing.

20.  Find patients whose billing amount is above the overall average billing.

21.  Rank hospitals by total revenue generated.

22.  Classify billing amounts as into Low, Medium and High amounts.

23.  Calculate the percentage of patients per insurance provider.

24.  Find hospitals where the average stay duration exceeds the overall average.

25.  Identify patients who stayed longer than 10 days.

26.  Which doctor handled the highest number of cases?

27.  Compute monthly revenue trends using admission dates.

28.  How many patients were admitted on emergencies?

### Data Cleaning & Preparation

-  Removed duplicate records using SQL window functions

-  Standardized and trimmed text fields (e.g., names and hospital names)

-  Created deduplicated tables for analysis

-  Created cleaned column for hospital

-  Data exploration

## Key Findings from the Healthcare Dataset

-  The dataset contains 55,000 patient records, of which 2,192 were identified as duplicates and handled during the data cleaning process to ensure analytical accuracy.

-  Older adults represent a significant portion of the patient population, with approximately 38% of patients aged 60 years and above, indicating a strong senior presence in healthcare utilization.

-  Revenue does not vary significantly across insurance providers, suggesting relatively uniform billing patterns regardless of insurer.

-  The patient population shows a balanced gender distribution, with nearly equal numbers of male and female patients.

-  Smith Hospital generated the highest total revenue and also recorded the largest patient volume and highest number of doctors, indicating that its revenue leadership is largely driven by scale rather than pricing alone.

-  Billing amounts do not differ meaningfully by gender, implying that treatment costs are not influenced by patient gender in this dataset.

-  Patient admissions are concentrated across six primary medical conditions: Arthritis, Cancer, Hypertension, Diabetes, Asthma, and Obesity, reflecting a focus on chronic and long-term health conditions.

## Assumptions & Limitations

-  The dataset is synthetic and does not reflect real healthcare systems.

-  Findings show associations, not causation.

-  Billing amounts are assumed to represent total claim value per patient.

## Summary

The analysis reveals a senior-heavy patient population with balanced gender representation, consistent billing patterns across insurers and genders, and hospital revenue largely driven by patient volume and capacity rather than insurer or demographic differences.

**Thank you for you time**
