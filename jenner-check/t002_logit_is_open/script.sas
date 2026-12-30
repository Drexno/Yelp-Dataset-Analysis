PROC SQL; 
CREATE TABLE YELP.ZIPDENSITY 
AS 
SELECT BUSINESS4.postal_code, COUNT(BUSINESS4.business_id)
AS bus_count 
FROM YELP.BUSINESS4 BUSINESS4 
GROUP BY BUSINESS4.postal_code 
ORDER BY bus_count DESC; 
QUIT;

PROC SQL; 
CREATE TABLE YELP.LOGIT 
AS 
SELECT BUSINESS4.business_id, BUSINESS4.name, BUSINESS4.city, BUSINESS4.state, BUSINESS4.postal_code, BUSINESS4.latitude, BUSINESS4.longitude, BUSINESS4.stars, BUSINESS4.review_count, BUSINESS4.is_open, BUSINESS4.categories, BUSINESS4.categorycount, ZIPDENSITY.bus_count 
FROM YELP.BUSINESS4 BUSINESS4 
LEFT JOIN YELP.ZIPDENSITY ZIPDENSITY 
ON 
   ( BUSINESS4.postal_code = ZIPDENSITY.postal_code ) ; 
QUIT;

ods noproctitle;
ods graphics / imagemap=on;

proc logistic data=YELP.LOGIT;
	model is_open(event='1')=stars review_count bus_count / link=logit 
		technique=fisher;
run;
