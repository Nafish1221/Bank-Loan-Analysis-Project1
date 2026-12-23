create database Loan_project;


#------------------------Question no-(1)-------------------------------#
#------------------------(A)---------------------------------------#
select
year(str_to_date(issue_d,'%d-%m-%Y')) as year,
count(id) as total_loans
from finance1
group by year
order by year;

#-----------------------------(B)------------------------#
select
year(str_to_date(issue_d,'%d-%m-%Y')) as year,
sum(loan_amnt) as total_loan_amount
from finance1
group by year
order by year;

#------------------------------(C)---------------------------#
select
year(str_to_date(issue_d,'%d-%m-%Y')) as year,
avg(loan_amnt) as avarage_loan_amount
from finance1
group by year
order by year;

#------------------------------(D)-------------#
select
year(str_to_date(issue_d,'%d-%m-%Y')) as year,
max(loan_amnt) as highest_loan_amount
from finance1
group by year
order by year;

#---------------------(E)-------------------#
select
year(str_to_date(issue_d,'%d-%m-%Y')) as year,
min(loan_amnt) as lowest_loan_amount
from finance1
group by year
order by year;

#--------------------- Question no(2)-----------------------------#

select
grade,
sub_grade,
sum(revol_bal) as Toatal_Revolving_Balance
from finance2
group by grade,sub_grade
order by grade,sub_grade;

#-------------------------- Question no(3)------------------------------#


select
verification_status,
sum(total_pymnt) as Total_Payment
from finance2
where verification_status in('Verified', 'Not Verified')
group by verification_status;


#---------- Question no(4)----------------------------#

select
addr_state,
last_credit_pull_d,
loan_status,
count(id) as Total_Loans,
sum(loan_amnt) as Total_Loan_Amount
from finance2
where last_credit_pull_d is not null
group by
addr_state,
last_credit_pull_d,
loan_status
order by
addr_state,
str_to_date(last_credit_pull_d,'%d-%m-%Y');


#--------------------------Question no(5)--------------------------------------#

select
home_ownership,
last_pymnt_d as Last_payment_date ,
count(id) as Total_loans,
sum(last_pymnt_amnt) as Total_last_Payment
from finance2
where last_pymnt_d is not null 
group by
home_ownership,
last_pymnt_d
order by
home_ownership,
str_to_date(last_pymnt_d, '%d-%m-%Y');

