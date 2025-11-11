### Day 7 (10/11): HAVING Clause

**Topics:** HAVING clause, filtering aggregated results


--### Practice Questions:

1. Find services that have admitted more than 500 patients in total.
2. Show services where average patient satisfaction is below 75.
3. List weeks where total staff presence across all services was less than 50.



select service,sum(patients_admitted)as admitted_patients from services_weekly
group by service having sum(patients_admitted) > 500;

select service,avg(patient_satisfaction)as average_satisfaction from services_weekly
group by service having avg(patient_satisfaction)< 75;

select week,count(staff_id) as staff_presence from staff_schedule
group by week having count(staff_id) < 50;



---### Daily Challenge:

--**Question:** Identify services that refused more than 100 patients in total and had an average patient satisfaction below 80.
--Show service name, total refused, and average satisfaction.


select service,sum(patients_refused) as total_refused,avg(patient_satisfaction) as patient_satisfaction 
from services_weekly group by service
having sum(patients_refused) > 100 and avg(patient_satisfaction)< 80;


























