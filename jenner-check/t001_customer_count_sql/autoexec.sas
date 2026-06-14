options obs=100;

/* Mock CUSTOMERS table so Customer_Count.sql's query can run in isolation.
   The repo's query reads only the GENDER column, so a small sample with a
   GENDER column (plus a couple of realistic companions) is enough to
   exercise the COUNT(gender) logic exactly as written. */
data customers;
    length customer_id 8 gender $1 region $12;
    input customer_id gender $ region $;
    datalines;
1 M North
2 F South
3 F East
4 M West
5 F North
6 M South
7 F East
8 M West
9 F North
10 M South
11 F East
12 M West
;
run;
