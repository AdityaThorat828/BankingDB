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
      
  
  