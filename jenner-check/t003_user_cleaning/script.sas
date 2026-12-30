DATA Yelp.USER_1_M; SET YELP.USER_1;
	TotComp = compliment_hot + compliment_more + compliment_profile + compliment_cute + compliment_list + compliment_note + compliment_plain + compliment_funny + compliment_writer + compliment_photos + compliment_cool ;
	DROP compliment_hot compliment_more compliment_profile compliment_cute compliment_list compliment_note compliment_plain compliment_funny compliment_writer compliment_photos compliment_cool;

RUN;

PROC CONTENTS DATA=YELP.USER_1_M; RUN;

data yelp.users; set yelp.final_users;
	format using_since yymmdd10.;
	avg_stars = input(average_stars, 8.);
	useful_n = input(useful, 8.);
	cool_n = input(cool, 8.);
	funny_n = input(funny, 8.);
	review_n = input(review_count, 8.);
	fans_n = input(fans, 8.);
	funny_n = input(funny, 8.);
	if elite = "None" 
		then elite_ever = 0;
	else elite_ever = 1;
	using_since = input(yelping_since, YYMMDD10.);

	drop average_stars useful cool funny review_count fans funny elite yelping_since;
run;

PROC CONTENTS DATA=YELP.users; RUN;

PROC PRINT DATA=YELP.users; RUN;
