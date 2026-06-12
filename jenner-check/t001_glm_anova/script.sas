/*One-way-Anova for Heating QC and Sale Price*/

ods graphics;
proc glm data=ameshousing3 plots=diagnostics;
     class Heating_QC;
     model SalePrice=Heating_QC;
     means Heating_QC / hovtest=levene;
     format Heating_QC $Heating_QC.;
     title "One-Way Anova with Heating Quatity as Predictor";
run;
quit;
title;
