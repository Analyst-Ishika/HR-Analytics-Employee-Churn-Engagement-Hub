SELECT * FROM project.hr_analytics;

-- What is the overall employee attrition rate in the organization?
select
	round(avg(attrition_num) * 100,2) attrition_rate
from hr_analytics;

-- Which age group has the highest attrition rate, and why?
select
	age_group,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income,
    round(avg(overtime_num) * 100, 2) 'avg_overtime_%'
from hr_analytics
group by 1
order by attrition_rate desc;

-- Does gender play a significant role in employee turnover?
select
	gender,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income,
    round(avg(overtime_num) * 100, 2) 'avg_overtime_%'
from hr_analytics
group by 1
order by attrition_rate desc;

-- How does marital status influence attrition? 
select
	marital_status,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income,
    round(avg(overtime_num) * 100, 2) 'avg_overtime_%',
    avg(relationship_satisfaction),
    avg(work_life_balance),
    avg(environment_satisfaction)
from hr_analytics
group by 1
order by attrition_rate desc;

-- How does distance from home affect attrition?
select
	distance,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income,
    round(avg(overtime_num) * 100, 2) 'avg_overtime_%'
from hr_analytics
group by 1
order by attrition_rate desc;

-- Which department and job role have the highest attrition rates?
select
	department,
    job_role,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income,
    round(avg(overtime_num) * 100, 2) 'avg_overtime_%',
    avg(years_at_company) avg_years_at_company,
    avg(total_working_years) avg_working_years
from hr_analytics
group by 1,2
order by attrition_rate desc;

-- Does business travel frequency increase the likelihood of attrition?
select
	business_travel,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income,
    round(avg(overtime_num) * 100, 2) 'avg_overtime_%',
    avg(years_at_company) avg_years_at_company,
    avg(total_working_years) avg_working_years
from hr_analytics
group by 1
order by attrition_rate desc;

-- Does employee attrition vary by tenure at the company?
select
	years_at_company_groups,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income,
    round(avg(overtime_num) * 100, 2) 'avg_overtime_%'
from hr_analytics
group by 1
order by attrition_rate desc;

-- Does monthly income significantly impact attrition? Are lower-paid employees leaving more?
select
	income_groups,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income,
    round(avg(overtime_num) * 100, 2) 'avg_overtime_%'
from hr_analytics
group by 1
order by attrition_rate desc;

-- 	Do employees who work overtime have higher attrition rates?
select
	over_time,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income
from hr_analytics
group by 1
order by attrition_rate desc;

-- Which environment satisfaction level has the highest attrition rate?
select
	environment_satisfaction,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income,
    round(avg(overtime_num) * 100, 2) 'avg_overtime_%'
from hr_analytics
group by 1
order by attrition_rate desc;

-- Which job satisfaction group experiences the highest attrition?
select
	job_satisfaction,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income,
    round(avg(overtime_num) * 100, 2) 'avg_overtime_%'
from hr_analytics
group by 1
order by attrition_rate desc;

-- Are employees with poor relationship satisfaction more likely to leave?
select
	relationship_satisfaction,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income,
    round(avg(overtime_num) * 100, 2) 'avg_overtime_%'
from hr_analytics
group by 1
order by attrition_rate desc;

-- Does work-life balance influence attrition rates?
select
	work_life_balance,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income,
    round(avg(overtime_num) * 100, 2) 'avg_overtime_%'
from hr_analytics
group by 1
order by attrition_rate desc;

-- Which education fields have the highest attrition rates?
select
	education_field,
	round(avg(attrition_num) * 100,2) attrition_rate,
    round(count(*) / (select count(*) from hr_analytics) * 100, 2) 'employees_%', 
    round(avg(monthly_income), 2) avg_monthly_income,
    round(avg(overtime_num) * 100, 2) 'avg_overtime_%'
from hr_analytics
group by 1
order by attrition_rate desc;


