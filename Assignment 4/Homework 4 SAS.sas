/* QUESTION 4 */
data test;
do i = to 14;
capital + 5000;
capital + capital*0.10;
output;
end;
run;

/* QUESTION 6 */
data test;
year = 2011;
do i = 1 to 168;
if mod(i,12) = 1 then capital = 5000;
capital + capital*(0.10/12);
if mod(i,12) = 0 then year + 1;
output;
end;
run;

/* QUESTION 8 */
data homework4;
balance = 0;
year = 0;
month = 0;

do while (balance<125000);
month + 1;
balance + 224; /* This is the monthyl deposite */
balance + balance*(0.047/12); /* This is the monthly interest */
if mod(month,12) = 0 then do;
year + 1;
if year = 3 then year3balance = balance;
end;
end;
run;
