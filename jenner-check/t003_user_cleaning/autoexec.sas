options obs=100; /* cap input rows for the captured run */

/* samples of the imported user tables the script reads */
libname yelp '.';

data yelp.USER_1;
  length user_id $ 6 name $ 10 friends $ 40 average_stars $ 4 useful $ 4 cool $ 4 funny $ 4
         review_count $ 4 fans $ 3 elite $ 10 yelping_since $ 10;
  input user_id $ name $ friends $ average_stars $ useful $ cool $ funny $ review_count $ fans $ elite $ yelping_since $
        compliment_hot compliment_more compliment_profile compliment_cute compliment_list compliment_note
        compliment_plain compliment_funny compliment_writer compliment_photos compliment_cool;
datalines;
u01 Ann a1,a2,a3 4.1 10 3 2 25 4 2015 2012-03-04 1 0 0 0 0 2 3 1 0 0 2
u02 Bob b1,b2 3.5 2 0 0 5 0 None 2016-07-21 0 0 0 0 0 0 0 0 0 0 0
u03 Cy c1 3.9 40 12 9 60 11 2017 2010-01-15 5 1 0 2 0 3 8 4 2 1 6
u04 Di d1,d2,d3,d4 4.4 7 1 1 14 2 None 2018-11-30 . . . . . . . . . . .
;
run;

data yelp.final_users;
  length user_id $ 6 average_stars $ 4 useful $ 4 cool $ 4 funny $ 4 review_count $ 4 fans $ 3
         elite $ 10 yelping_since $ 10;
  input user_id $ average_stars $ useful $ cool $ funny $ review_count $ fans $ elite $ yelping_since $
        TotComp friendcount;
datalines;
u01 4.1 10 3 25 4 2 2015 2012-03-04 7 3
u02 3.5 2 0 5 0 0 None 2016-07-21 0 2
u03 3.9 40 12 60 11 5 2017 2010-01-15 32 1
u05 2.8 1 0 2 1 0 None 2019-02-02 1 6
;
run;
