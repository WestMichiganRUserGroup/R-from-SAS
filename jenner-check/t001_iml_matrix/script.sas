/* Adapted from SASR.sas (WestMichiganRUserGroup/R-from-SAS).
   The original file pairs a PROC IML matrix-multiplication example with an
   equivalent SUBMIT / R block that hands the same computation to R for
   comparison during the presentation. This bundle keeps the SAS/IML half
   exactly as written -- the R half isn't runnable here since Jenner is a
   SAS engine, not an R bridge. */
proc iml; /* Comparison of matrix operations in IML and R */
print "----------  SAS/IML Results  -----------------";
x = 1:3;                                 /* vector of sequence 1,2,3 */
m = {1 2 3, 4 5 6, 7 8 9};               /* 3 x 3 matrix */
q = m * t(x);                            /* matrix multiplication */
print q;
quit;
