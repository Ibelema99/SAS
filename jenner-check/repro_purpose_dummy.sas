/* Purpose-of-credit dummies: the A410 line reuses Purposre_Credit_Taken_dummy_1 */
data purpose;
  input Purposre_Credit_Taken $ n;
  do i = 1 to n; output; end;
  drop n i;
  datalines;
A40 10
A41 10
A410 5
A42 10
A43 10
A45 5
A46 5
A49 10
;
run;

data original;
  set purpose;
  if Purposre_Credit_Taken eq 'A40' then Purposre_Credit_Taken_dummy_1 = 1;
    else Purposre_Credit_Taken_dummy_1 = 0;
  if Purposre_Credit_Taken eq 'A41' then Purposre_Credit_Taken_dummy_2 = 1;
    else Purposre_Credit_Taken_dummy_2 = 0;
  if Purposre_Credit_Taken eq 'A410' then Purposre_Credit_Taken_dummy_1 = 1;
    else Purposre_Credit_Taken_dummy_1 = 0;
run;

data fixed;
  set purpose;
  if Purposre_Credit_Taken eq 'A40' then Purposre_Credit_Taken_dummy_1 = 1;
    else Purposre_Credit_Taken_dummy_1 = 0;
  if Purposre_Credit_Taken eq 'A41' then Purposre_Credit_Taken_dummy_2 = 1;
    else Purposre_Credit_Taken_dummy_2 = 0;
  if Purposre_Credit_Taken eq 'A410' then Purposre_Credit_Taken_dummy_7 = 1;
    else Purposre_Credit_Taken_dummy_7 = 0;
run;

title 'Original: A40 rows with dummy_1 = 1 (expected 10)';
proc freq data=original;
  tables Purposre_Credit_Taken*Purposre_Credit_Taken_dummy_1 / norow nocol nopercent;
run;
title 'Fixed';
proc freq data=fixed;
  tables Purposre_Credit_Taken*Purposre_Credit_Taken_dummy_1 / norow nocol nopercent;
run;
