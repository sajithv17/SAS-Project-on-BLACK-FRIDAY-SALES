data s.train1;
set s.train;
drop user_ID Product_ID;
rename Product_Category_1=PC1 Product_Category_2=PC2 Product_Category_3=PC3 
	Stay_In_Current_City_Years = City_Years;
run;
%MACRO UNI_ANALYSIS_CAT(DATA,VAR);
 TITLE "THIS IS FREQUENCY OF &VAR FOR &DATA";
  PROC FREQ DATA=&DATA;
  TABLE &VAR;
 RUN;
%MEND;
%UNI_ANALYSIS_CAT(s.train1,Age)
%UNI_ANALYSIS_CAT(s.train1,City_Category)
%UNI_ANALYSIS_CAT(s.train1,PC1)
