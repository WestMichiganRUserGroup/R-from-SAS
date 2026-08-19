/* Adapted from R_IML.sas (WestMichiganRUserGroup/R-from-SAS).
   The original PROC IML block exports Sashelp.iris to R, fits a linear
   model there with SUBMIT / R, and imports the residual diagnostics back
   into Work.SASIrisDiag via ImportDataSetFromR before plotting them. Jenner
   doesn't run the R side of that bridge, so this bundle substitutes a small
   inline dataset shaped like the diagnostics table the original script
   plots (SepalWidth, _resid) and keeps the closing PROC SGPLOT step exactly
   as the author wrote it. */
data Work.SASIrisDiag;
	input SepalWidth _resid;
	datalines;
3.5 -0.23
3.0  0.12
3.2 -0.05
3.1  0.34
3.6 -0.41
3.9  0.08
3.4 -0.12
3.4  0.22
2.9 -0.31
3.1  0.15
;
run;

proc sgplot
    data=Work.SASIrisDiag
    description="Iris model from R - diagnostics";
    scatter
        x = SepalWidth
        y = _resid;
run;
