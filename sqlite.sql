SELECT *
FROM garments_productivity;

select quarter, department
from garments_productivity
group  by over_time, department
order  by over_time desc;

select count(*) as total_records
from garments_productivity;
select count(distinct department) as unique_departments
from garments_productivity;
select count(distinct team) as unique_teams
from garments_productivity;

select count(*) as total_miss_wip
from garments_productivity
where   wip IS NULL;

select min(actual_productivity) as min_productivity,
       max(actual_productivity) as max_productivity,
       avg(actual_productivity) as avg_productivity
       from garments_productivity;

select min(targeted_productivity) as min_target_productivity,
       max(targeted_productivity) as max_target_productivity,
       avg(targeted_productivity) as avg_target_productivity
       from garments_productivity;      


select department,quarter, date, actual_productivity
from garments_productivity
group by department,quarter,date
order  by actual_productivity desc;


select case
when actual_productivity < targeted_productivity then count(*) end as below_target,
       case
when actual_productivity = targeted_productivity then count(*) end as met_target,
       case
when actual_productivity > targeted_productivity then count(*) end as above_target
from garments_productivity;

select 
count( case when actual_productivity > targeted_productivity then 1 end )*100.0/count(*) as total_records
from garments_productivity;

select count(case when actual_productivity < targeted_productivity then 1 end)*100.0/ count(*) as total_records
from garments_productivity; 

select count(case when actual_productivity = targeted_productivity then 1 end)*100.0 /count(*) as total_records
from garments_productivity;

select department,quarter,targeted_productivity,actual_productivity
from garments_productivity
where actual_productivity < targeted_productivity
group by department,quarter;

SELECT
    department,
    quarter,
    COUNT(*) AS total_records,
    ROUND(AVG(targeted_productivity), 2) AS avg_target,
    ROUND(AVG(actual_productivity), 2) AS avg_actual
FROM garments_productivity
WHERE actual_productivity < targeted_productivity
group by quarter;


select department, avg(actual_productivity) as avg_actual_productivity,
       avg(targeted_productivity) as avg_targeted_productivity,
       count(*) as total_records
    
       from garments_productivity
       group by department;

select team,quarter,count(case when actual_productivity < targeted_productivity then 1 end ) as count_below_target
from garments_productivity
where actual_productivity < targeted_productivity
group by quarter,team
order by count_below_target desc;

select team ,count( case when actual_productivity < targeted_productivity then 1 end )  *100.0/count(*) as percentage_below_target 
from garments_productivity
group by team 
order by percentage_below_target desc; 


select team ,quarter,actual_productivity,targeted_productivity
from garments_productivity
where team='8'
order by quarter;

select CASE
when  over_time < 2000 then 'low'
when over_time <=5000 then 'medium'
when over_time > 5000 then 'high'
end as over_time_category,
count(*) as total_records,
avg(over_time) as avg_over_time,
avg(actual_productivity) as avg_actual_productivity,
avg(targeted_productivity) as avg_targeted_productivity,
count(case when actual_productivity < targeted_productivity then 1 end) *100.0 /count(*) as percentage_below_target
from garments_productivity
group by over_time_category;


select quarter,department,case when over_time < 2000 then 'low'
when over_time <=5000 then 'medium'
when over_time > 5000 then 'high'
end as over_time_category,  
 
count( case when actual_productivity < targeted_productivity then 1 end ) as count_below_target
from garments_productivity
group by over_time_category,quarter
;

select date,department ,quarter,
avg(actual_productivity) as avg_actual_productivity,
avg(targeted_productivity) as avg_targeted_productivity,
avg(actual_productivity) - avg(targeted_productivity) as productivity_difference,
count(case when actual_productivity <targeted_productivity then 1 end ) * 100.0/count(*) as percentage_below_target
from garments_productivity
group by date ,department,quarter
having avg(actual_productivity) < avg(targeted_productivity)
order by date ,department,quarter;



SELECT
    TRIM(department) AS department,
    COUNT(
        CASE
            WHEN actual_productivity < targeted_productivity
            THEN 1
        END
    ) AS count_below_target
FROM garments_productivity
GROUP BY TRIM(department),team;

select team,count(case when actual_productivity < targeted_productivity then 1 end ) as count_below_target
from garments_productivity
group by team 
order by count_below_target desc;

select count(*) as total_records,
avg(actual_productivity) as avg_actual_productivity,
avg(targeted_productivity) as avg_targeted_productivity,
avg(actual_productivity) - avg(targeted_productivity) as productivity_difference,
count(case when actual_productivity  < targeted_productivity then 1  end ) as below_target_cont,
round(count(case when actual_productivity  < targeted_productivity then 1  end ) *100.0/count(*),2) as precentage_below_target
from garments_productivity; 