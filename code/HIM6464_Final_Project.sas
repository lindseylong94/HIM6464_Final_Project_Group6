/************************************************************************/
/* HIM 6464C FINAL PROJECT                                              */
/* Chi Vo, Hannah Retamero, Lindsey Long                                */
/* Research Question:                                                   */
/* Does having an annual wellness visit increase the likelihood that    */
/* a patods text="
Data Management Interpretation:ient is up-to-date on breast cancer screening after accounting  */
/* for age, insurance type, and whether the patient lives in a rural    */
/* or urban area?                                                       */
/************************************************************************/

libname proj "/home/u64627394/HIM6464_Final_Project";
run;

ods html5
file="HIM6464_Final_Project.html"
path="/home/u64627394/HIM6464_Final_Project/"
style=htmlblue;

/*---------Data Management----------*/

title "Data Management and Variable Review";
data bc_analysis;
    set proj.bc;
run;

proc format;
    value $ynfmt
        'Yes'='Yes'
        'No'='No';

    value $rufmt
        'Urban'='Urban'
        'Rural'='Rural';
run;

data bc_analysis;
    set bc_analysis;

    label
        Age="Patient Age"
        Annual_Wellness_Visit="Annual Wellness Visit"
        Insurance="Insurance Type"
        Rural_Urban="Residence Location"
        Up_To_Date_Screening="Up-to-Date Breast Cancer Screening";
run;

ods text="Data Management Interpretation:";
ods text="The dataset was reviewed using PROC CONTENTS to verify variable names, formats, and data types. An analysis dataset was created and labels were applied to improve the readability of the output. ";
ods text="No additional recoding was necessary because the variables included in the analysis were already categorized appropriately for statistical testing. The final analysis focused on annual wellness visits, breast cancer screening status, age, insurance type, and rural versus urban residence.";

proc contents data=bc_analysis;
run;


/*--------Describing Population----------*/

title "Table 1. Characteristics of the Study Population";
proc means data=proj.bc mean std min max;
	var Age;
run;

proc freq data=proj.bc;
	tables
		Annual_Wellness_Visit
		Insurance
		Rural_Urban
		Up_To_Date_Screening;
run;


ods text=" ";
ods text="Table 1 Interpretation";
ods text=" ";
ods text="Table 1 summarizes the characteristics of the study population. A total of 500 patients were included in the analysis with an average age of 57.8 years.";
ods text="Most patients had completed an annual wellness visit and lived in urban areas. Commercial insurance was the most common insurance type.";
ods text="Overall, more than three-quarters of the patients were up-to-date on breast cancer screening. These descriptive statistics provide important context for understanding the population being evaluated.";

title "Table 2. Up-to-Date Breast Cancer Screening by Annual Wellness Visit";

proc freq data=proj.bc;
	tables Annual_Wellness_Visit*Up_To_Date_Screening / chisq;
run;

ods text="Interpretation of Table 2:";
ods text="Table 2 examines the relationship between annual wellness visits and breast cancer screening status. Among patients who completed an annual wellness visit,";
ods text="78.8% were up-to-date on breast cancer screening compared with 71.2% of patients who did not complete an annual wellness visit.";
ods text="Although patients who attended an annual wellness visit appeared more likely to stay current with screening recommendations, the chi-square test did not reach statistical significance at the 0.05 level (p = 0.063).";
ods text="Even so, the results suggest a potentially meaningful relationship that warrants further investigation using regression analysis.";

*//Figures//**;
title "Figure 1. Percentage of patients Up-To-Date on Breast Cancer Screening by Annual Wellness Visit";
proc sgplot data=proj.bc;
	vbar Annual_Wellness_Visit /
		group=Up_To_Date_Screening
		groupdisplay=cluster
		stat=percent;
run;

ods text="Interpretation of Figure 1:";
ods text=" ";
ods text="Figure 1 visually demonstrates differences in breast cancer screening status based on annual wellness visit completion.";
ods text="Patients who completed an annual wellness visit had a greater percentage of up-to-date breast cancer screenings than those who did not."; 
ods text="The graph supports the pattern observed in Table 2 and suggests that annual wellness visits may provide opportunities for healthcare providers to promote preventive screening services.";

title "Figure 2. Percentage of Patients Up-To-Date on Breast Cancer Screening by Rural Versus Urban Residence";
Proc sgplot data=proj.bc;
	vbar Rural_Urban /
		group=Up_To_Date_Screening
		groupdisplay=cluster
		stat=percent;
run;
	
ods text="Interpretation of Figure 2:";
ods text="Figure 2 compares breast cancer screening status among patients living in rural and urban areas. Urban patients appeared more likely to be up-to-date on screening than rural patients.";
ods text="This observation suggests that geographic location may influence access to preventive healthcare services and highlights the importance of addressing screening barriers in rural communities.";


/*-----------Logistic Regression------------*/

title "Crude Logistic Regression";

proc logistic data=proj.bc descending;
	class Annual_Wellness_Visit (ref='No') / param=ref;
	model Up_To_Date_Screening=
		Annual_Wellness_Visit;
run;

ods text="Interpretation of the Crude Logistic Regression Model:";
ods text="A crude logistic regression model was conducted to evaluate the association between annual wellness visits and being up-to-date on breast cancer screening.";
ods text="Patients who completed an annual wellness visit had approximately 1.5 times greater odds of being up-to-date on screening compared with those who did not complete an annual wellness visit (OR = 1.51, 95% CI: 0.98–2.32).";
ods text="However, the association was not statistically significant (p = 0.0637). Although the results suggest a positive relationship, additional factors may influence screening adherence and should be considered in an adjusted analysis.";

/*------------Adjusted Logistic Regression------------*/

title "Adjusted Logistic Regression";
proc logistic data=proj.bc descending;
	class
		Annual_Wellness_Visit (ref='No')
		Insurance (ref='Commercial')
		Rural_Urban (ref='Urban') / param=ref;
	model Up_To_Date_Screening=
		Annual_Wellness_Visit
		Age
		Insurance
		Rural_Urban;
run;

ods text="Interpretation of the Adjusted Logistic Regression Model:";
ods text="An adjusted logistic regression model was used to evaluate whether annual wellness visits were associated with being up-to-date on breast cancer screening after controlling for age, insurance type, and rural versus urban residence.";
ods text="Patients who completed an annual wellness visit had significantly greater odds of being up-to-date on breast cancer screening compared with those who did not complete an annual wellness visit (OR = 1.55, 95% CI: 1.00–2.41, p = 0.0498).";
ods text="Age and insurance type were not significantly associated with screening status. However, rural residence was significantly associated with lower odds of being up-to-date on screening (OR = 0.60, 95% CI: 0.39–0.92, p = 0.0189)"; 
ods text="This finding suggests that patients living in rural areas may experience barriers to preventive healthcare services that affect screening participation.";

ods text="Conclusion:";
ods text="The purpose of this analysis was to determine whether annual wellness visits are associated with being up-to-date on breast cancer screening after accounting for age, insurance type, and residence location."; 
ods text="The adjusted logistic regression results showed that patients who completed an annual wellness visit had higher odds of being up-to-date on breast cancer screening than those who did not.";
ods text="Although age and insurance type were not significant predictors in this study, patients living in rural areas were less likely to be up-to-date on screening compared with patients living in urban areas.";
ods text="These findings suggest that annual wellness visits can play an important role in promoting preventive healthcare and improving breast cancer screening rates. ";
ods text="Future efforts should also focus on reducing barriers to preventive care among rural populations.";

ods html5 close;