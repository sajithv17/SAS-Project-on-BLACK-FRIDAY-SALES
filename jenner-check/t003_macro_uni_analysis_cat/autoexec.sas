/* cap input rows for the captured run */
options obs=100;
/* stand-in for the author's train.csv: 60 deterministic rows with the same columns */
libname S ".";
data S.train;
  length Product_ID $ 9 Gender $ 1 Age $ 5 City_Category $ 1 Stay_In_Current_City_Years $ 2;
  do i = 1 to 60;
    User_ID = 1000000 + mod(i*7, 23);
    Product_ID = cats('P00', put(100000 + mod(i*13, 31), 6.));
    Gender = substr('MFMMF', mod(i,5)+1, 1);
    Age = scan('0-17 18-25 26-35 36-45 46-50 51-55 55+', mod(i,7)+1, ' ');
    Occupation = mod(i*3, 9);
    City_Category = substr('ABC', mod(i,3)+1, 1);
    Stay_In_Current_City_Years = scan('0 1 2 3 4+', mod(i,5)+1, ' ');
    Marital_Status = mod(i,2);
    Product_Category_1 = 1 + mod(i*5, 6);
    Product_Category_2 = ifn(mod(i,4)=0, ., 2 + mod(i*3, 7));
    Product_Category_3 = ifn(mod(i,3)=0, ., 4 + mod(i, 9));
    Purchase = 5000 + mod(i*977, 9000) + 600*mod(i,3) + 300*(Gender='M');
    output;
  end;
  drop i;
run;
