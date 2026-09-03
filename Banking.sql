CREATE DATABASE BankingDB;
USE BankingDB;
CREATE TABLE Customers (
                CustomerID int primary key,
                FirstName  Varchar(50),
                LastName   Varchar(50),
                Email      Varchar(100),
                Phone      Varchar(15),
                AccountCreationDate date
);
describe customers; 

SELECT * FROM bankingdb.customers;

create table Accounts (
	AccountID INT,
    AccountType Varchar(20),
    Balance decimal(10,2)
);

describe Accounts;

create table Transactions(
         TransactionID INT,
         TransactionDate date,
         Amount decimal(10,2),
         TransactionType varchar(20)
);

describe transactions;

create table Branches(
         BranchID int,
         BranchName varchar(100),
         BranchAddress varchar(200),
         BranchPhone varchar(15)
);

desc Branches;  

create table AccountBranches(
             AssignmentDate date
);
create table Loans(
	   LoanID int,
       LoanAmount decimal(10,2),
       InterestRate decimal(5,2),
       StartDate DATE,
       EndDate date
);
alter table Customers
add DateOfBirth DATE;

alter table Customers
modify Phone varchar(50);

alter table Accounts 
add constraint chk_MinBalance
check (Balance >= 1000);

drop table AccountBranches;

alter table Accounts
add CustomerID int;

alter table Accounts
Add constraint	FK_Accounts_Customers
foreign key (CustomerID)
references Customers(CustomerID);

desc accounts;

alter table Loans
Add constraint	FK_Loans_Customers
foreign key (CustomerID)
references Customers(CustomerID);

alter table Accounts
add constraint 
primary key(AccountID);

alter table Customers
modify FirstName varchar(50) not null;

alter table customers
add constraint uq_Email unique(Email);

alter table Branches 
add constraint
primary key(BranchID);

alter table Accounts 
add BranchID int;

alter table Accounts
Add constraint	FK_Branch_Customers
foreign key (BranchID)
references Branches(BranchID);  

-- Transactions connect with accounts 
alter table Transactions
ADD constraint PK_Transactions
primary key (TransactionID);


alter table Transactions
add AccountID int;

ALTER TABLE Transactions
ADD CONSTRAINT fk_transactions_accounts
FOREIGN KEY (AccountID)
REFERENCES Accounts(AccountID);

alter table Loans
add constraint
primary key(LoanID);

alter table Loans
add CustomerID int;
 
ALTER TABLE Loans
ADD CONSTRAINT fk_Loans_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);



 select

   Constraint_name,
   constraint_TYPE
   FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
   WHERE TABLE_SCHEMA = 'bankingdb'
   AND Table_Name = 'Accounts';
   
   SHOW CREATE TABLE Accounts;
   select * from customers;
   
   INSERT INTO Accounts
   (AccountID,AccountType,Balance)
   values
   (101,'Savings',25000);
   
   Select * from accounts;
   
   update accounts
   set AccountID =102
   where AccountID = 201;
   
   update accounts
   set Balance =49000
   where AccountID = 102;
   
   insert into customers
   (CustomerID,FirstName,LastName,Email,Phone,AccountCreationDate,DateofBirth)
   values
   (101,'Aditya','Thorat','aditya@gmail.com',9383382736,'2010-10-28','2005-05-05');
   
    Select * from customers;
    
     insert into customers
   (CustomerID,FirstName,LastName,Email,Phone,AccountCreationDate,DateofBirth)
   values
   (102,'Gaurav','Thakre','Gaurav@gmail.com',9747482736,'2015-04-21','2004-08-29');
   
    insert into customers
   (CustomerID,FirstName,LastName,Email,Phone,AccountCreationDate,DateofBirth)
   values
   (103,'Yash','Borade','Yash@gmail.com',8667482736,'2015-09-11','2004-02-07'),
   (104,'Pavan','Sonawane','Pavan@gmail.com',8667362721,'2019-09-13','2007-06-05');
  
   select * from customers;
   
   insert into customers 
   values(105,'Jay','Gosavi','Jay@gmail.com',8587588395,'2013-02-03','2004-05-03');
  
   insert into branches
          (BranchID,BranchName,BranchAddress,BranchPhone)
    values
          (1, 'Mumbai Central', 'MG Road, Mumbai, Maharashtra', '9876543210'),
          (2, 'Pune City', 'FC Road, Pune, Maharashtra', '9876543211'),
          (3, 'Nagpur Branch', 'Sitabuldi, Nagpur, Maharashtra', '9876543212'),
          (4, 'Nashik Branch', 'College Road, Nashik, Maharashtra', '9876543213');
   insert into accounts
       (AccountID,AccountType,Balance)
   values
       (1001,'Savings',30303),
       (1002,'Current',85474),
       (1003,'Savings',57488),
       (1004,'Current',24456);
       
        
	UPDATE accounts
SET CustomerID = 101, BranchID = 1
WHERE AccountID = 1001;

UPDATE accounts
SET CustomerID = 102, BranchID = 2
WHERE AccountID = 1002;

UPDATE accounts
SET CustomerID = 103, BranchID = 3
WHERE AccountID = 1003;

UPDATE accounts
SET CustomerID = 104, BranchID = 4
WHERE AccountID = 1004;
    
   
        
Select * from accounts;
 
     INSERT INTO loans (LoanID, LoanAmount, InterestRate, StartDate, EndDate, CustomerID)
VALUES
(1, 500000.00, 8.50, '2026-01-15', '2031-01-15', 101),
(2, 250000.00, 7.25, '2026-02-10', '2029-02-10', 102),
(3, 750000.00, 9.00, '2026-03-20', '2036-03-20', 103),
(4, 1000000.00, 8.75, '2026-04-05', '2041-04-05', 104);

select * from loans;

     insert into Transactions 
	 values
     (1,'2019-09-13',23000,'Withdrawal',1001),
	 (2,'2024-02-03',3300,'Deposit',1002),
     (3,'2025-06-10',45000,'Withdrawal',1003),
     (4,'2025-03-07',2000,'Deposit',1004);
     
     select * from transactions; 
     
     UPDATE accounts 
     SET
        Balance = balance + 2000
	 Where 
        CustomerID = 102;
        
	UPDATE Customers
    SET 
        Email = 'adityathorat@gmail.com',
        Phone = 8767838392
	where
        CustomerID = 101 ;
    
    select 
       customerid , firstname ,lastname ,phone
	From
       customers;
       
	select 
		 *
	From
        accounts
	where
        AccountType = 'Savings';
     
	select 
		 *
	From
        accounts
	where
        Balance > '32000';
	
    select 
		 *
	From
        accounts
	where
        Balance > '30000' and AccountType = 'Savings'; -- can use and / &&
     
      select 
		 *
	From
        accounts
	where
        Balance > '30000' or AccountType = 'Current'; --  can use or / || 
       
	select 
		 *
	From
        accounts
	where
        not AccountType = 'Savings';
	
    select firstname,lastname,accountcreationdate
    from customers
    where AccountCreationDate > '2015-07-1';
    
     -- Query multiple customers using IN operator (Use phone number)
     
	select firstname,lastname,phone
    from customers
    where phone IN('9747482736','8767838392','8667362721');
    
    select firstname,lastname,phone
    from customers
    where phone='9747482736'or phone='8767838392'or phone='8667362721';
	
    -- Between Operator
    -- Find customers having balance between 20000 to 40000

     select CustomerID, accounttype, balance
     from accounts
     where balance between 20000 and 40000;
     -- The values specified in range are included in the results.
     
	 select CustomerID, accounttype, balance
     from accounts
     where balance >= 20000 and balance <= 40000;
     
     -- LIKE operator
     -- Find all customers whose first name starts with letter "G"
     
     select * from customers 
     where FirstName LIKE 'G%';
     
     select * from customers 
     where LastName LIKE '%e';

-- "  " matches exactly one character.
-- Find all customers whose last name has exactly 6 characters;
select * from customers
where LastName LIKE '______';  

-- ORDER BY clause 
-- sort the accounts table according to customers balance.
select customerID,balance
from accounts 
order by balance;   

-- sort the branches table according to branchname. 
select branchid, branchname
from branches 
order by branchname;

select customerid,balance 
from accounts
order by balance DESC;

-- Sort according to multiple columns
-- Sort accounts table according to the accounttype and balance

select accountid,accounttype, balance , customerid
from accounts
order by AccountType desc,Balance desc;
-- DISTINCT clause
-- Find distinct (unique) account types from accounts table 
select distinct accounttype from accounts;
 
-- Find distinct (unique) Transaction types and AccountID from transaction table
select distinct transactiontype,accountID from transactions;

select * from transactions 
limit 2;

select * from accounts
limit 2;

select * from customers 
limit 3 offset 2;

select * from accounts
order by balance desc 
limit 2;

select * from accounts
order by balance desc 
limit 1 offset 2;

select * from customers;

insert into customers
values
(106,'om','Kapse','omk@gmail.com',NULL,'2012-08-10','2004-04-06'),
(107,'Priyant','Shah','priyants@gmail.com',8393473289,'2011-01-01','2004-09-04'),
(108,'Aditi','Vispute','aditiV@gmail.com',NULL,'2009-08-17','2004-09-28'),
(109,'Shubhangi','Ahirrao','Shubh@gmail.com',NULL,'2012-03-23','2004-09-23'),
(110,'Himanshu','Salunkhe','Hemant@gmail.com',8737373785,'2009-09-09','2004-01-10');

select * from customers
where phone is null;

select * from customers
where phone is not null;

select * from accounts;
  
  insert into accounts
  values
  (1005,'Savings',57474,105,3),
  (1006,'Current',78979,106,2),
  (1007,'Savings',80000,107,3);
  
  select * from transactions;
  
  insert into transactions
  values 
  (5,'2024-03-04',57000,'Withdrawal',1005),
  (6,'2025-01-09',45000,'Deposit',1006),
  (7,'2025-04-11',57000,'Withdrawal',1007);
  
  select * from loans;
  
  insert into loans
  values 
  (5,20000,3.55,'2026-06-10','2027-04-11',105),
  (6,400000,2.00,'2026-09-12','2028-02-04',106);
  
  select
  AccountID,
  AccountType,
  Balance,
  case
      when balance >= 50000 then "High Value Customer"
      else "low Value Customer"
      END AS 'CustomerCategory'
      from accounts;
      
  
  -- Categorize the deposits in the transactions table as per conditions given 
  -- if above 10000(included) High amount
  -- if 5000(included) to 10000 Medium amount
  -- if upto 5000 low Amount
  -- For transaction type withdrawal "Not Applicable"
  
  select
  TransactionID,
  TransactionType,
  Amount,
  case
      when TransactionType = "Deposit" and amount >= 30000 then "High Amount"
      when TransactionType = "Deposit" and Amount >= 20000 then "Medium Amount"
      when TransactionType = "Deposit" and Amount <5000 then "low amount"
      else "Not Applicable"
      end as 'AmountCategory'
      from Transactions
      where transactiontype = "Deposit";
      
      select lastname , length(lastname) from customers;
      
      select length("NAGPUR");
      select length("नागपूर");
      select char_length("NAGPUR");
      select char_length("नागपूर");
      
      select concat("Hero"," ","Honda") as vehiclename;
      select customerid,concat(firstname," ",lastname) as Fullname, phone
      from customers;
      
      select substring("Hello World",1,5);
      
      select customerid, concat(substring(firstname,1,1),".",lastname) as FullName
      from customers;
      
      -- Trim() function
      select length ("  Hello World  ");
      select length(trim("  Hello World  "));
  
      select length(substring("Hello World",6));
       select length(trim(substring("Hello World",6)));
       
	-- replace function
    select replace("Mat mat MAt","M","C");
    
    select avg(Balance) from accounts
    where accounttype = "Savings";
    -- round function
    select round(avg(Balance),2) from accounts
    where accounttype = "Savings";
    
    -- Ceil function
    select ceil (avg(Balance)) from accounts 
    where accounttype = 'Savings';
   
    -- floor() function 
    select floor(avg(Balance)) from accounts
    where accounttype = "savings";
    
    select abs(-3656);
    select abs(-1.34);
    select abs(6.464);
    
    -- Mod values
    select (7/3);
    select mod(7,3);
    
    -- Power()
    select power(2,3);
    select power(1.5,3);
    
    -- Square Root()
    
    select sqrt(123);
    select sqrt(144);
    
    -- Date functions 
    -- Now() function
    select now();
    select curdate();
    select curtime();
    
    -- YEAR() MONTH() DAY()
    select YEAR(Dateofbirth),Month(Dateofbirth),day(Dateofbirth)
    from customers;
    
    select DateOfBirth, year(Dateofbirth) as Year,
    month(Dateofbirth) as Month,
    day(Dateofbirth) as Date
    from customers;
    
    -- Datediff () function...Returns number of days between two dates.
    select concat(firstname," ",lastname) as fullname,dateofbirth,
    floor(datediff(curdate(),dateofbirth)/365) as age from customers;
    
    -- Date_add function
    select concat(firstname," ",lastname) as fullname,accountcreationdate, 
    date_add(accountcreationdate, interval 1 year) as KYCRenewal
    from customers;
    
    -- count function()
    select * from customers;
    select count(*) from customers;
    select count(*) as TotalCustomers from customers;
    select count(phone) as TotalCustomers from customers;
    
    -- sum() function 
    select * from acccounts;
    select sum(balance) as totalbalance from accounts;
    select sum(balance) as savings from accounts
    where accounttype = "savings" ;
    
    -- avg() function
    select * from transactions;
    select avg(amount) from transactions;
    select avg(amount) from transactions
    where transactiontype = "Deposit";
    
    -- Group BY
    select * from transactions;
    select transactiontype ,sum(amount) from transactions
    group by (transactiontype);
    
    select * from accounts;
    select accounttype, count(*) as TotalAccounts,
    sum(balance) as totalbalance,
    avg(balance) as avgBalance
    from accounts
    group by accounttype; 
    
    select *  from branches;
    select branchid,accounttype,count(*) 
    from accounts
    group by branchid,accounttype
    order by branchid,accounttype;
    
    -- having
    
    select branchid,accounttype,count(*) as Noofaccounts
    from accounts
    group by branchid,accounttype
    having noofaccounts >= 2 and ;
    
    select * from loans;
    select * from customers;
    
    -- Inner JOIN
    -- Find all customers having loans with their names,
    -- Interest rate and loan amount 
    
    select c.firstname,c.lastname,l.loanamount,l.interestrate
    from customers c 
    inner join loans l 
    on c.customerID = l.customerID;
    
    -- Find the branch names for all the accountid'savepoint
    -- Include account id, accounttype and branchname, branchaddress
	
    select a.accountid,a.accounttype,b.branchname,b.branchaddress
    from accounts a
    inner join branches b
    on a.branchid = b.branchid
    where accounttype = 'savings';
    
    select * from transactions;
    
    -- Find all the customers name, phone where accounttype type is savings and balance
    select c.Firstname,c.lastname,c.phone,a.accounttype , a.balance
    from customers c
    join accounts a
    on c.customerid = a.customerid
    where accounttype = 'savings';
    
    
    insert into customers 
    (customerid,firstname,lastname,email,phone,accountcreationdate,dateofbirth)
    values
    (111,'Machindra','Gosavi','mach@gmail.com',8585039444,'2006-08-03','1999-04-04'),
    (112,'krishna','Deokar','Krish@gmail.com',null,'2004-05-06','2000-01-01'),
    (113,'Atul','pandit','atul@gmail.com',9373736444,'2003-10-03','2001-09-01');
    select * from customers;
    
    -- left Join
    select c.firstname,c.lastname,c.phone,a.accounttype,a.balance
    from accounts a
    left join customers c
    on c.customerid = a.customerid;
    
    select c.firstname,c.lastname,c.phone,a.accounttype,a.balance
    from customers c
    left join accounts a
    on c.customerid = a.customerid;
    
    select * from branches;
    -- Right Join
    insert into branches 
    values 
    (5,'Pune City','FC Road, Pune, Maharashtra',9876543211);
    
      select * from accounts;
	  select * from transactions;
      
	
      
	insert into accounts
    values
    (1008,'Current',48584,108,1),
    (1009,'Savings',99999,109,2),
    (1010,'Current',876792,110,2),
    (1011,'Savings',992356,111,1);
    
    insert into transactions
    values 
    (8,'2026-07-03',58577,'Deposit',1008),
    (9,'2026-07-03',18577,'Withdrawal',1007),
    (10,'2026-03-09',33332,'Deposit',1009),
    (11,'2026-07-03',10707,'Withdrawal',1009);
    
    insert into transactions
    values
    (12,'2026-02-03',10000,'Deposit',1001),
    (13,'2026-07-03',70000,'Deposit',1003),
    (14,'2025-09-03',58577,'Deposit',1006),
    (15,'2024-01-09',10000,'Withdrawal',1006),
    (16,'2026-07-03',1000,'Withdrawal',1004),
    (17,'2024-01-03',85877,'Deposit',1004);
    
    insert into accounts
    values
    (1012,'Current',48584,105,3),
    (1013,'Savings',99999,104,4),
    (1014,'Current',876792,101,1);
    
    select  c.customerid,accountid,concat_ws(" ",c.firstname,c.lastname)as FullName,a.accounttype,a.balance
    from customers c
    inner join accounts a
    on c.customerid = a.customerid
    order by customerid ;
    
    -- Find the number of accounts held by each customer.
    select c.customerid, c.firstname,c.lastname,count(a.accountid) as TotalAccounts
    from customers c
    left join accounts a
    on c.CustomerID = a.CustomerID
    group by c.customerid;
    
    -- Find the number of customers for each account type.
    select a.accounttype, count(a.customerid) as TotalCustomers
    from accounts a
    left join customers c
    on a.CustomerID = c.CustomerID
    group by a.accounttype;
    
    -- Find customers who have more than one account.
    select c.customerid, concat(c.firstname," ",c.lastname) as Fullname, count(a.accountid) as TotalAccounts
    from customers c
    inner join accounts a
    on a.customerid = c.customerid
    group by c.customerID having TotalAccounts >1;
    
    -- Find a customer who have never performed a transaction.
    select c.customerid,
    concat(c.firstname," ",c.lastname) as fullname, count(t.AccountID) as NoofTransactions
    from customers c 
    join accounts a 
    on c.customerID = a.customerID
    left join transactions t
    on t.accountID = a.AccountID
    group by c.customerid
    having NOofTransactions = 0;
    select * from branches;
    -- Display all branches and their account count, including
    -- branches that have zero accounts.
    select b.branchid,b.branchname,count(a.accountid) as TotalAccounts
    from branches b
    left join accounts a
    on b.branchID = a.branchID
    group by b.branchId
    having totalAccounts > 3;
    
    -- Full OUTER JOIN 
    select * from customers c
	Right join accounts a 
    on c.CustomerID = a.CustomerID;
    
    -- CROSS JOIN 
    select * from customers c 
    cross join accounts a;
    
    create table Employees(
        EmployeeID INT PRIMARY KEY,
        EmployeeName varchar(50) NOT NULL,
        ManagerID INT,
        Department varchar(50),
        Salary decimal(10,2),
        JoiningDate DATE,
        BranchID INT,
        
        FOREIGN KEY (MANAGERID)
        REFERENCES Employees(EmployeeID),
        
        FOREIGN KEY (BranchID)
        REFERENCES Branches(BranchID)
	);
    
    INSERT INTO Employees
    (EmployeeID, EmployeeName, ManagerID, Department, Salary, JoiningDate, BranchID)
VALUES
    (1, 'Rajesh Sharma', NULL, 'Management', 120000.00, '2018-04-15', 1),
    (2, 'Priya Patel', 1, 'Human Resources', 75000.00, '2019-06-10', 2),
    (3, 'Amit Kumar', 1, 'Finance', 82000.00, '2020-01-20', 3),
    (4, 'Sneha Verma', 1, 'IT', 95000.00, '2019-09-05', 4),
    (5, 'Rahul Singh', 1, 'Sales', 78000.00, '2021-03-12', 3),
    (6, 'Neha Joshi', 2, 'Human Resources', 55000.00, '2021-07-19', 1),
    (7, 'Vikas Gupta', 2, 'Human Resources', 52000.00, '2022-02-14', 2),
    (8, 'Pooja Mehta', 3, 'Finance', 60000.00, '2021-11-08', 3),
    (9, 'Suresh Yadav', 3, 'Finance', 58000.00, '2022-05-16', 4),
    (10, 'Anjali Deshmukh', 4, 'IT', 72000.00, '2020-08-24', 4),
    (11, 'Rohan Kulkarni', 4, 'IT', 68000.00, '2021-10-11', 1),
    (12, 'Kavita Rao', 4, 'IT', 65000.00, '2022-01-17', 2),
    (13, 'Arjun Malhotra', 5, 'Sales', 57000.00, '2022-06-20', 3),
    (14, 'Meena Shah', 5, 'Sales', 59000.00, '2021-12-06', 4),
    (15, 'Deepak Thakur', 5, 'Sales', 54000.00, '2023-01-09', 1),
    (16, 'Nitin Pawar', 6, 'Human Resources', 42000.00, '2023-04-18', 1),
    (17, 'Swati Mishra', 7, 'Human Resources', 40000.00, '2023-07-03', 2),
    (18, 'Manish Jain', 8, 'Finance', 45000.00, '2023-02-27', 3),
    (19, 'Komal Sinha', 9, 'Finance', 43000.00, '2023-08-14', 4),
    (20, 'Akash Bansal', 10, 'IT', 50000.00, '2023-05-22', 2);
   
   select * from employees;
   
   select e.employeename as employee, m.employeename as manager from employees e
   left join employees m ON e.managerid = m.employeeid;
   
    select e.employeename as employee, m.employeename as manager from employees e
    Right join employees m ON e.managerid = m.employeeid;
    
    -- Find all the employees who reports to sneha verma
    select e.employeeid, e.employeename,e.department,m.Employeename as Manager
    from employees e
    join employees m
    on e.managerid = m.employeeid
    where m.employeename = "Sneha Verma";
    
    -- SUBQUERIES
    -- Find all customers having balance more than the average balance
    -- in the savings account
    
    
    select avg(balance) from accounts
    where accounttype = "savings";
    
    select c.firstname,avg(a.balance) as avgBalance from customers c
    join accounts a
    on  c.customerid = a.customerid
    where a.accounttype = "savings"
    group by c.firstname,c.customerid
    having avgbalance > 57000;
    -- where a.accounttype = "savings";
    
    -- SCALAR subquery
    select accountid,customerid
    from accounts 
    where balance > (
          select avg(balance) from accounts 
          where accounttype = 'Savings'
	) && accounttype = 'Savings';
    
	select a.accountid,c.customerid,c.firstname
    from accounts a
    join customers c
    on a.customerid = c.customerid
    where a.balance > (
          select avg(balance) from accounts 
          where accounttype = 'Savings'
	) && accounttype = 'Savings';
    
    -- Find the account(s) having the highest balance. 
    select accountid,customerid,balance
    from accounts
    where balance = ( 
    select max(balance) from accounts);
    
    -- Find customers whose year of birth is earlier than the average year
    -- of all customers
    select * from customers;
    
    select firstname,lastname,dateofbirth,year(DateOfBirth) as yearofbirth
    from customers 
    where ( year(Dateofbirth)) < ( 
           select floor(avg(year(dateofbirth))) from customers
           );
           
	-- Mutli row subquery 
    -- Find all customers who have taken at least one loan 
    
    select customerid, Firstname, phone
    from customers
    where customerid in (select customerid from accounts where accounttype = 'Savings' );
    
    -- Find all customers who  have an account in BranchID = 1.
    select  customerid,firstname
    from customers where customerid in( select customerid from accounts where branchid = 1);
    
    -- Find all the accounts whose balance is greater than 
    -- any account in BranchID = 1
   select  accountid,balance
   from accounts where balance > Any( select accountid from accounts where  Branchid = 1 ); 
   
   select  accountid,balance
   from accounts where balance > All( select accountid from accounts where  Branchid = 1 ); 
   
   -- Find the branch with the highest average account balance
   
   -- Find accounts whose balance is greater than
   -- the average balance of their respective branch 
   select * from accounts;
   select a.accountid,a.balance,a.branchid from accounts a
   where a.balance > (
		select avg(a1.balance) from accounts a1
        where a1.branchid = a.branchid
        );
   -- Find employees whose salary is greater than 
   -- the average salary of their respective department.
   select * from employees;
   
   select e.employeename,e.department,e.salary from employees e
   where e.salary > (
   select avg(e1.salary) from employees e1
   where e1.Department = e.department
   );
   
   -- Find the customers who have more than one account
   
   select c.firstname,c.lastname
   from customers c where ( 
   select count(*) from accounts a
   where c.customerid = a.customerid 
   ) > 1;
  
  -- Find the average account balance for each account type
  -- using a derived table.
  
  select * from accounts;
  select AccountBalance.accounttype,AccountBalance.avgBalance
  From(
          select accounttype,avg(balance) as avgbalance from accounts
          group by (Accounttype) ) AccountBalance;
	-- Display only those account types whose average balance is
    -- greater than 30000
     select AccountBalance.accounttype,AccountBalance.avgBalance
     From(
          select accounttype,avg(balance) as avgbalance from accounts
          group by (Accounttype) ) AccountBalance
          where accountbalance.avgbalance > 30000;
          
    -- Find the top 3 customers based on their total account  balance''      
	
    select c.firstname,c.customerid, a.total_account_balance
    from (
           select  customerid, SUM(balance) as Total_account_balance
           from accounts a
           join customers c
           on a.customerid = c.customerid
		   Group by customerid)
           as customer_totals
    order by Total_account_balance desc
    limit 3;
    
    -- Subquery inside select clause 
    
	-- Display each customer along with the number of accounts they have
    select c.customerid,
     (
           select  count(*) as NOOFACCOUTNS
           from accounts a
           where c.customerid = a.customerid) as TotalAccounts
           from customers c
           order by TotalAccounts desc;
            
            
	-- Subqueries inside UPDATE clause 
    
    -- Increase the balance of accounts belonging to customers 
    -- who have taken a loan by 5% 
    
    select * from accounts;
    select * from loans;
    
    UPDATE accounts 
    SET balance = balance + balance*0.05
    where  customerid In (
    select customerid from loans);
    
    -- subquery inside Delete Clause
    
    -- Delete all transactions below amount of 1000 where transaction type is withdrawal
    select * from transactions;
    
    DELETE FROM Transactions
    WHERE accountID IN (
    SELECT accountID
    FROM Transactions
    WHERE Amount < 2000
      AND TransactionType = 'Withdrawal'
);


   DELETE FROM Transactions
   WHERE TransactionID IN (
    SELECT TransactionID
    FROM (
        SELECT TransactionID
        FROM Transactions
        WHERE Amount < 2000
          AND TransactionType = 'Withdrawal'
    ) AS temp
)AND TransactionType = 'Withdrawal';

 select * from accounts;
 
 -- Subquery in INSERT Clause 
 
 create table HighValueAccounts(
     
	  Accountid int ,
      Customerid int,
      Branchid int,
      Accounttype varchar(50),
      Balance Decimal(10,2),
      Foreign key (Customerid ) references customers(customerid),
      Foreign key (Branchid ) references Branches(Branchid)
      );
     
     -- Create a Highvalueaccounts 
     
     insert into  highvalueaccounts (accountid,customerid,branchid,accounttype,balance)
     select accountid,customerid,branchid,accounttype,balance from accounts
     where balance > (
	 select avg(balance) from accounts
     );
     
     select * from highvalueaccounts;
     
     -- Create a highbalancecustomers table and insert columns whose total account
     -- balance is greater than 50000.
     
	 create table highvaluecustomers(
          customerid int,
          TotalBalance decimal(10,2)
          );
     insert into  highvaluecustomers (customerid,Totalbalance)
     select customerid, totalbalance from
     (select customerid, sum(balance) as totalbalance
     from accounts
     group by customerid) as CustBalance   
     where totalbalance > 50000;
     
     select * from highvaluecustomers;
     
     -- SQL VIEWS 
     create view PremiumAccounts As
     select accountid, accounttype, balance, customerid
     from accounts
     where balance > 50000;
     
     select * from premiumaccounts;
     
     
     
     -- Windows Functions
     
     select * from accounts;
     
     select avg(balance) from accounts;
     
     select accountid, accounttype, balance,
     avg (balance) over() as TotalAvgBalance from accounts;
     
     select accountid, accounttype, balance,
     avg (balance) over(partition by accounttype) as TotalAvgBalance from accounts;
     
     select accountid, accounttype, balance,
     avg (balance) over() as TotalAvgBalance from accounts;
     
     select accountid, accounttype, balance,
     avg (balance) over(partition by accounttype order by balance desc) as TotalAvgBalance from accounts;
     
     select accountid, accounttype, balance,
     ROW_NUMBER() over() as RowNo,
     avg (balance) over() TotalAvgBalance
     from accounts;
     
     select accountid, accounttype,balance,
     RANK() over(order by balance DESC) as Ranks
     from accounts; 
     
	 select accountid, accounttype,balance,
     RANK() over(order by balance DESC) as Ranks,
     dense_rank() over(order by balance DESC) as DenseRank
     from accounts;
     
     
     