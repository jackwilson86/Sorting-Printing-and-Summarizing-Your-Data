/* cap input rows for the captured run */
options obs=100;

/* mock Donations.dat: fixed-column records, donor name and address appear on the first record of each donor only */
data _null_;
  file "./Donations.dat";
  put '1001 Maria         Lopez         12 Harbor Way            Portland                           04101  0005003';
  put '1001                                                                                                0007506';
  put '1001                                                                                                0010012';
  put '1002 James         Chen          9 Pine Street            Brunswick                          04011  0002501';
  put '1002                                                                                                0002502';
  put '1003 Ana           Silva         77 Bay Road              Freeport                           04032  0020011';
run;
