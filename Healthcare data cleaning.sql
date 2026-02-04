DROP TABLE IF EXISTS Healthcare;
CREATE TABLE Healthcare
	(
	Case_id int PRIMARY KEY,
	Name_ varchar (40),
	Age int,
	Gender varchar (10),
	Blood_type varchar (5),
	Medical_condition varchar (15),
	Date_of_admission date,
	Doctor varchar (30),
	Hospital varchar (40),
	Insurance_Provider varchar (30),
	Billing_Amount float,
	Room_no int,
	Admission_type varchar (15),
	Discharge_date date,
	Medication varchar (25),
	Test_Results varchar (25)
	);
	
SELECT * FROM Healthcare;

--Data cleaning--

--How many patients are there?--

SELECT
	COUNT(DISTINCT name_)
FROM healthcare;

--Which patients were recorderd more than once--

SELECT
    name_,
    COUNT(*) AS occurrences
FROM healthcare
GROUP BY name_
HAVING COUNT(*) > 1;

--Display all duplicate records--

SELECT * FROM healthcare
WHERE name_ IN (
    SELECT 
		name_
    FROM healthcare
    GROUP BY name_
    HAVING COUNT(*) > 1
				)
ORDER BY name_;

--Create JOINS--

SELECT h1.*
FROM healthcare h1
JOIN healthcare h2
  ON h1.name_ = h2.name_
 AND h1.gender = h2.gender
 AND h1.blood_type = h2.blood_type
 AND h1.medical_condition = h2.medical_condition
 AND h1.doctor = h2.doctor
 AND h1.hospital = h2.hospital
 AND h1.insurance_provider = h2.insurance_provider
 AND h1.billing_amount = h2.billing_amount
 AND h1.room_no = h2.room_no
 AND h1.admission_type = h2.admission_type
 AND h1.discharge_date = h2.discharge_date
 AND h1.medication = h2.medication
 AND h1.test_results = h2.test_results
WHERE h1.case_id > h2.case_id
  AND h1.age < h2.age;

--Delete duplicate

DELETE FROM healthcare h1
USING healthcare h2
WHERE h1.case_id > h2.case_id
	AND h1.gender = h2.gender
	AND h1.blood_type = h2.blood_type
	AND h1.medical_condition = h2.medical_condition
	AND h1.doctor = h2.doctor
	AND h1.hospital = h2.hospital
	AND h1.insurance_provider = h2.insurance_provider
	AND h1.billing_amount = h2.billing_amount
	AND h1.room_no = h2.room_no
	AND h1.admission_type = h2.admission_type
	AND h1.discharge_date = h2.discharge_date
	AND h1.medication = h2.medication
	AND h1.test_results = h2.test_results
 	AND h1.age < h2.age;

--Clean names

UPDATE healthcare
SET name_ = INITCAP(name_);

--Clean hospital

ALTER TABLE healthcare
ADD COLUMN hospital_cleaned TEXT;

UPDATE healthcare
SET hospital_cleaned = TRIM(
    REGEXP_REPLACE(UPPER(hospital), '\b(LLC|INC|LTD)\b', '', 'g')
);

SELECT
    hospital_cleaned AS before,
    TRIM(
        REGEXP_REPLACE(
            hospital_cleaned,
            '^(LLC|INC|LTD|PLC|THE|HOSPITAL)\s+',
            '',
            'i'
        )
    ) AS after
FROM healthcare;
LIMIT 20;


UPDATE healthcare
SET hospital_cleaned = TRIM(
    REGEXP_REPLACE(
        hospital_cleaned,
        '^(LLC|INC|LTD|PLC|THE|HOSPITAL)\s+',
        '',
        'i'
    )
);

--EDA--

SELECT * FROM Healthcare
ORDER BY case_id;

SELECT
	Gender,
	COUNT(case_id) AS total_cases
FROM healthcare
GROUP BY 1
ORDER BY 2 DESC;

SELECT
	COUNT(DISTINCT Hospital)
FROM healthcare;

SELECT
	DISTINCT Blood_type
FROM Healthcare;

SELECT
	DISTINCT insurance_provider
FROM healthcare;

SELECT
	DISTINCT medical_condition
FROM healthcare;

SELECT
	DISTINCT admission_type
FROM healthcare;

