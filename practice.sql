use bankingdb;

 -- Display the CustomerID, FirstName and Email of customers whose AccountCreationDate is after 1-Jan-2025.
   select customerid, firstname, email ,accountcreationdate
   from customers
   where accountcreationdate > '2015-01-01';
   
   -- Display all Savings accounts having balance greater than ₹20,000.
   select * from accounts;
   
SELECT accounttype, COUNT(*) AS noofaccounts
FROM accounts
WHERE accounttype = 'savings'
AND balance > 20000
GROUP BY accounttype;

-- Display customers whose Phone number is NOT NULL.

select * from customers;

select concat(firstname, lastname) as FullName, phone
from customers
where phone <> 'Null' ;

-- Display distinct Account Types available in the Accounts table.
select * from accounts;

select distinct accounttype
from accounts;

-- Display customers whose FirstName starts with 'A'.
select Firstname 
from customers
where firstname like 'A%';

-- Display accounts having Balance between ₹20,000 and ₹60,000.
select concat(firstname,lastname) as FullName,balance
from customers c
join accounts a
on  c.customerid = a.customerid
where balance between '20000' and '60000';

-- Display all Deposit transactions whose amount is greater than ₹10000.

select * from transactions;

select  TransactionID, Amount
from transactions
where TransactionType = 'Deposit'
having amount > '10000';

-- Display first 5 customers ordered by CustomerID.

select * from customers;

select firstname 
from customers
limit 5;

-- Display customers after skipping first 3 records.

select concat(firstname, lastname) as FullName
from customers
limit 3,10 ;

-- Display customer names whose phone number is NULL and account was created after 2012-01-01.
select * from customers;
select concat(firstname,lastname) as fullname, phone
from customers
where phone is  NULL
and accountcreationdate > '2012-01-01';

-- Display all customers whose FirstName starts with A OR LastName starts with T .
select concat(firstname,lastname) as FullName
from customers
where FirstName like 'A%'
and lastname like 'T%';

-- Display customers whose CustomerID is IN (101,102,105,109) and phone number is not NULL.

select concat(firstname, lastname) as FullName,phone
from customers 
where customerid in('101','102','105','109')
and phone is not null;

-- Display transactions whose Amount is between ₹2,000 and ₹10,000 and TransactionType is Deposit.
select transactionid ,transactiontype, amount
from transactions
where TransactionType = 'Deposit'
having amount between 2000 and 10000;

select * from transactions;

-- Display distinct BranchIDs from Accounts where balance is greater than ₹30,000.

select distinct branchid 
from accounts
where balance > '30000';

select * from accounts;

-- Display customers whose email contains gmail and first name ends with a.

select email 
from customers
where email like '%gmail%'
and firstname like '%a';

select * from customers;

-- Display customers whose DateOfBirth is between 2001 and 2005.

select concat(firstname, lastname) as FullName, DateofBirth
from customers
where DateOfBirth between '2001-01-01' and '2005-01-01';

-- Display first 3 Savings accounts having balance greater than ₹30,000.

select c.firstname, a.Accountid
from customers c
join accounts a
on c.CustomerID = a.CustomerID
where balance > '30000'
limit 3;

-- Display customers whose FirstName starts with k and Phone IS NULL.

select firstname
from customers
where firstname like 'K%'
and phone is null;

-- Display accounts whose balance is NOT BETWEEN ₹20,000 and ₹50,000.

select c.firstname, a.accountid, a.balance
from customers c
join accounts a
on c.CustomerID = a.CustomerID
where balance  not between '20000'  and '50000';

-- Display customers whose CustomerID is NOT IN (101,102,103).

select concat(firstname, lastname) as FullName
from customers
where CustomerID not in ('101','102','103');

-- Display transactions that are Withdrawal and amount is less than ₹50000.

SELECT 
    transactionid, amount
FROM
    transactions
WHERE
    TransactionType = 'Withdrawal'
        AND amount < '50000';

-- Display all Savings accounts belonging to Branch 1 or Branch 3.

SELECT *
FROM accounts
WHERE accounttype = 'Savings'
  AND branchid = 1 OR branchid = 3;
  
-- Display customers whose first name contains ad

select firstname 
from customers
where firstname like 'ad%';

-- Display accounts whose balance is greater than ₹30,000 but less than ₹80,000.

select * from accounts;

select accountid ,balance
from accounts
where balance > '30000' and balance < '80000' ;

-- Display Savings accounts having balance greater than ₹90,000 AND belonging to Branch 1.

select accountid, balance
from accounts
where branchid = '1'
having balance > '90000';

select * from accounts;

-- Display customers whose last name starts with S and were created after 2019.
 select * from customers;
 
 select firstname, lastname
 from customers
 where lastname like 's%'
 and accountcreationdate between '2019-01-01' and '2019-12-30';
 
 -- Display transactions whose amount is IN (2000,3000,5000,7000)
 select * from transactions;
 select transactionid 
 from transactions 
 where amount in (1000,2000,3300,4000);
 
 -- Display customers whose first name starts with R or P, phone number is available and CustomerID is greater than 103.
 select * from customers;
 select concat(firstname, lastname) as FullName 
 from customers
 where  FirstName like 'R%' or firstname like 'P%'
 and  phone is not null
 and CustomerID > 103;
 
 SELECT CONCAT(FirstName, ' ', LastName) AS FullName
FROM customers
WHERE FirstName LIKE 'R%' OR FirstName LIKE 'P%'
  AND Phone IS NOT NULL
  AND CustomerID > 103;
  
  SELECT CustomerID, FirstName, LastName, Phone
FROM customers
WHERE (FirstName LIKE 'R%' OR FirstName LIKE 'P%')
  AND Phone IS NOT NULL;
  
-- Display customers whose email contains gmail but phone number is missing.

select concat(firstname, lastname) as FullName
from customers
where email like '%gmail%'
and phone is null;

select * from customers;

-- Display first 5 customers whose FirstName starts with A or P, ordered by CustomerID.

select concat(firstname, lastname) as FullName
from customers
where FirstName like 'A%' or FirstName like 'P%'
order by customerid ;

-- Display Savings and Salary accounts whose balance is greater than ₹15,000 and less than ₹60,000.

select concat(c.firstname, c.lastname) as FullName,a.balance
from customers c 
join accounts a
on c.CustomerID = a.CustomerID
where AccountType = 'Savings'
and Balance > '15000' and Balance < '60000' ;

select * from accounts;

-- Display customers whose CustomerID is IN (101,103,105,107,109) and DateOfBirth is between 2000 and 2004.

select Firstname 
from customers
where CustomerID in (101,103,105,107,109) 
and DateOfBirth between '2000-01-01' and '2004-12-30';

-- Display distinct AccountTypes where balance is greater than ₹20,000.

select distinct AccountType
from accounts
where balance > '20000';

-- Display customers after skipping first 2 records and display only the next 4 records.

select * from customers
limit 2,4;

-- Display accounts whose BranchID is IN (1,2) and balance is between ₹20,000 and ₹70,000.

select accountid, balance 
from accounts 
where branchid in (1,2)
and balance between '20000' and '70000';

-- Display all accounts that are not Savings accounts and have a balance greater than ₹30,000.

select * from accounts
where accounttype <> 'savings'
and balance > 30000;

select * from accounts
where accounttype not in ('savings')
and balance > 30000;

-- Display accounts whose balance is not between ₹20,000 and ₹50,000.

select * from accounts
where balance not between '20000' and '50000';

select * from accounts;

-- Display all transactions except Deposit transactions.
select * from transactions
where TransactionType <> 'deposit';

-- Display distinct account types except Current.

select distinct accounttype from accounts
where accounttype not in ( 'current');

select distinct accounttype from accounts
where accounttype <> 'current';

-- Display customers who have phone numbers available but were created before 2014.

select * from customers;

select concat(firstname,' ', lastname) as FullName, phone, Accountcreationdate
from customers
where phone is not null
and AccountCreationDate < '2014-12-30';

-- Display first 3 Savings accounts after skipping the first 2 Savings accounts.

select * from accounts
where accounttype = 'savings'
limit 2,3; 

-- Display customers whose CustomerID is between 101 and 110 but not equal to 105 or 108.

select * from customers
where customerid between '101' and '110'
and customerid not in (105,108);

-- Display transactions whose amount is greater than ₹20000 but not equal to ₹45000.

select * from transactions
where amount > '20000'
and amount <> '45000';

-- Display customers whose FirstName starts with P or ends with T.

select * from customers
where FirstName like 'P%' or FirstName like '%T';

-- Display accounts whose AccountType is Savings or Current but balance is not between ₹10,000 and ₹40,000.

select * from accounts
where accounttype in ('savings','current') 
and balance not between 10000 and 50000;

-- Display customers whose email contains gmail but FirstName does not contain A.

select * from customers
where email like '%gmail%'
and FirstName not like 'a%';

-- Display all Savings accounts having balance greater than ₹20,000 OR belonging to Branchid 1.
select * from accounts;
select * from accounts
where Balance > '80000'
or BranchID = '1';

-- Display customers whose FirstName starts with A or R and whose CustomerID is greater than 105.

select * from customers
where (FirstName like 'A%' or FirstName like 'R%')
and customerid > 105; 

-- Display accounts whose balance is less than ₹10,000 OR greater than ₹80,000.

select * from accounts
where balance < 30000
or balance > 80000;

-- Display customers whose email starts with a OR phone number is NULL, but whose CustomerID is greater than 105.

select * from customers 
where (email like 'a%' or phone is null)
and customerid > 105;

-- Display customers whose FirstName starts with A, Phone IS NOT NULL, CustomerID is between 101 and 110, and AccountCreationDate is after 2009-01-31.

select * from customers
where firstname like 'A%'
and phone is not null
and customerid between '101' and '110'
and AccountCreationDate > '2009-01-31';

select * from customers;

-- Display customers whose FirstName contains a but LastName does not contain a.

select * from customers 
where FirstName like '%A%'
and lastname not like '%A%';

-- Display only 4 customers after skipping the first 3 customers, ordered by FirstName.

select * from customers
order by FirstName
limit 3,4;
