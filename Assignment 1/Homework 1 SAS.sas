libname cereal "C:\Users\jloch\OneDrive\Documents\KSU\SAS\cereal"; /* This creates a new library named "Cereal"*/
proc import datafile="C:\Users\jloch\Downloads\cereal.xls"
out=cereal.CEREAL
dbms=xls
replace;
run; /*this imports the cereal.xls file I downloaded into the newly created "Cereal" library*/
proc contents data=cereal.cereal;
run; /* this allows me to view many different content variables from that excel file in SAS*/
data cereal1;
set cereal.cereal;
2sugar=Sugar/1000;
run; /* this would not work due to their being a number starting the new variable name*/
data cereal1;
set cereal.cereal;
sugar2=Sugar/1000;
run; /* changing the variable name to "sugar2" instead of "2sugar" succesfully worked*/
data exportcereal;
set cereal1;
keep name cal fat sugar sugar2;
run; /*I created a new temporary data set named "exportcereal" into the work library which only included 5 variable */
proc export
data=exportcereal
outfile="C:\Users\jloch\OneDrive\Documents\KSU\SAS\exportcereal.rft"
dbms=dlm
replace;
delimiter='~';
run; /* I then used the proc export command to export that newly created data set as an .rft file with a delimiter of "~"*/


