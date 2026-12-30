ods graphics / reset width=6.4in height=4.8in imagemap;

proc sgplot data=YELP.BUSINESS4;
	histogram stars / scale=count nbins=10;
	density stars;
	yaxis grid;
run;

ods graphics / reset;
