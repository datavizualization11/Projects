DATA QUES_8_1;
INPUT AgeGroupM $ DecisionM COUNT;
DATALINES;
Average 0 78
Average 1 87
Older 0 30
Older 1 18
Younger 0 19
Younger 1 36
;
run;

PROC LOGISTIC DATA = QUES_8_1;
class AgeGroupM (ref='Younger' )/ PARAM=REFERENCE;
FREQ COUNT;
MODEL DecisionM (event = '1')= AgeGroupM ;
OUTPUT OUT=PREDICTED PRED=PROBABILTY;
RUN;

proc print data=PREDICTED;
run;

DATA QUES_9_1;
INPUT AgeGroupF $ DecisionF COUNT;
DATALINES;
Average 0 90
Average 1 66
Older 0 14
Older 1 28
Younger 0 41
Younger 1 32
;
run;

PROC LOGISTIC DATA = QUES_9_1;
class AgeGroupF (ref='Younger' )/ PARAM=REFERENCE;
FREQ COUNT;
MODEL DecisionF (event = '1')= AgeGroupF ;
OUTPUT OUT=PREDICTED_9 PRED=PROBABILTY;
RUN;

proc print data=PREDICTED_9;
run;
