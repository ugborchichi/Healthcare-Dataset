SELECT * FROM healthcare;

--Advanced business questions

--1. Identify the top 5 most expensive medical conditions by average billing.

SELECT
	medical_condition,
	AVG(billing_amount) AS avg_billing_amount
FROM healthcare
GROUP BY 1
ORDER BY 2 DESC;
LIMIT 5;

--2. Find patients whose billing amount is above the overall average billing.

SELECT
	name_,
	billing_amount
FROM healthcare
WHERE billing_amount > 
	(SELECT AVG(billing_amount) FROM healthcare)
ORDER BY 2 DESC;

--3. Rank hospitals by total revenue generated.

SELECT
	hospital_cleaned,
	SUM(billing_amount) AS total_revenue,
	RANK() OVER (ORDER BY SUM(billing_amount) DESC) AS revenue_rank
FROM healthcare
GROUP BY 1
ORDER BY 2 DESC;

--4. Classify billing amounts as:

SELECT
	name_,
	billing_amount,
	CASE
		WHEN billing_amount < 0 THEN 'Negative'
		WHEN billing_amount BETWEEN 0 AND 10000 THEN 'Low billing amount'
		WHEN billing_amount BETWEEN 10000 AND 25000 THEN 'Medium billing amount'
		ELSE 'High billing amount'
	END AS Billing_category
FROM Healthcare
ORDER BY Billing_amount ASC;

--5. Calculate the percentage of patients per insurance provider.

SELECT
	insurance_provider,
	COUNT(*) AS total_patients,
	COUNT(*) * 100 / SUM(COUNT(*)) OVER() AS Percentage
FROM healthcare
GROUP BY 1
ORDER BY 3 DESC;

--6. Find hospitals where the average stay duration exceeds the overall average.

SELECT
	FLOOR(AVG(discharge_date - date_of_admission)) AS avg_len_of_stay
FROM healthcare;


SELECT
	hospital,
	AVG(discharge_date - date_of_admission) AS avg_stay_days
FROM healthcare
GROUP BY 1
HAVING AVG(discharge_date - date_of_admission) > 
		(SELECT
			AVG(discharge_date - date_of_admission) AS avg_stay_days
			FROM healthcare)
ORDER BY avg_stay_days DESC;

--7. Identify patients who stayed longer than 10 days.

SELECT
	name_,
	(discharge_date - date_of_admission) AS Len_of_stay
FROM Healthcare
WHERE (discharge_date - date_of_admission) >10
ORDER BY 2 DESC;

--8. Which doctor handled the highest number of cases?

SELECT
	doctor,
	COUNT(*) AS Total_cases
FROM healthcare
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;

--9. Compute monthly revenue trends using admission dates.

SELECT
	EXTRACT(YEAR FROM date_of_admission) AS Year,
	EXTRACT(MONTH FROM date_of_admission) AS Month,
	SUM(billing_amount) AS total_billing_amt
FROM healthcare
GROUP BY 1,2
ORDER BY 1,2 ASC;

--10. Which hospital is most cost-efficient (lowest avg billing per patient)?

SELECT
	hospital_cleaned,
	AVG(billing_amount) AS avg_billing_amt
FROM healthcare
GROUP BY 1
ORDER BY 2 ASC
LIMIT 1;
	
--11. Are older patients (60+) associated with higher billing amounts?

SELECT
	CASE 
		WHEN age >= 60 THEN 'Over 60'
		ELSE 'Under 60'
	END AS age_group,
	COUNT (*) AS total_patients,
	AVG(Billing_amount) AS avg_billing_amt
FROM Healthcare
GROUP BY 1;


--12. Which medical conditions are most common among seniors?

SELECT
	medical_condition,
	COUNT(*) AS total_patients
FROM healthcare
WHERE age >= 60
GROUP BY 1
ORDER BY 2 DESC;
	
--13. Which hospital generates high revenue but treats fewer patients?

SELECT
	hospital_cleaned,
	SUM(billing_amount) AS total_billing_amt,
	COUNT(*) AS total_patients
FROM healthcare
GROUP BY 1
ORDER BY 2 DESC;

--14. Compare average billing by gender.

SELECT
	gender,
	AVG(billing_amount) AS avg_billing_amt,
	COUNT(*) AS total_patients
FROM healthcare
GROUP BY 1;

--15. Which insurance provider is associated with the highest average claim?

SELECT
	insurance_provider,
	AVG(billing_amount) AS billing_amount
FROM healthcare
GROUP BY 1
ORDER BY 2 DESC;
LIMIT 1;

SELECT
	name_,
	medical_condition,
	(discharge_date - date_of_admission) AS Len_of_stay,
	billing_amount
FROM healthcare
ORDER BY 4 DESC;

SELECT
    medical_condition,
    COUNT(CASE WHEN age >= 60 THEN 1 END) AS patients_60_plus,
    COUNT(CASE WHEN age < 60 THEN 1 END)  AS patients_under_60
FROM healthcare
WHERE age IS NOT NULL
  AND medical_condition IS NOT NULL
GROUP BY medical_condition
ORDER BY medical_condition;

SELECT
	hospital_cleaned,
	COUNT(DISTINCT doctor) AS No_of_doctors
FROM Healthcare
GROUP BY 1
ORDER BY 2 DESC;

	
--END OF ANALYSIS--
