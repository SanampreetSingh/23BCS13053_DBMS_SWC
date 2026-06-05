-- Question 1

CREATE TABLE transactions
(
transaction_id INT PRIMARY KEY,
merchant_id INT,
credit_card_id INT,
amount INT,
transaction_timestamp TIMESTAMP
);

INSERT INTO transactions
VALUES
(1, 101, 1, 100, '2022-09-25 12:00:00'),
(2, 101, 1, 100, '2022-09-25 12:08:00'),
(3, 101, 1, 100, '2022-09-25 12:28:00'),
(4, 102, 2, 300, '2022-09-25 12:00:00'),
(6, 102, 2, 400, '2022-09-25 14:00:00');

Select count(*) as payment_count from transactions as A
where (
Select count(*)
from transactions 
where credit_card_id=A.credit_card_id and merchant_id=A.merchant_id
and amount=A.amount and transaction_timestamp>=A.transaction_timestamp and (A.transaction_timestamp-transaction_timestamp)<='00:10:00'
)>=3



--Question 2

CREATE TABLE user_actions
(
user_id INT,
event_id INT,
event_type VARCHAR(20),
event_date TIMESTAMP
);
INSERT INTO user_actions
VALUES
(445, 7765, 'sign-in', '2022-06-05 12:00:00'),
(742, 6458, 'sign-in', '2022-06-10 12:00:00'),
(648, 3124, 'like', '2022-06-18 12:00:00'),
(445, 3634, 'like', '2022-07-05 12:00:00'),
(742, 1374, 'comment', '2022-07-15 12:00:00'),
(999, 5555, 'sign-in', '2022-07-20 12:00:00');


Select 6 as month,(
Select count(distinct user_id) as monthly_active_users from 
user_actions as A 
where user_id in (Select user_id from user_actions where A.user_id = user_id and event_date between '2022-06-01 12:00:00' and '2022-06-30 12:00:00') 
and (( event_date> '2022-05-01 12:00:00' and event_date<'2022-06-01 12:00:00') or (event_date> '2022-07-01 12:00:00' and event_date<'2022-08-01 12:00:00'))
)



--Question 3
drop table submissions
CREATE TABLE Submissions (
sub_id INT,
parent_id INT
);
INSERT INTO Submissions (sub_id, parent_id) VALUES
(1, NULL),
(2, NULL),
(1, NULL),
(12, NULL),
(3, 1),
(5, 2),
(3, 1),
(4, 1),
(9, 1),
(10, 2),
(6, 7);

Select distinct sub_id as post_id ,
(Select count(distinct sub_id) from submissions 
where parent_id=A.sub_id
)
from submissions as A 
where parent_id is null
order by post_id


