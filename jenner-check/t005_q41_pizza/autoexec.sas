/* cap input rows for the captured run */
options obs=100;

/* mock PIZZARATINGS data: respondent, topping, rating */
libname ch4 ".";
data ch4.pizzaratings;
  length Topping $12;
  label Rating="Rating of topping preference";
  input ID Topping $ Rating;
  datalines;
1 Artichoke 3
2 Artichoke 4
3 Artichoke .
4 Pesto 5
5 Pesto 4
6 Pesto 2
7 Pear 1
8 Pear 3
9 Pear 2
10 Pear 4
;
run;
