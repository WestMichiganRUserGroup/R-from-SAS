/* Adapted from odsimage.sas (WestMichiganRUserGroup/R-from-SAS).
   The original script shells out to an R batch file first ("x myR";) to
   regenerate w:\iris.png, then embeds that image into an RTF and a PDF
   report via ODS TEXT= preimage markup. The shell-out is dropped -- Jenner
   has no R installed to launch -- and the hardcoded Windows path is swapped
   for a relative one, but the ODS RTF/PDF destinations, escapechar, and
   preimage markup are exactly as the author wrote them. */

/* -------------------------- */
/* Set options for RTF output */
ods rtf file = "test.rtf" nogtitle nogfoot
	/* Titles and footnotes */
	title = 'R graphic image';
ods escapechar='~';
/* Import the image and output into the RTF */
ods text='~S={width=100% preimage="./iris.png"}';
ods rtf close;

/* -------------------------- */
/* Set options for PDF output */
ods pdf file = "test.pdf" nogtitle nogfoot
	/* Titles and footnotes */
	title = 'R graphic image';
ods escapechar='~';
/* Import the image and output into the RTF */
ods text='~S={width=100% preimage="./iris.png"}';
ods pdf close;
