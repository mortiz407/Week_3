--Manuel Ortiz
alter table orders
add constraint fk_orders_user
foreign key (USERID)
references USERBASE(USERID);

alter table orders
add constraint fk_orders_product
foreign key (PRODUCTCODE)
references PRODUCTLIST(PRODUCTCODE);

alter table reviews
add constraint fk_reviews_user
foreign key (USERID)
references USERBASE(USERID);

alter table reviews
add constraint fk_reviews_product
foreign key (PRODUCTCODE)
references PRODUCTLIST(PRODUCTCODE);

alter table userlibrary
add constraint fk_userlibrary_user
foreign key (USERID)
references USERBASE(USERID);

alter table userlibrary
add constraint fk_userlibrary_product
foreign key (PRODUCTCODE)
references PRODUCTLIST(PRODUCTCODE);

COMMIT;

select
FIRSTNAME || ' ' || LASTNAME as FULL_NAME,
USERNAME
from USERBASE
where trunc(months_between(sysdate, BIRTHDAY)/ 12)  >= 18;

commit;

select 
max(length(USERNAME)) as max_username,
avg(length(USERNAME)) as avg_username
from USERBASE;

commit;

select question
from SECURITYQUESTION
where question like 'What is%'
or question like 'What was%';

commit;

select productcode,
min(rating) as lowest_rating,
count(*) as review_count
from REVIEWS
group by productcode
order by review_count desc;

commit;

select productcode,
count(*) as users_buy_product
from WISHLIST
where position = 1
group by productcode;

commit;

select userid,
sum(price) as spent
from ORDERS
group by userid;

commit;

select purchasedate,
sum(price) as profit
from ORDERS
group by purchasedate
order by profit desc;

commit;

select productcode,
sum(hoursplayed) as totalhoursplayed
from USERLIBRARY
group by productcode
order by totalhoursplayed desc
fetch first 5 rows only;

commit;

create view USERINFRACTION as
select userid,
count(*) as infraction_count
from INFRACTIONS
group by userid
order by infraction_count desc;

commit;

create view userinfrationrule as 
select userid,
rulenum,
count(*) as infraction_count
from INFRACTIONS
group by userid,
rulenum
order by userid;

commit;

select rulenum,
penalty,
count(*) as penalty_count
from INFRACTIONS
group by rulenum,
penalty
order by rulenum;

commit;

select
avg(to_date(dateupdated, 'MM/DD/YYYY') - to_date(datesubmitted, 'MM/DD/YYYY')) as avg_turnaround,
max(to_date(dateupdated, 'MM/DD/YYYY') - to_date(datesubmitted, 'MM/DD/YYYY')) as max_turnaround,
min(to_date(dateupdated, 'MM/DD/YYYY') - to_date(datesubmitted, 'MM/DD/YYYY')) as min_turnaround
from USERSUPPORT
where upper(status) = 'RESOLVED';

commit;

select email,
issue,
count(*) as issue_count,
datesubmitted
from usersupport
where upper(status) = 'NEW'
group by email, 
issue, 
datesubmitted
order by issue_count desc;

commit;

select userid,
firstname,
lastname,
password
from USERBASE
where lower(password) like '%' || lower(firstname) || '%'
or lower(password) like '%' || lower(lastname) || '%';

commit;

select publisher,
avg(price) as avg_price
from PRODUCTLIST
group by publisher
order by publisher asc;

commit;

create view OLDPRODUCT as
select productname,
price - (price * 0.25) as discount_price
from PRODUCTLIST
where releasedate <= add_months(sysdate, -12 * 5);

commit;

select genre,
max(price) as max,
min(price) as min
from PRODUCTLIST
group by genre
order by genre;

commit;

create view week_chatlog as
select *
from CHATLOG
where datesent between sysdate - 7 and sysdate;

commit;

create view recent_penalties as
select userid,
dateassigned,
penalty
from INFRACTIONS
where penalty is not null
and dateassigned >= add_months(sysdate, -1);
select *
from recent_penalties;

commit;