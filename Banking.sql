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