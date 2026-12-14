data s.train1;
set s.train;
drop user_ID Product_ID;
rename Product_Category_1=PC1 Product_Category_2=PC2 Product_Category_3=PC3 
	Stay_In_Current_City_Years = City_Years;
run;
PROC ANOVA DATA = S.train1;
 CLASS Age;
 MODEL PURCHASE = Age;
 MEANS Age/SCHEFFE;
RUN;
Title 'T-Test- Categorical Column Has Only 2 Levels';
proc ttest data=s.train1 ;
      class Gender;
      var Purchase;
   run;
