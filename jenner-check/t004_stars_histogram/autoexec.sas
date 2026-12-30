options obs=100; /* cap input rows for the captured run */

/* sample of the restaurant table (YELP.BUSINESS4) that the script reads */
libname yelp '.';
data yelp.business4;
  length business_id $ 8 name $ 20 city $ 12 state $ 2 postal_code $ 6 categories $ 60;
  input business_id $ state $ postal_code $ stars review_count is_open;
  name='Sample '||business_id; city='Sample City'; latitude=33.4; longitude=-112.0;
  categories='Restaurants;Food'; categorycount=countw(categories, ';');
datalines;
b00 AZ 85001 3.5 291 0
b01 AZ 85001 5.0 243 1
b02 AZ 85001 5.0 305 1
b03 AZ 85001 5.0 267 1
b04 AZ 85001 4.0 100 1
b05 AZ 85001 3.0 77 1
b06 AZ 85001 5.0 360 1
b07 AZ 85001 4.0 207 0
b08 AZ 85001 4.5 383 1
b09 AZ 85001 2.5 324 1
b10 AZ 85001 4.0 37 1
b11 AZ 85001 2.5 128 0
b12 AZ 85002 5.0 242 1
b13 AZ 85002 4.0 105 0
b14 AZ 85002 4.5 155 1
b15 AZ 85002 4.5 48 1
b16 AZ 85002 3.0 213 0
b17 AZ 85002 5.0 47 0
b18 AZ 85002 3.0 393 1
b19 AZ 85002 3.0 20 1
b20 NV 89101 5.0 60 1
b21 NV 89101 5.0 153 1
b22 NV 89101 2.0 355 1
b23 NV 89101 2.5 31 0
b24 NV 89101 4.5 208 1
b25 NV 89101 4.0 327 1
b26 ON M5V 4.5 143 1
b27 ON M5V 3.0 175 1
b28 ON M5V 3.5 393 0
b29 ON M5V 2.5 131 0
b30 ON M5V 2.0 35 0
b31 PA 15201 3.5 95 0
b32 PA 15201 2.5 234 0
b33 PA 15201 4.5 398 1
b34 NC 28202 4.5 201 1
b35 NC 28202 3.5 113 1
;
run;
