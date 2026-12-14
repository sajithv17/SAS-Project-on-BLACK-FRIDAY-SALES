PROC CONTENTS DATA = S.TRAIN VARNUM SHORT;
TITLE "VARIABLE NAME";
RUN;
data s.train1;
set s.train;
drop user_ID Product_ID;
rename Product_Category_1=PC1 Product_Category_2=PC2 Product_Category_3=PC3 
	Stay_In_Current_City_Years = City_Years;
run;
Title 'Calculated Descriptive Statistics';
PROC MEANS DATA= s.train1 N NMISS MIN MEAN MEDIAN STD MAX MAXDEC=2;
var 
Purchase
;
RUN;
Title 'Summarize Categorical Variable';
PROC FREQ DATA =s.train1;
 TABLE 
Age 
City_Category 
Gender 
Marital_Status 
Occupation 
PC1 
PC2 
PC3 
City_Years 
;
RUN;
