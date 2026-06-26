create database airbnb_nyc;
use airbnb_nyc;

describe airbnb;

select count(*) from airbnb;

select id, count(*) from airbnb
group by id
having count(*) > 1;

select *from airbnb 
where price <= 0;

select count(*) as total_listing from airbnb;

select count(distinct host_id) as total_hosts
from airbnb;

select round(avg(price), 2) as avg_price
from airbnb;

select round(avg(number_of_reviews), 2) as avg_reviews
from airbnb;

select round(avg(availability_365), 2) as avg_availability
from airbnb;

select sum(number_of_reviews) as total_reviews
from airbnb;

select neighbourhood_group, count(*) as total_listings
from airbnb 
group by neighbourhood_group
order by total_listings desc;

select neighbourhood_group, round(avg(price), 2) as avg_price
from airbnb 
group by neighbourhood_group
order by avg_price desc;

select room_type, count(*) as total_listing
from airbnb
group by room_type
order by total_listing desc;

select room_type, round(avg(price), 2) as avg_price
from airbnb 
group by room_type
order by avg_price desc;

select neighbourhood, count(*) as total_listings
from airbnb
group by neighbourhood
order by total_listings desc
limit 5;

select neighbourhood, round(avg(price), 2) as avg_price, count(*) as listings
from airbnb
group by neighbourhood
having count(*) >= 10
order by avg_price desc
limit 5;

select neighbourhood_group, round(avg(availability_365), 2) as avg_availability
from airbnb
group by neighbourhood_group
order by avg_availability desc;

select neighbourhood_group, sum(number_of_reviews) as total_reviews
from airbnb
group by neighbourhood_group
order by total_reviews desc;

select host_id, host_name, count(*) as total_listings 
from airbnb 
group by host_id, host_name
order by total_listings desc
limit 5;

select host_id, host_name, sum(number_of_reviews) as total_reviews 
from airbnb 
group by host_id, host_name
order by total_reviews desc
limit 5;

select neighbourhood, sum(number_of_reviews) as total_reviews
from airbnb 
group by neighbourhood
order by total_reviews desc
limit 5;

select room_type, sum(number_of_reviews)as total_reviews
from airbnb 
group by room_type
order by total_reviews desc;

select neighbourhood, count(*) as listings,
sum(number_of_reviews) as reviews
from airbnb 
group by neighbourhood
having count(*) >= 20
order by reviews desc
limit 5;

select case 
	when availability_365 <= 50 then 'Low Availability'
    when availability_365 <= 200 then 'Medium Availability'
    else 'High Availability'
    end as availability_category,
    count(*) as listings
    from airbnb 
    group by availability_category;
    
select neighbourhood_group, count(*) as listings, 
round(count(*)* 100 / sum(count(*)) over(), 2) as contribution_pct
from airbnb
group by neighbourhood_group;