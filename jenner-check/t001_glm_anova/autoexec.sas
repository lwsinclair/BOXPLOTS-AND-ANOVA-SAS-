options obs=100;

/* Mock Ames Housing dataset satisfying the column shape of stat1.ameshousing3 */
data ameshousing3;
    length Heating_QC $2 Central_Air $1;
    input SalePrice Gr_Liv_Area Basement_Area Garage_Area Deck_Porch_Area
          Lot_Area Age_Sold Bedroom_AbvGr Total_Bathroom Heating_QC $ Central_Air $;
    datalines;
215000 1680 856 548 0 31770 5 3 2 Ex Y
181500 1262 1262 460 298 9600 31 2 2 Ex N
223500 1786 920 608 0 11250 7 3 2 Gd Y
140000 1717 756 642 0 9550 8 2 1 Ex Y
250000 2198 1145 836 192 14260 5 4 2 Gd Y
143000 1362 796 480 40 14115 16 2 1 TA N
307000 1694 1686 636 255 10084 7 3 3 Ex Y
200000 2090 1107 484 235 10382 8 3 2 Gd Y
129900 1774 952 468 90 6120 19 2 2 TA Y
118000 1077 991 205 0 11241 32 3 1 TA N
129500 1040 0 384 0 8246 7 2 1 TA Y
345000 2324 1142 676 0 14230 9 4 3 Ex Y
144000 912 912 352 0 9156 34 2 2 TA Y
279500 1494 1494 576 228 9009 15 3 3 Gd Y
157000 1253 1253 484 0 7420 8 2 2 TA Y
132000 854 0 240 0 11093 38 2 1 Fa N
149000 1004 529 352 0 10650 22 2 1 Gd Y
90000 1296 725 312 0 7989 47 3 1 TA N
159950 1114 616 564 0 10650 22 2 1 Gd Y
139000 1339 1339 440 0 1526 10 2 2 TA Y
;
run;

proc format;
    value $Heating_QC
        'Ex' = 'Excellent'
        'Gd' = 'Good'
        'TA' = 'Average'
        'Fa' = 'Fair'
        'Po' = 'Poor';
run;
