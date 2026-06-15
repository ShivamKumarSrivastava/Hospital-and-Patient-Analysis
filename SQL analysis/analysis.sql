CREATE DATABASE Hospital;

USE Hospital;

SELECT * FROM hospital_patient;

 -- Top 5 Hospitals by Revenue -- 
 
 SELECT hospital_name, total_revenue FROM(
 SELECT hospital_name, SUM(total_revenue) as total_revenue,
 DENSE_RANK() OVER(order by sum(total_revenue) DESC) as rnk
 FROM hospital_patient group by hospital_name
 ) t WHERE rnk <= 5;
 
 -- Average Satisfaction Score per Department -- 
 
 select department, avg(satisfaction_score) as satisfaction from hospital_patient
 group by department
 order by satisfaction desc;
 
 -- Department with Highest Wait Time --  
 
select department, avg(wait_time_minutes) as wait_time from hospital_patient
group by department
order by wait_time desc;

-- Revenue by City --

select city, sum(total_revenue) as revenue from hospital_patient
group by city
order by revenue desc; 

-- Most Common Diagnosis -- 

select diagnosis, count(*) as number_of_diagnosis from hospital_patient
group by diagnosis
order by number_of_diagnosis desc;

-- Highest Revenue Generating Department -- 

select department, sum(total_revenue) as revenue from hospital_patient
group by department
order by revenue desc
limit 1;

-- Gender Distribution -- 

select gender, count(*) as total from hospital_patient
group by gender;

-- City with Highest Patients --

select city, count(*) as total_patient from hospital_patient
group by city
order by total_patient desc;

-- Emergency Admission Analysis -- 

SELECT admission_type, COUNT(*) AS total_cases FROM hospital_patient
GROUP BY admission_type;

-- Insurance vs Non-Insurance Revenue --

SELECT 
CASE
	WHEN insurance_covered > 0 THEN 'Insurance Covered'
	ELSE 'Self Paid'
END AS payment_type,
SUM(patient_bill) AS revenue
FROM hospital_patient
GROUP BY payment_type;

-- Readmission Rate --

SELECT readmission_flag,
COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hospital_patient) AS percentage
FROM hospital_patient
GROUP BY readmission_flag;

-- Treatment Type Causing Most Readmissions --

SELECT treatment_type, COUNT(*) AS total_readmissions FROM hospital_patient
WHERE readmission_flag = 'Yes'
GROUP BY treatment_type
ORDER BY total_readmissions DESC;

-- Monthly Revenue --

SELECT MONTH(admission_date) AS months, SUM(patient_bill) AS revenue
FROM hospital_patient
GROUP BY months
ORDER BY months;

-- Patients Paying Above Average Bill --

SELECT patient_name, patient_bill FROM hospital_patient
WHERE patient_bill >
(
    SELECT AVG(patient_bill)
    FROM hospital_patient
);