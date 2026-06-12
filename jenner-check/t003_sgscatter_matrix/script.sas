/*Scatter plot for all the continuous variables*/
%let continuous= Gr_Liv_Area Basement_Area Garage_Area Deck_Porch_Area
                  Lot_Area Age_Sold Bedroom_AbvGr Total_Bathroom;

options nolabel;
proc sgscatter data=ameshousing3;
    plot SalePrice*(&continuous) / reg;
    title "Association of continous variables and Sale Price";
run;
