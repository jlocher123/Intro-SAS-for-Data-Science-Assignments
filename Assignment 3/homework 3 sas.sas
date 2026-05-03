/* PART A */

libname homework "C:\Users\jloch\OneDrive\Documents\KSU\SAS\assignment3";
proc import datafile= "C:\Users\jloch\Downloads\Student0405_Males.csv"
out=homework.males
dbms=csv
replace;
getname=yes;
run;
proc import datafile= "C:\Users\jloch\Downloads\Student0405_Females.csv"
out=homework.females
dbms=csv
replace;
getname=yes;
run;
proc import datafile= "C:\Users\jloch\Downloads\Student0405_Additional.csv"
out=homework.additional
dbms=csv
replace;
getname=yes;
run;
data homework.students;
set homework.males homework.females;
run;
proc sort data=homework.students;
by ID;
run;
proc sort data=homework.additional;
by ID;
run;
/*this sorts each of the datasets by ID before merging them*/

data homework.studentsadd;
merge homework.students(in=a)
homework.additional(in=b);
by ID;
if a and b;
run;
/*this merged the two data sets by ID and it only kept the rows that were already in both datasets*/

proc means data=homework.studentsadd;
var GPA;
output out=mean_gpa mean=avgGPA;
run;
/* this calculates the average GPA amongst all the students*/

data homework.studentsadd;
if _n_=1 then set mean_gpa;
set homework.studentsadd;

AdjustedGPA=GPA - avgGPA;
run;
/* this incorporates the average GPA to calculate the adjusted GPA*/

data homework.studentsadd;
set homework.studentsadd;
length LetterGrade $1;
if GPA>= 3.5 then LetterGrade="A";
else if GPA>= 2.5 then LetterGrade="B";
else if GPA>= 1.5 then LetterGrade="C";
else if GPA>= 0.5 then LetterGrade="D";
else LetterGrade="F";
run;
/*this creates a new variable based off each students GPA */

proc means data=homework.studentsadd mean std maxdec=2;
var AdjustedGPA;
run;
/*this finds both the mean and standard deviation of the adjusted GPA*/

proc freq data=homework.studentsadd;
tables ReligImp;
run;
/*this creates a frequency table for the variable ReligImp*/

proc freq data=homework.studentsadd;
tables Sex*Seat;
run;
/*this creates a frequency table for both males and females sitting in each seat of rows*/

data homework.studentsadd;
set homework.studentsadd;
length Missed $15;
if MissClass= 0 then Missed="0 Classes";
else if 1<= MissClass <=3 then Missed="1-3 Classes";
else if MissClass>3 then Missed=">3 Classes";
run;
/* this creates a new variable for Missed classes, grouping the students by how many classes they have miss */

proc freq data=homework.studentsadd;
tables Missed;
run;
/* this creates a frequency table for the missed group to show percentages */

proc freq data=homework.studentsadd;
tables Seat*Missed;
run;
/* this creates a cross table examining the Seat by Missed classes variables*/

proc means data=homework.studentsadd mean maxdec=2;
class Seat;
var GPA;
run;
/* this calculates the mean GPA per seat location*/

/* PART B*/

data dept1namesnew;
set homework.dept1names;
rename EmpID = ID;
run;
/* this renames the EmpID to ID so both sets match */
data Dept1;
merge dept1namesnew
homework.dept1salaries;
by ID;
drop ID;
run;
/* this merges to two datasets by ID while also dropping ID */
data Employee;
set Dept1 homework.dept2 homework.dept3;
run;
/*this combines the three datasets into a new one that shows name and salary*/

data homework.basenew;
set homework.base;
rename Date = BaseDate;
run;
data homework.advancednew;
set homework.advanced;
rename Date = AdvDate;
run;
/* this renames the Date variable in both datasets so they are different*/
proc sort data=Employee;
by name;
run;
/* this sorts employee by name to math the other two*/
data Both;
merge homework.basenew (in=a)
homework.advancednew (in=b)
employee (in=c);
by Name;
if a and b;
run;
/* this merges all three data sets into one, only keeping employees that were in both Advanced and Base*/
data homework.eligible;
set Both;
YearssinceBase = intck('year', BaseDate, today());
YearssinceAdv = intck('year',AdvDate, today());
if YearssinceBase <= 15 and YearssinceAdv <= 15;
Bonus = .01*salary;
run;
/* This filters out the employees who passed the tests within the last 15 years*/
/* This also creates a new dataset with only those employees alongside a new variable for bonus*/
proc print data=homework.eligible;
var name BaseDate AdvDate YearssinceBase YearssinceAdv Bonus;
format BaseDate AdvDate mmddyy10.
Bonus dollar10.2;
run;
/* this prints out the new dataset only keeping the variables wanted*/
