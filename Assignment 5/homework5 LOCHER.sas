libname homework "C:\Users\jloch\OneDrive\Documents\KSU\SAS\hoemwork5";
proc format;
value dailyfmt
0 = 'Never'
1 = 'Per Day'
2 = 'Per Week'
3 = 'Per Month'
7 = 'Refused'
8 = 'Not ascertained'
9 = 'Do not know';
run;
data homework.sample;
set homework.sample;
format SODATP FRJUICTP COFFEETP REDMETTP dailyfmt.;
run;

proc format;
value region
1 = 'Northwest'
2 = 'Midwest'
3 = 'South'
4 = 'West';
run;
data homework.sample;
set homework.sample;
format Region region.;
run;
proc format;
value genderfmt
1 = 'Male'
2 = 'Female';
run;
data homework.sample;
set homework.sample;
format sex genderfmt.;
run;
proc format;
value agefmt
18-50 = '50 and under'
51-high = 'Over 50';
run;
data homework.sample;
set homework.sample;
format AGE_P agefmt.;
run;
proc format;
value exceptfmt
000 = 'Never'
997 = 'Refused'
998 = 'Not ascertained'
999 = 'Do not know';
run;
data homework.sample;
set homework.sample;
format SODANO FRJUICNO COFFEENO REDMETNO exceptfmt.;
run;
proc format;
value heardfmt
1 = 'yes'
2 = 'no'
7 = 'refused'
8 = 'not ascertained'
9 = 'do not know';
run;
data homework.sample;
set homework.sample;
format GTHEARD heardfmt.;
run;
proc format;
value cancerfmt
1 = 'more likely'
2 = 'less likely'
3 = 'about as likely'
7 = 'refused'
8 = 'not ascertained'
9 = 'do not know';
run;
data homework.sample;
set homework.sample;
format GTCCOM cancerfmt.;
run;
proc format;
value reportfmt
1 = 'excellent'
2 = 'very good'
3 = 'good'
4 = 'fair'
5 = 'poor'
6 = 'refused'
7 = 'not ascertained'
9 = 'do not know';
run;
data homework.sample;
set homework.sample;
format QOL QOLPH QOLMH reportfmt.;
run;

ods pdf file = "C:\Users\jloch\OneDrive\Documents\KSU\SAS\hoemwork5\Homework_5_Report.pdf";
proc freq data = homework.sample;
tables SODATP FRJUICTP COFFEETP REDMETTP
Region
sex
AGE_P
SODANO FRJUICNO COFFEENO REDMETNO
GTHEARD
GTCCOM
QOL QOLPH QOLMH;
run;
ods pdf close;

/* QUESTION PART 2*/
DATA address;
INPUT #1 @1 line1 $50.
#2 @1 line2 $50.
#3 @1 line3 $50.;
DATALINES;
Mr. Jason Simmons
123 Sesame Street
Madison, WI
Dr. Justin Case
78 River Road
Flemington, NJ
Ms. Marilyn Crow
777 Jewell Avenue
Pittsburgh, PA
;
RUN;

data newadd;
set address;
name = catx(', ', 
scan(line1, 3, ' '),
scan(line1, 2, ' '));
run;

data newadd;
set newadd;
street = upcase(line2);
street = tranwrd(street, 'ROAD', 'Rd.');
street = tranwrd(street, 'STREET', 'St.');
street = tranwrd(street, 'AVENUE', 'Ave.');
run;

data newadd;
set newadd;
city = scan(line3, 1, ',');
run;
data newadd;
set newadd;
state = scan(line3, 2, ',');
run;

DATA string;
input string $10.;
DATALINES;
123nj76543
892NY10203
876pA83745
;
RUN;

data newstring;
set string;
x = input(substr(string, 1, 2), 2.);
y = input(substr(string, 3, 1), 1.);
state = upcase(substr(string, 4, 2));
n1 = input(substr(string, 6, 1), 1.);
n2 = input(substr(string, 7, 1), 1.);
n3 = input(substr(string, 8, 1), 1.);
n4 = input(substr(string, 9, 1), 1.);
n5 = input(substr(string, 10, 1), 1.);
run;

ods pdf file = "C:\Users\jloch\OneDrive\Documents\KSU\SAS\hoemwork5\Homework_5_Report.pdf" startpage=no;
title 'Part 1';
proc freq data = homework.sample;
tables SODATP FRJUICTP COFFEETP REDMETTP
Region
sex
AGE_P
GTHEARD
GTCCOM
QOL QOLPH QOLMH;
run;
proc freq data=homework.sample;
    tables SODANO;
    where SODANO in (0,997,998,999);
run;
proc freq data=homework.sample;
    tables FRJUICNO;
    where FRJUICNO in (0,997,998,999);
run;
proc freq data=homework.sample;
    tables COFFEENO;
    where COFFEENO in (0,997,998,999);
run;
proc freq data=homework.sample;
    tables REDMETNO;
    where REDMETNO in (0,997,998,999);
run;
ods pdf startpage=now;
title1 'Part 2';
title2'Address Dataset';
proc print data=newadd;
var name street city state;
run;
ods pdf startpage=now;
title 'String Dataset';
proc print data=newstring;
var x y state n1 n2 n3 n4 n5;
run;
 
ods pdf close;

