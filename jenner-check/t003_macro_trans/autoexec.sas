options obs=100; /* cap input rows for the captured run */
/* mock LB_CLEAN with the limit and result columns still stored as text */
data lb_clean;
  length siteid 8 subjectid $8 lbtest $20 lborres lbornrlo lbornrhi $10;
  input siteid subjectid $ lbtest $ lborres $ lbornrlo $ lbornrhi $;
  datalines;
1 S001 谷丙转氨酶 80 7 40
1 S002 血肌酐 50 44 133
2 S003 血红蛋白 100 120 160
;
run;
