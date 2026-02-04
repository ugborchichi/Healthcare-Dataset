--Analysis Qustions--

--1. Retrieve patients admitted to a Reed LLC hospital--

SELECT
	name_
FROM healthcare
WHERE Hospital_cleaned = 'REED LLC';

--2. Which patients were admitted after 31st dec, 2023?--

SELECT
	name_,
	date_of_admission
FROM healthcare
WHERE
	date_of_admission > DATE '2023-12-31';

--3. How many patients were admitted in Jan 2024--

SELECT
	COUNT(case_id) AS total_cases
FROM healthcare
WHERE 
	admission_type = 'Emergency'
	AND EXTRACT(YEAR FROM date_of_admission) = 2024
	AND EXTRACT(MONTH FROM date_of_admission) = 1;

--4. Show all records where the patient is older than 60 years--

SELECT * FROM healthcare
WHERE Age > '60';

--5. Which patients billing amount exceeds $30,000?--

SELECT * FROM healthcare
WHERE billing_amount > '30000';

--6. How many patients fall under the different admission types?--

SELECT
	admission_type,
	COUNT(case_id) AS total_cases
FROM healthcare
GROUP BY 1
ORDER BY 2 DESC;

--7. How many patients were treated for each medical condition?

SELECT
	medical_condition,
	COUNT(case_id) AS total_cases
FROM healthcare
GROUP BY 1
ORDER BY 2 DESC;

--8. What is the average billing amount per medical condition?

SELECT
	medical_condition,
	FLOOR(AVG(billing_amount)) AS avg_billing_amt
FROM Healthcare
GROUP BY 1
ORDER BY 2 DESC;

--9. Which hospital treated the highest number of patients?

SELECT
	hospital_cleaned,
	COUNT(DISTINCT case_id) AS total_patients
FROM healthcare
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;

--10. What is the total billing amount per hospital?

SELECT
	hospital_cleaned,
	FLOOR(SUM(billing_amount)) AS total_billing_amt
FROM healthcare
GROUP BY 1
ORDER BY 2 DESC;

--11. Which insurance provider covers the most patients?

SELECT
	insurance_provider,
	COUNT(DISTINCT name_) AS total_patients
FROM healthcare
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;

--12. Calculate the minimum, maximum, and average billing amount.

SELECT
	FLOOR(MIN(billing_amount)) AS min_billing_amt,
	FLOOR(MAX(billing_amount)) AS max_billing_amt,
	FLOOR(AVG(billing_amount)) AS avg_billing_amt
FROM healthcare;

--13. How many patients were admitted each month?

SELECT
	EXTRACT(YEAR FROM date_of_admission) AS year,
	EXTRACT(MONTH FROM date_of_admission) AS month,
	COUNT(DISTINCT name_) AS total_patients
FROM healthcare
GROUP BY 1,2
ORDER BY 1,2 ASC;

--14. What is the average length of stay?

SELECT
	FLOOR(AVG(discharge_date - date_of_admission)) AS avg_len_of_stay
FROM healthcare;

--15. Which medical condition has the highest average length of stay?

SELECT
	medical_condition,
	FLOOR(AVG(discharge_date - date_of_admission)) AS avg_len_of_stay
FROM healthcare
WHERE discharge_date IS NOT NULL
	AND date_of_admission IS NOT NULL
GROUP BY 1
ORDER BY 2 DESC;

--16. How many patients were admitted on emergencies?

SELECT
	admission_type,
	COUNT(*) AS total_patients
FROM Healthcare
WHERE admission_type = 'Emergency'
GROUP BY 1
ORDER BY 2;

--17. What is the number of patients by blood type?

SELECT
	DISTINCT Blood_type,
	COUNT(*) AS total_patients
FROM Healthcare
GROUP BY 1
ORDER BY 2 DESC;

