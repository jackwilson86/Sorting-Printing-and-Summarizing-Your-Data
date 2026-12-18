/* cap input rows for the captured run */
options obs=100;

/* mock CRAYONS data (the original lives in the author's local SAS library) */
libname practice ".";
data practice.crayons;
  length Color $26 Hex $8 RGB $15;
  label Number="Crayon number" Color="Crayon name" Hex="HEX  triplet" RGB="RGB  codes"
        Pack="Pack added" Issued="Year issued" Retired="Year retired";
  input Number Color & $26. Hex $ RGB & $15. Pack Issued Retired;
  datalines;
1  Red  #ED0A3F  237,10,63  8  1903  .
2  Orange  #FF8833  255,136,51  8  1903  .
3  Yellow  #FBE870  251,232,112  8  1903  .
4  Green  #01A638  1,166,56  8  1903  .
5  Blue  #0066FF  0,102,255  8  1903  .
6  Violet  #8359A3  131,89,163  8  1903  .
7  Brown  #AF593E  175,89,62  8  1903  .
8  Black  #000000  0,0,0  8  1903  .
9  Carnation Pink  #FFA6C9  255,166,201  16  1958  .
10  Sky Blue  #76D7EA  118,215,234  16  1958  .
11  Mulberry  #C54B8C  197,75,140  16  1958  1990
12  Chestnut  #B94E48  185,78,72  16  1958  1990
13  Forest Green  #6DAE81  109,174,129  16  1958  .
14  Burnt Sienna  #E97451  233,116,81  16  1958  .
;
run;
