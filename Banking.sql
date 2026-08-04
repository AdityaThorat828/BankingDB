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

Use BankingDB;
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
