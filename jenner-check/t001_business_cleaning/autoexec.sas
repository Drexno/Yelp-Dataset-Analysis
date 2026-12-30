options obs=100; /* cap input rows for the captured run */

/* sample of yelp_business.csv written for the run */
filename SRC 'yelp_business.csv';
data _null_;
  file SRC;
  input;
  put _infile_;
datalines;
business_id,name,neighborhood,address,city,state,postal_code,latitude,longitude,stars,review_count,is_open,categories
b01,Joes Diner,Downtown,1 Main St,Phoenix,AZ,85001,33.45,-112.07,4.0,120,1,Restaurants;American (Traditional);Diners
b02,Sushi Go,,22 Oak Ave,Toronto,ON,M5V 2T6,43.65,-79.38,4.5,300,1,Restaurants;Japanese;Sushi Bars;Asian Fusion
b03,Lucky Nails,,5 Elm Rd,Las Vegas,NV,89101,36.17,-115.14,3.5,45,0,Beauty & Spas;Nail Salons
b04,Pizza Palace,Midtown,9 Pine St,Pittsburgh,PA,15201,40.44,-79.99,3.0,80,1,Restaurants;Pizza;Italian;Delis;Sandwiches;Cafes
b05,Cafe Matin,,3 Rue St,Montreal,QC,H2X 1Y4,45.50,-73.57,4.0,210,1,Restaurants;Cafes;French
b06,Taco Loco,,7 Desert Dr,Phoenix,AZ,85001,33.46,-112.08,2.5,60,0,Restaurants;Mexican;Tacos
b07,Berlin Doener,,Hauptstr 1,Berlin,BE,10115,52.52,13.40,4.0,35,1,Restaurants;Turkish
b08,Burger Barn,,12 Farm Ln,Charlotte,NC,28202,35.22,-80.84,3.5,150,1,Restaurants;Burgers;American (New)
b09,Noodle House,,4 Lake Rd,Cleveland,OH,44101,41.50,-81.69,4.5,95,1,Restaurants;Chinese;Noodles
b10,Oil Change Pro,,8 Auto Way,Phoenix,AZ,85002,33.47,-112.09,3.0,12,1,Automotive;Oil Change Stations
;
run;
