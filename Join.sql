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

-- Find the average transaction amount for each customer.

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

-- Display: Customer name, Account creation date, Account type and calculate the number of days since account creation.
-- Use: DATEDIFF() 

select concat(c.Firstname, c.lastname) as FullName,datediff(curdate(),accountcreationdate) as TotalDays,a.accounttype
from customers c 
join accounts a
on a.CustomerID = c.customerid;

select concat(c.Firstname, c.lastname) as FullName,timestampdiff(Day,accountcreationdate,curdate()) as TotalDays,a.accounttype
from customers c 
join accounts a
on a.CustomerID = c.customerid;

-- Display: Customer name, Date of birth, Age, along with their account information.
-- Use: DATEDIFF() and calculate approximate age in years.

select concat(c.firstname, c.lastname) as FullName, Floor(datediff(curdate(),Dateofbirth)/365) as AGEINYEARS,a.accountid,a.accounttype,a.balance
from customers c
join accounts a
on c.CustomerID = a.CustomerID;

-- Display: Customer name,Date of birth,Age along with their account information.
-- Use: DATEDIFF() and calculate approximate age in years. 

select concat(c.Firstname, c.Lastname) as FullName, Dateofbirth,Floor(datediff(curdate(),Dateofbirth)/365) as AGE, a.accountid,a.accounttype,a.balance
from customers c
join accounts a 
on c.customerid = a.customerid;

-- Find the total balance held by all customers.
-- Output: Total Balance
-- Use: SUM() 

select concat(c.Firstname,c.lastname),sum(Balance) as TotalBalance
from customers c 
join accounts a 
on c.customerid = a.customerid
group by c.firstname,c.lastname;

-- Find the average account balance of customers.

select FirstName,avg(Balance) as AvgBalance
from customers c 
join accounts a
on c.customerid = a.customerid
group by Firstname;

-- Find the maximum account balance among customers.

select Concat(Firstname, lastname) as FullName, a.balance as HighestBalance
from customers c 
join accounts a
on c.customerid = a.customerid
where a.balance = (select max(balance)from accounts);

-- Find the minimum account balance among customers.

SELECT c.FirstName, c.LastName, a.Balance
FROM Customers c
INNER JOIN Accounts a
ON c.CustomerID = a.CustomerID
ORDER BY a.Balance ASC;

select concat(c.firstname, c.lastname) as fullname ,a.balance as Lowestbalance
from customers c
join accounts a 
on c.customerid = a.customerid
where a.balance = (select min(balance) from accounts); 

-- Find the number of customers who have accounts. Use: COUNT() 

select count(distinct c.customerid) as Numberofcustomers 
from customers c
inner join accounts a 
on c.customerid = a.customerid; 

-- Find the total balance of Savings account holders.

select  sum(a.balance) as Totalbalance,a.accounttype
from customers c 
join accounts a
on c.customerid = a.customerid
where accounttype = 'savings';

-- Find the average balance of Current account holders.

select avg(balance) as AVERAGECURRENTBALANCE, a.accounttype
from customers c
join accounts a 
on c.customerid = a.customerid 
where accounttype = 'current'; 

select avg(balance) as AVERAGECURRENTBALANCE, a.accounttype
from customers c
join accounts a 
on c.customerid = a.customerid 
group by accounttype;

-- Find the number of accounts held by each customer.
-- Output: Customer Name
-- Number of Accounts 

select c.firstname,count(a.customerid) as TotalAccounts
from customers c 
join accounts a 
on c.customerid = a.customerid
group by firstname;

-- Find the total balance held by each customer.
-- Output: Customer Name,Total Balance.

select concat(c.firstname,c.lastname) as FullName, sum(a.balance) as TotalBalance
from customers c 
join accounts a 
on c.customerid = a.customerid 
group by c.firstname,c.lastname;

-- Find the average account balance for each customer. 

select concat(c.firstname, c.lastname) as FullName, avg(balance) as AVGACCOUNTBALANCE
from customers c
join accounts a 
on c.customerid = a.customerid 
group by c.firstname,c.lastname; 

-- Find the number of customers for each account type.
-- Output: AccountType, NumberOfCustomers.

select a.accounttype, count(a.customerid) NumberofCustomers
from customers c
join accounts a 
on c.customerid = a.customerid
group by accounttype;

-- Find the total balance for each account type. 

select a.accounttype, sum(a.balance) as TOTALBALANCE
from customers c
join accounts a 
on c.customerid = a.customerid 
group by accounttype; 

-- Find the average balance for each account type. 

select c.firstname,a.accountid,avg(a.balance) as AVERAGEBALANCE 
from customers c 
join accounts a 
on c.customerid = a.customerid 
group by a.accountid; 

-- Find the highest balance held by each account type.
-- Output: AccountType, HighestBalance. 

select  a.accounttype, max(a.balance) as HighestBalance
from customers c 
join accounts a 
on c.customerid = a.customerid 
group by accounttype;

-- Find the number of customers for each branch.
-- You will need: Customers ,Accounts, Branches

select b.branchid ,count(c.customerid) as NumberofCustomers 
from customers c
join accounts a 
on c.customerid = a.customerid 
join branches b 
on a.branchid = b.branchid 
group by branchid;


select b.branchid,count(a.customerid) as Numberofcustomers 
from accounts a
join branches b 
on a.branchid = b.branchid 
group by branchid;

-- Find customers whose total account balance is greater than ₹90,000. 

select concat(c.firstname, c.lastname) as FullName , sum(a.balance) as TotalBalance 
from customers c 
join accounts a 
on a.customerid = c.customerid 
group by c.firstname,c.lastname
having sum(a.balance) > 90000;

-- Find account types having an average balance greater than ₹210000.

select a.accounttype , avg(a.balance) as AVERGAEBALANCE 
from customers c 
join accounts a 
on a.customerid = c.customerid 
group by accounttype
having avg(a.balance) > 210000; 

-- Find branches having more than 2 accounts.

select b.branchid,count(a.customerid) as NUMBEROFACCOUNTS
from accounts a
join branches b 
on a.branchid = b.branchid 
group by b.branchid 
having count(a.customerid) > 2; 

-- Find branches whose total account balance is greater than ₹10,00,000.

select b.branchid, sum(a.balance) as TotalBalance
from accounts a 
join branches b 
on a.branchid = b.branchid 
group by branchid 
having sum(a.balance) > 1000000; 

-- Find customers who have more than one account. 

select concat(c.firstname,c.lastname) as FullName, a.customerid,count(a.accountid) as TOTALACCOUNTS
from customers c 
join accounts a 
on a.customerid = c.customerid 
group by customerid
having count(a.accountid) > 1;  


-- Display: Customer name,Account ID, Account type, Balance, Branch name

select concat(c.firstname,c.lastname) as FullName, a.accountid, a.accounttype,a.balance,b.branchname 
from customers c 
join accounts a 
on c.customerid = a.customerid
join branches b 
on a.branchid = b.branchid;

-- Display all Savings account customers along with their branch name. 
select concat(substring(c.firstname,1,1),'.',c.lastname) as FullName, a.accounttype,b.branchname
from customers c 
join accounts a 
on a.customerid = c.customerid 
join branches b 
on a.branchid = b.branchid; 

-- Display customers belonging to the Nagpur Branch.
-- Use: WHERE 

select concat(c.firstname,c.lastname) as FullName, b.branchname 
from customers c 
join accounts a 
on  c.customerid = a.customerid 
join branches b 
on a.branchid = b.branchid
where branchname = 'Nagpur Branch';

-- Display customers belonging to either:Nagpur Branch ,Pune Branch 

select concat(c.Firstname,c.lastname) as FullName, b.BranchName 
from customers c 
join accounts a 
on c.customerid = a.customerid 
join branches b 
on a.branchid = b.branchid 
where branchname in ('Nagpur Branch', 'Pune City'); 

-- Display customers who do not belong to the Mumbai Branch.
-- Use NOT IN.

select concat(c.firstname,c.lastname) as FullName, b.Branchname
from customers c 
join accounts a 
on c.customerid = a.customerid 
join branches b 
on a.branchid = b.branchid 
where branchname not in ('Mumbai Central'); 

-- Display customers whose branch name starts with 'N'.
-- Use LIKE

select c.firstname,b.branchname 
from customers c
join accounts a 
on a.customerid = c.customerid 
join branches b 
on a.branchid = b.branchid 
where branchname like 'N%'; 

-- Display: Customer Name,Branch Name,Account Type,Balance for accounts having balance between 20,000 and 60,000.

select c.firstname, b.branchname, a.accounttype, a.balance 
from customers c 
join accounts a 
on a.customerid = c.customerid 
join branches b 
on b.branchid = a.branchid 
where balance between 20000 and 60000 ;

-- Display: Customer name ,Account ID ,Transaction ID ,Transaction date ,Transaction type ,Amount. 

select  concat(c.firstname,c.lastname) as FullName, a.accountid, t.transactionid, t.transactiondate, t.transactiontype, a.balance 
from customers c 
join accounts a 
on c.customerid = a.customerid
join transactions t
on t.accountid =  a.accountid;

-- Display all Deposit transactions along with the customer's name.

select concat(c.firstname,c.lastname) as FullName, t.transactionid , t.transactiondate , t.transactiontype 
from customers c 
join accounts a 
on c.customerid = a.customerid 
join transactions t 
on t.accountid = a.accountid 
where transactiontype = 'Deposit' ; 

-- Display all Withdrawal transactions greater than 20,000 along with the customer name.
 
select concat(c.firstname,c.lastname) as FullName, t.transactiontype, t.amount 
from customers c 
join accounts a
on c.customerid = a.customerid 
join transactions t 
on t.accountid = a.accountid 
where amount > 20000 
and transactiontype = 'withdrawal';

-- Display transactions between: 2025-01-01 and 2025-02-28 along with customer name.

select concat(c.firstname,c.lastname) as FullName, t.transactiondate 
from customers c 
join accounts a 
on c.customerid = a.customerid 
join transactions t 
on t.accountid = a.accountid 
where t.transactiondate between '2025-01-01' and '2025-02-28'; 

-- Display transactions where the amount is between 2,000 and 10,000.

select concat(c.firstname,c.lastname) as FullName, t.amount 
from customers c 
join accounts a 
on c.customerid = a.customerid 
join transactions t 
on t.accountid = a.accountid 
where t.amount between '2000' and '10000'; 

-- Display transactions performed by customers whose first name starts with 'P'. 

select concat(c.firstname,c.lastname) as FullName, t.amount 
from customers c 
join accounts a 
on c.customerid = a.customerid 
join transactions t 
on t.accountid = a.accountid 
where t.amount between '2000' and '10000'
and c.firstname like 'P%'; 

-- Find the total transaction amount for each customer.
-- Output: Customer Name ,Total Transaction Amount.

select concat(c.firstname,c.lastname) as FullName, sum(amount) as Totalamount
from customers c
join accounts a 
on c.customerid = a.customerid 
join transactions t 
on a.accountid = t.accountid 
group by c.firstname,c.lastname;

-- Find the average transaction amount for each customer.

select concat(c.firstname,c.lastname) as FullName, avg(t.amount) as AVERAGETRANSACTION 
from customers c 
join accounts a 
on a.customerid = c.customerid 
join transactions t 
on a.accountid = t.accountid 
group by c.firstname,c.lastname;

-- Find the number of transactions performed by each customer. 

select  concat(c.firstname,c.lastname) as FullName, count(t.transactiontype) as NoOfTransactions 
from customers c 
join accounts a 
on a.customerid = c.customerid 
join transactions t 
on t.accountid = a.accountid 
group  by c.firstname,c.lastname;

-- Find the total Deposit amount for each customer 

select concat(c.firstname,c.lastname) as FullName , sum(t.amount) as TotalDeposit 
from customers c 
join accounts a 
on a.customerid = c.customerid 
join transactions t 
on t.accountid = a.accountid 
where transactiontype = 'Deposit'
group by c.firstname,c.lastname;

-- Find the total Withdrawal amount for each customer. 

select concat(c.firstname,c.lastname) as FullName, sum(t.amount) as TotalAmount 
from customers c 
join accounts a 
on c.customerid = a.customerid 
join transactions t 
on a.accountid = t.accountid 
where transactiontype = 'Withdrawal'
group by c.firstname,c.lastname;

-- Find the total Deposit and Withdrawal amount for each customer.
-- Output: Customer Name,Transaction Type,Total Amount. 

select concat(c.firstname,c.lastname) as FullName,t.transactiontype, sum(t.amount) as TotalAmount 
from customers c
join accounts a 
on a.customerid = c.customerid 
join transactions t
on a.accountid = t.accountid 
group by c.firstname,c.lastname,t.transactiontype;

-- Find customers whose total transaction amount exceeds ₹10,000.

select concat(c.firstname,c.lastname) as FullName, sum(t.amount) as TotalAmount
from customers c 
join accounts a 
on c.customerid = a.customerid 
join transactions t 
on a.accountid = t.accountid 
group by c.firstname,c.lastname 
having sum(t.amount) > "20000";

-- Find customers who have performed more than 1 transaction. 

select concat(c.firstname,c.lastname) as FullName , count(t.transactiontype) as TransactionsPer
from customers c 
join accounts a 
on a.customerid = c.customerid 
join transactions t 
on a.accountid = t.accountid 
group by c.firstname,c.lastname 
having count(t.transactiontype) > 1;

-- Find the customer who has performed the highest total transaction amount.

select concat(c.firstname,c.lastname) as FullName, sum(t.amount) as TotalAmount
from customers c 
join accounts a 
on a.customerid = c.customerid 
join transactions t 
on a.accountid = t.accountid 
group by c.firstname,c.lastname 
order by totalamount desc
limit 1;

-- Display: Customer name ,Loan ID ,Loan amount ,Interest rate 


