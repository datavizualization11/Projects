proc freq data=finalcoke;
tables race;
run;

proc freq data=finalcoke;
tables month;
run;


DATA finalcoke_m3;
  SET finalcoke;
  IF (month = 3);
RUN;


DATA finalcoke_m6;
  SET finalcoke;
  IF (month = 6);
RUN;

proc glm data = finalcoke_m6;
 class tx_cond gender race job mar_stat;
 model med_sub = tx_cond  /ss3;
run;

proc glm data = finalcoke_m6;
 class tx_cond;
 model med_sub = tx_cond age DAYSUSED educate /ss3;
run;
