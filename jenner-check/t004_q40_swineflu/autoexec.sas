/* cap input rows for the captured run */
options obs=100;

/* mock SFF data: swine flu cases by country and month */
libname ch4 ".";
data ch4.sff;
  length Continent $13 Country $30;
  informat FirstCase FirstDeath mmddyy10.;
  format FirstCase FirstDeath mmddyy10.;
  input Continent & $13. Country & $30. Apr Aug FirstCase FirstDeath;
  datalines;
North America  Mexico  1000  5000  04/10/2009  04/13/2009
North America  Canada  .  2500  04/26/2009  05/02/2009
Europe  Spain  .  900  04/28/2009  .
Europe  Germany  .  .  .  08/15/2009
Asia  Japan  .  1200  05/09/2009  .
Asia  Thailand  .  .  .  07/01/2009
South America  Chile  .  300  05/17/2009  06/20/2009
Africa  Egypt  .  .  06/02/2009  .
;
run;
