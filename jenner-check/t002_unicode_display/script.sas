%***************** ODS REPORT **********;
ods escapechar='^';
proc format ;
  value $sup_ods 'F'="TRT A 5x10^{super 10}"
                 'M'="TRT B 1x10^{super 11}"  ;
run;
proc freq data=SASHELP.CLASS;
  format SEX $sup_ods.;
  table SEX;
run;
