/*Count the number of customers*/

proc sql;
    select count(gender)
    from customers;
quit;
