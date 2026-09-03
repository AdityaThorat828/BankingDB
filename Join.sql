select * from transactions;
select * from accounts;
select * from branches;
select * from employees;
select * from customers;
use bankingdb;

insert into transactions
values 
(18,'2026-04-29', 99999, 'Deposit' , 1007),
(19,'2025-09-03' , 6000,'Withdrawal' , 1008),
(20,'2023-10-11' , 2000,'Deposit' , 1001);

-- Display the CustomerID, FirstName, LastName, AccountType, and Balance of all customers who have an account.

select  c.Customerid, c.Firstname, c.Lastname,a.Accounttype ,a.balance
from customers c
join accounts a
on  c.CustomerID = a.CustomerID ; 

-- Display the customers full name along with their AccountID, AccountType, and Balance.Use CONCAT() to combine first name and last name.

select concat(c.firstname,c.lastname) as FullName, a.Accountid , a.Accounttype , a.Balance
from customers c
join accounts a
on c.CustomerID = a.CustomerID;

-- Display all customers who have a Savings account.

select concat(c.Firstname, c.lastname) as fullname ,Accountid,balance
from customers c
join  accounts a
on c.CustomerID = a.CustomerID
where AccountType = 'Savings';

-- Display customers whose account balance is greater than 30000.

select concat(c.Firstname, c.lastname) as fullname ,Accounttype,balance
from customers c
join  accounts a
on c.CustomerID = a.CustomerID
where balance > '30000';

-- Display customers whose account type is not Savings.

select concat(c.Firstname, c.lastname) as fullname ,Accounttype,balance
from customers c
join  accounts a
on c.CustomerID = a.CustomerID
where accounttype not in ('savings');

-- Display customers whose account balance is between 20,000 and 50,000.

select concat(c.Firstname, c.lastname) as fullname ,Accounttype,balance
from customers c
join  accounts a
on c.CustomerID = a.CustomerID
where balance between '20000' and '50000';

-- Display customers whose first name starts with S.

select concat(c.Firstname, c.lastname) as fullname ,Accounttype,balance
from customers c
join  accounts a
on c.CustomerID = a.CustomerID
where firstname like 'S%';

-- Display the full name and account details of customers whose last name ends with e.

select concat(c.Firstname, c.lastname) as fullname ,Accounttype,balance
from customers c
join  accounts a
on c.CustomerID = a.CustomerID
where LastName like '%E';

-- Display customers who: have a Savings account AND balance is greater than 20,000.

select concat(c.Firstname, c.lastname) as fullname ,Accounttype,balance
from customers c
join  accounts a
on c.CustomerID = a.CustomerID
where Accounttype = 'Savings'
and balance >20000;

-- Display customers who: have a Savings account OR have a balance greater than 70,000.

select concat(c.Firstname, c.lastname) as fullname ,Accounttype,balance
from customers c
join  accounts a
on c.CustomerID = a.CustomerID
where Accounttype = 'Savings'
or balance >70000;

-- Display customers who do not have a Current account.

select concat(c.Firstname, c.lastname) as fullname ,Accounttype,balance
from customers c
join  accounts a
on c.CustomerID = a.CustomerID
where AccountType <> 'Current';

-- 	Display: Customer ID Full name in uppercase, Account type, Balance
--  Use:UPPER() CONCAT()

select UPPER(Concat(Firstname,lastname)) as FullName, UPPER(a.Accounttype), a.balance
from customers c
join accounts a
on c.CustomerID = a.CustomerID;

-- Display the customers name in the following format:R.Sharma,K.Tiwari,N.Singh
-- Use SUBSTRING() and CONCAT().

select   concat(substring(Firstname,1,1),'.',lastname) as Fullname
from customers;

-- Display customers whose first name contains the letter a.Use LIKE.

select c.Firstname,a.accountid,a.balance
from customers c
join accounts a
on c.CustomerID = a.CustomerID
where FirstName like '%a%';

-- Display: Customer ID,Full name,Number of characters in the customers first name,Account balance
-- Use CHAR_LENGTH(). 

SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS FullName,
    CHAR_LENGTH(c.FirstName) AS FirstNameCharacters,
    a.Balance AS AccountBalance
FROM Customers c
JOIN Accounts a
    ON c.CustomerID = a.CustomerID;
    
    
-- Display customers whose first name has exactly 5 characters.

select Firstname,lastname
from customers
where char_length(firstname) = '5';

-- Now combine Customers and Accounts.

select *
from customers c
join accounts a
on c.customerid = a.CustomerID;

-- Display: Customer name,Account creation date,Account type,Balance for customers whose account was created in 2025.
-- Use: YEAR()

select concat(c.Firstname, c.Lastname) as FullName, c.accountcreationdate, a.accounttype, a.balance
from customers c
join accounts a
on a.CustomerID = c.CustomerID
where year(accountcreationdate) = 2015;


-- Display customers whose account was created after 1 January 2025.

select * 
from customers c
join  accounts a
on c.CustomerID = a.CustomerID
where year(AccountCreationDate) > 2014;

-- Display customers whose account was created between: 2012-01-01 and 2019-12-31
-- Use BETWEEN.

select * 
from customers c
join accounts a 
on c.CustomerID = a.CustomerID
where year(accountcreationdate) between 2012 and 2019;

select * 
from customers c
join accounts a 
on c.CustomerID = a.CustomerID
where accountcreationdate between '2012-01-01' and '2019-12-31';

