LIBNAME yelp '.';

FILENAME REFFILE 'yelp_business.csv';

PROC IMPORT DATAFILE=REFFILE
	DBMS=CSV
	OUT=YELP.business;
	GETNAMES=YES;
RUN;

PROC CONTENTS DATA=YELP.business; 
RUN;

DATA YELP.business; SET YELP.business;
	drop address neighborhood;
RUN;

PROC CONTENTS DATA=YELP.business; 
RUN;

PROC FREQ DATA = YELP.business ORDER= freq;
	table state;
RUN;

DATA YELP.business2one; SET YELP.business;
		categorycount = countw(categories, ";");
RUN;

PROC FREQ DATA = YELP.business2one;
 table categorycount;
RUN;

DATA YELP.business2two; SET YELP.business;
	category1 = scan(categories, 1, ';');
	category2 = scan(categories, 2, ';');
	category3 = scan(categories, 3, ';');
	category4 = scan(categories, 4, ';');
	category5 = scan(categories, 5, ';');
RUN;

data YELP.business3; set YELP.business;
	if index(categories, 'Restaurants');
	categorycount = countw(categories, ";");
RUN;

PROC FREQ DATA = YELP.business3 ORDER= freq;
	table state;
RUN;

PROC FREQ DATA = YELP.business3;
	table categorycount;
RUN;

DATA YELP.business4; set YELP.business3;
IF state IN ("ON", "AZ", "NV", "QC", "OH", "NC" ,"PA");
RUN;

PROC FREQ DATA = YELP.business4;
TABLES stars * is_open;
RUN;
