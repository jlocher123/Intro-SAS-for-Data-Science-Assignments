/*   STAT 7020: Assignment #2   */

/*   1. Import the 'vadata' Excel file and create a permanent library for this dataset   */
/*      and all files you produce. Create a report that includes tables that summarize   */
/*      the procedure type, patient condition, 30-day mortality and BMI for patients     */
/*      in the most recent 3-year period as compared to previous periods combined.       */
/*      Only include patients whose BMI is greater than 25.0. Make sure to include       */
/*      intuitive,permanent labels, as well as a descriptive title for each table.       */
/*      Make sure to include the a footer entitled: 'VA Heart Surgery Data'. In the      */
/*      report, only include the variables: patient id, procedure type, 30-day           */
/*      mortality, patient condition and BMI. Make sure BMI only has one decimal place   */
/*      in the report and include the mean, median, standard deviation, minimum value    */
/*      and maximum value. For categorical variables, only include frequencies. Recode   */
/*      categorical data values into intuitive categories so displayed data values in    */ 
/*      your report are easy to understand for stakeholders. 

		1. Create a pdf of this report in SAS and name it 'VA Descriptive Data and Trends_<your last name>'. 
		2. Include answers to your questions a through j, as footnotes to the SAS generated output in the pdf report you generate in SAS.
		3. Submit your SAS file code including your log file syntax to D2L. 
		4. Also submit your pdf report to D2L.                                                                   

/*      NOTE: When recoding don't forget to take into account missing data. You are      */
/*      allowed to create different tables for continuous and categorical variables.     */ 

/*      QUESTIONS TO ANSWER:                                                             

        a.) How many patients are in the group from the most recent 3 year time period?

        2991
        b.) How many patients are in the group from all of the other time periods combined?
15361

        c.) What is the average and median BMI for the group from most recent 3 year time period?

average = 29.4 median = 29.5
        d.) What is the average and median BMI for the group from the other time periods combined?

average = 29.1 median = 28.6
        e.) What percentage of patients had valve surgery for the group from most recent 3 year time period?

19.03%
        f.) What percentage of patients had valve surgery for the group from the other time periods combined?
 
19.66%
        g.) What percentage of patients were considered in good health prior to surgery for the
            group from most recent 3 year time period?

.03%
	    h.) What percentage of patients were considered in good health prior to surgery for the group
            from the other time periods combined?

.03%
        i.) Which time period group had a higher percentage of deaths?

the recent group has a higher percentage of 97.06
        j.) You have to give an overall report to the VA director. What would you tell the director about the 
            overall trend of the data from the past 3 years compared to the data from all other previous time
            time periods? Are they similar trends? If so, for what variables? Is there any concerning information
            in terms of frequencies or trends that may be concerning? Why or why not?
There are a few trends. First off, there are fewer patients in sever condition in recent period in comparison to previous years. The procedure types remain consitent across the periods.
There is no major concering information in the trends besides the slight increase in deaths between the two period.
*/
libname asm2 "C:\Users\jloch\OneDrive\Documents\KSU\SAS\Assignment2";
proc import datafile="C:\Users\jloch\Downloads\vadata.xlsx"
out=asm2.vadata
dbms=xlsx
replace;
getnames=yes;
run;

data asm2.vadata_bmi;
set asm2.vadata;
where bmi>25;
run;
/*This filters the data to get only patients that have a BMI>25 */

data asm2.recent asm2.previous;
set asm2.vadata_bmi;
if tperiod=39 then output asm2.recent;
else if tperiod<39 then output asm2.previous;
run;
/* this creates two new data sets for recent and previous time period*/

proc means data=asm2.recent mean median std min max maxdec=1;
var bmi;
title "BMI Summary for Most Recent Period";
run;
/* this creates a summary table for BMI in Recent Period*/
proc means data=asm2.previous mean median std min max maxdec=1;
var bmi;
title "BMI Summary for Previous Periods";
run;
/*this creates a summary table for BMI in previous periods*/

proc freq data=asm2.recent;
tables proced asa death30;
title "Categorical Summarries for most Recent Period";
format proced procedfmt.
asa asafmt.
death30 death30fmt.;
run;
/*This creates summary tables for the categorical variables in the most recent period */
proc freq data=asm2.previous;
tables proced asa death30;
title "Categorical Summarries for Previous Periods";
format proced procedfmt.
asa asafmt.
death30 death30fmt.;
run;
/*This creates summary tables for the categorical variables in the previous periods */
footnote "VA Heart Surgery Data";
/*this creates a footnote for all my tables */
data asm2.recent;
set asm2.recent;
if proced = 2 then delete;
run;
data asm2.previous;
set asm2.previous;
if proced = 2 then delete;
run;
/* this deletes any procedures labled as 2 */
proc format;
value procedfmt
0= "valve surgery"
1= "CABG surgery";
value asafmt
1= "good health"
2= "mild disease"
3= "moderate disease"
4= "severe disease"
5= "near death";
value death30fmt
0= "death"
1= "survived";
run;
/* this recodes the categorical data variables */
footnote1 "QuestionA: 2991";
footnote2 "QuestionB: 15361";
footnote3 "QuestionC: average = 29.4 median = 29.5";
footnote4 "QuestionD: average = 29.1 median = 28.6";
footnote5 "QuestionE: 19.03%";
footnote6 "QuestionF: 19.66%";
footnote7 "QuestionG: .03%";
footnote7 "QuestionH: .03%";
footnote8 "QuestionI: the recent group has a higher percentage of 97.06";
footnote9 "QuestionJ: There are a few trends. First off, there are fewer patients in sever condition in recent period in comparison to previous years. The procedure types remain consitent across the periods.
There is no major concering information in the trends besides the slight increase in deaths between the two period.";
/* Answer to the questions */

ods pdf file="C:\Users\jloch\OneDrive\Documents\KSU\SAS\VA Descriptive Data and Trends_locher.pdf" startpage=no;
title "VA Descriptive Data and Trends";

footnote1 "QuestionA: 2991";
footnote2 "QuestionB: 15361";
footnote3 "QuestionC: average = 29.4 median = 29.5";
footnote4 "QuestionD: average = 29.1 median = 28.6";
footnote5 "QuestionE: 19.03%";
footnote6 "QuestionF: 19.66%";
footnote7 "QuestionG: .03%";
footnote7 "QuestionH: .03%";
footnote8 "QuestionI: the recent group has a higher percentage of 97.06";
footnote9 "QuestionJ: There are a few trends. First off, there are fewer patients in sever condition in recent period in comparison to previous years. The procedure types remain consitent across the periods.
There is no major concering information in the trends besides the slight increase in deaths between the two period.";



proc means data=asm2.recent mean median std min max maxdec=1;
var bmi;
title3 "BMI Summary for Most Recent Period";
run;

proc freq data=asm2.recent;
tables proced asa death30;
title3 "Categorical Summarries for most Recent Period";
format proced procedfmt.
asa asafmt.
death30 death30fmt.;
run;
ods pdf startpage=now;


proc means data=asm2.previous mean median std min max maxdec=1;
var bmi;
title3 "BMI Summary for Previous Periods";
run;

proc freq data=asm2.previous;
tables proced asa death30;
title3 "Categorical Summarries for Previous Periods";
format proced procedfmt.
asa asafmt.
death30 death30fmt.;
run;

ods pdf close;
