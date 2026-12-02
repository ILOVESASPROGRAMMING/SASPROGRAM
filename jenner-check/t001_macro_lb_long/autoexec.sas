options obs=100; /* cap input rows for the captured run */
/* mock inputs standing in for the study's RAWDATA library and its formats */
libname rawdata ".";
proc format library=work;
  value nrind 0="正常" 1="异常";
  value nyc 0="否" 1="是";
run;
data rawdata.lb1;
  length siteid 8 subjectid $8 studyevent $10 visit 8 itemgrouprepeatkey 8
         rbcorresu hgborresu wbcorresu $10 rbcorres hgborres wbcorres $10;
  input siteid subjectid $ studyevent $ visit itemgrouprepeatkey
        rbcorres $ rbcorresu $ rbcnrind rbcclsig
        hgborres $ hgborresu $ hgbnrind hgbclsig
        wbcorres $ wbcorresu $ wbcnrind wbcclsig;
  datalines;
1 S001 V1 1 1 4.5 10^12/L 0 0 135 g/L 0 0 6.1 10^9/L 0 0
1 S001 V3 3 1 3.1 10^12/L 1 1 98 g/L 1 1 11.8 10^9/L 1 0
2 S002 V1 1 1 5.0 10^12/L 0 0 150 g/L 0 0 5.5 10^9/L 0 0
2 S002 V3 3 1 4.8 10^12/L 0 0 142 g/L 0 0 7.0 10^9/L 0 0
;
run;
