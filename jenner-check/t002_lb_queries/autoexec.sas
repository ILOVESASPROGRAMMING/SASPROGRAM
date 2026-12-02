options obs=100; /* cap input rows for the captured run */
/* mock LB_CLEAN (the cleaned long lab dataset the query section reads) and the QUERY library */
libname query ".";
data lb_clean;
  length siteid 8 subjectid $8 visit 8 lbcat lbtest $30 lborres lbornrlo lbornrhi 8 lbnrind lbclsig 8;
  input siteid subjectid $ visit lbcat $ lbtest $ lborres lbornrlo lbornrhi lbnrind lbclsig;
  datalines;
1 S001 1 肝功能 谷丙转氨酶 80 7 40 1 1
1 S001 3 肝功能 谷丙转氨酶 20 7 40 0 0
1 S001 6 肝功能 谷丙转氨酶 150 7 40 1 0
1 S002 1 肾功能 血肌酐 50 44 133 1 0
1 S002 3 肾功能 血肌酐 200 44 133 1 1
1 S002 6 肾功能 血肌酐 60 44 133 0 0
2 S003 1 血常规 血红蛋白 100 120 160 0 0
2 S003 3 血常规 血红蛋白 140 120 160 1 0
2 S003 6 血常规 血红蛋白 90 120 160 1 1
;
run;
