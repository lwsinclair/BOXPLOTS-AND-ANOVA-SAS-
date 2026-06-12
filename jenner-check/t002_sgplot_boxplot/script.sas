/*Boxplot for Sale Price and Central_Air*/
proc sgplot data=ameshousing3;
    vbox SalePrice / category=Central_Air
                    connect=mean;
    title "Sale Price Difference accross Central Air";
run;
