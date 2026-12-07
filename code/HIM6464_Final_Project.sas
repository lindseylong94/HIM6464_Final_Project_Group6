/*************************************************************************/
/* HIM 6464C FINAL PROJECT                                               */
/* Evidence-Based Quality Improvement Analytics Project                  */
/*************************************************************************/

/* Names: Chi Vo, Hannah Retamero Cid, Lindsey Long */
/* Group #: INSERT GROUP NUMBER */
/* GitHub URL: INSERT GITHUB URL */

/* Research Question:
Among patients eligible for breast cancer screening, is completing
an annual wellness visit associated with higher odds of being
up-to-date on breast cancer screening after adjusting for age,
insurance type, and rural or urban residence?
*/

/*************************************************************************/
/* LIBNAME STATEMENT                                                     */
/*************************************************************************/

libname final "/home/u64627394/HIM6464_Final_Project";

/*************************************************************************/
/* ODS HTML SETUP                                                        */
/*************************************************************************/

ods escapechar='^';

ods html path="/home/u64627394/HIM6464_Final_Project"
         file="Final_Project.html"
         style=htmlblue;

ods graphics on;

title;
footnote;

/*************************************************************************/
/* PROJECT TITLE                                                         */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=18pt]
Breast Cancer Screening and Annual Wellness Visits}";

ods text="^{style[fontsize=12pt]
Evidence-Based Quality Improvement Analytics Project}";

ods text="^{style[fontsize=11pt]
HIM 6464C Final Project}";

ods text="^{style[fontsize=11pt]
Chi Vo, Hannah Retamero Cid, Lindsey Long}";


/*************************************************************************/
/* PART 1: RESEARCH QUESTION                                             */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=14pt]
Part 1: Research Question}";

ods text="
Among patients eligible for breast cancer screening, is completing
an annual wellness visit associated with higher odds of being
up-to-date on breast cancer screening after adjusting for age,
insurance type, and rural or urban residence?
";

ods text="^{style[fontweight=bold fontsize=12pt]
Hypothesis}";

ods text="
Patients who complete an annual wellness visit will have higher
odds of being up-to-date on breast cancer screening compared with
patients who do not complete an annual wellness visit, even after
adjusting for age, insurance type, and rural or urban residence.
";


/*************************************************************************/
/* PART 2: SAS ANALYTICS                                                 */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=14pt]
Part 2: SAS Analytics}";


/*************************************************************************/
/* DATA MANAGEMENT                                                       */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=12pt]
Data Management and Preparation}";

/* Create working analysis dataset */

data bc_analysis;
    set final.bc;

    label
        Age = "Patient Age"
        Annual_Wellness_Visit = "Annual Wellness Visit"
        Insurance = "Insurance Type"
        Rural_Urban = "Residence Location"
        Up_To_Date_Screening =
            "Up-to-Date Breast Cancer Screening";
run;


/* Define categorical formats */

proc format;

    value $ynfmt
        'Yes' = 'Yes'
        'No'  = 'No';

    value $rufmt
        'Rural' = 'Rural'
        'Urban' = 'Urban';

run;


/* Apply formats */

data bc_analysis;
    set bc_analysis;

    format
        Annual_Wellness_Visit $ynfmt.
        Up_To_Date_Screening $ynfmt.
        Rural_Urban $rufmt.;
run;


/* Review dataset */

title "Data Management: Variable Review";

proc contents data=bc_analysis;
run;


/* Check missing values */

title "Data Quality: Missing Value Assessment";

proc means data=bc_analysis n nmiss;
    var Age;
run;

proc freq data=bc_analysis;
    tables
        Annual_Wellness_Visit
        Insurance
        Rural_Urban
        Up_To_Date_Screening
        / missing;
run;


/* Interpretation */

ods text="^{style[fontweight=bold fontsize=12pt]
Data Management Interpretation}";

ods text="
The dataset was reviewed to confirm the variable names,
data types, and formats. A separate analysis dataset
was created to keep the original data unchanged.
";

ods text="
Variable labels and formats were applied to make the
results easier to understand. The main variables were
annual wellness visit status, breast cancer screening
status, age, insurance type, and rural or urban residence.
";

ods text="
The dataset was also checked for missing values.
The existing categories were appropriate for the planned
analysis, so no additional recoding was needed.
";


/*************************************************************************/
/* TABLE 1: DESCRIPTIVE ANALYSIS                                         */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=14pt]
Descriptive Analysis}";

title "Table 1. Characteristics of the Study Population";

/* Age statistics */

proc means data=bc_analysis
    n mean std min max maxdec=1;

    var Age;

run;


/* Categorical characteristics */

proc freq data=bc_analysis;

    tables
        Annual_Wellness_Visit
        Insurance
        Rural_Urban
        Up_To_Date_Screening;

run;


/* Interpretation */

ods text="^{style[fontweight=bold fontsize=12pt]
Interpretation of Table 1}";

ods text="
Table 1 describes the patients included in the study.
A total of 500 patients were included, with an average
age of 57.8 years.
";

ods text="
Most patients completed an annual wellness visit (68.8%)
and lived in urban areas (66.0%). Commercial insurance
was the most common insurance type (49.2%).
";

ods text="
Overall, 76.4% of patients were up-to-date on breast
cancer screening. These results give us a better
understanding of the study population before examining
the relationship between wellness visits and screening.
";


/*************************************************************************/
/* TABLE 2: RESEARCH QUESTION                                            */
/*************************************************************************/

title "Table 2. Breast Cancer Screening Status by Annual Wellness Visit";

proc freq data=bc_analysis;

    tables
        Annual_Wellness_Visit*Up_To_Date_Screening
        / chisq;

run;


/* Interpretation */

ods text="^{style[fontweight=bold fontsize=12pt]
Interpretation of Table 2}";

ods text="
Table 2 compares breast cancer screening status between
patients who completed an annual wellness visit and
those who did not.
";

ods text="
Among patients who completed an annual wellness visit,
78.8% were up-to-date on breast cancer screening,
compared with 71.2% of patients who did not complete
an annual wellness visit.
";

ods text="
Although the screening percentage was higher among
patients who completed a wellness visit, the chi-square
test was not statistically significant (p = 0.063).
";

ods text="
This suggests a possible relationship between annual
wellness visits and screening status, but additional
analysis is needed to account for other patient factors.
";


/*************************************************************************/
/* FIGURE 1                                                              */
/*************************************************************************/

title "Figure 1. Breast Cancer Screening Status by Annual Wellness Visit";

proc sgplot data=bc_analysis;

    vbar Annual_Wellness_Visit /
        group=Up_To_Date_Screening
        groupdisplay=cluster
        stat=percent
        datalabel;

    xaxis label="Annual Wellness Visit";

    yaxis label="Percentage of Patients";

    keylegend / title="Screening Status";

run;


/* Interpretation */

ods text="^{style[fontweight=bold fontsize=12pt]
Interpretation of Figure 1}";

ods text="
Figure 1 shows the distribution of breast cancer
screening status among patients who completed an
annual wellness visit and those who did not.
";

ods text="
The results in Table 2 show that patients who completed
a wellness visit had a higher rate of up-to-date screening.
This suggests that wellness visits may provide an
opportunity for healthcare providers to discuss
preventive care and encourage recommended screenings.
";


/*************************************************************************/
/* FIGURE 2                                                              */
/*************************************************************************/

title "Figure 2. Breast Cancer Screening Status by Rural Versus Urban Residence";

proc sgplot data=bc_analysis;

    vbar Rural_Urban /
        group=Up_To_Date_Screening
        groupdisplay=cluster
        stat=percent
        datalabel;

    xaxis label="Residence Location";

    yaxis label="Percentage of Patients";

    keylegend / title="Screening Status";

run;


/* Interpretation */

ods text="^{style[fontweight=bold fontsize=12pt]
Interpretation of Figure 2}";

ods text="
Figure 2 compares breast cancer screening status
between patients living in rural and urban areas.
";

ods text="
Patients living in urban areas appeared more likely
to be up-to-date on screening than patients living
in rural areas.
";

ods text="
This difference is important because patients in
rural communities may face challenges related to
transportation, appointment availability, or access
to screening facilities.
";

ods text="
Although these possible barriers were not directly
measured in this analysis, the results suggest that
geographic differences deserve further attention.
";


/*************************************************************************/
/* TABLE 3: CRUDE LOGISTIC REGRESSION                                    */
/*************************************************************************/

title "Table 3. Crude Logistic Regression: Annual Wellness Visits and Screening Status";

proc logistic data=bc_analysis descending;

    class
        Annual_Wellness_Visit (ref='No')
        / param=ref;

    model Up_To_Date_Screening =
        Annual_Wellness_Visit
        / clodds=wald;

run;


/* Interpretation */

ods text="^{style[fontweight=bold fontsize=12pt]
Interpretation of the Crude Logistic Regression}";

ods text="
The crude logistic regression examined the relationship
between annual wellness visits and breast cancer screening
without adjusting for other patient characteristics.
";

ods text="
Patients who completed an annual wellness visit had
1.51 times the odds of being up-to-date on breast
cancer screening compared with those who did not
complete a wellness visit.
";

ods text="
The odds ratio was 1.51, with a 95% confidence interval
of 0.98 to 2.32 and a p-value of 0.0637.
";

ods text="
Although the association was positive, it was not
statistically significant at the 0.05 level.
This made it important to examine whether the
relationship changed after adjusting for other factors.
";


/*************************************************************************/
/* TABLE 4: ADJUSTED LOGISTIC REGRESSION                                 */
/*************************************************************************/

title "Table 4. Adjusted Logistic Regression: Breast Cancer Screening Status";

proc logistic data=bc_analysis descending;

    class
        Annual_Wellness_Visit (ref='No')
        Insurance (ref='Commercial')
        Rural_Urban (ref='Urban')
        / param=ref;

    model Up_To_Date_Screening =
        Annual_Wellness_Visit
        Age
        Insurance
        Rural_Urban
        / clodds=wald;

run;


/* Interpretation */

ods text="^{style[fontweight=bold fontsize=12pt]
Interpretation of the Adjusted Logistic Regression}";

ods text="
The adjusted logistic regression examined whether
annual wellness visits were associated with being
up-to-date on breast cancer screening after accounting
for age, insurance type, and rural or urban residence.
";

ods text="
After adjustment, patients who completed an annual
wellness visit had 1.55 times the odds of being
up-to-date on breast cancer screening compared with
patients who did not complete a wellness visit.
";

ods text="
The adjusted odds ratio was 1.55, with a 95% confidence
interval of 1.00 to 2.41 and a p-value of 0.0498.
This result was statistically significant, although
it was very close to the 0.05 cutoff.
";

ods text="
Age and insurance type were not statistically
significant predictors in this model.
";

ods text="
However, patients living in rural areas had lower
odds of being up-to-date on screening compared with
urban patients (OR = 0.60, 95% CI: 0.39 to 0.92,
p = 0.0189).
";

ods text="
These findings suggest that annual wellness visits
are positively associated with breast cancer screening
status. They also highlight the importance of looking
at geographic differences when planning improvements
in preventive care.
";


/*************************************************************************/
/* PART 3: EHR DATA VALIDITY ASSESSMENT                                  */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=14pt]
Part 3: EHR Data Validity Assessment}";

ods text="
When using EHR data to evaluate breast cancer screening,
it is important to consider whether the information is
complete, accurate, and updated regularly.
";

ods text="
One concern is that patients may complete mammograms
outside the healthcare system. If those results are
not transferred into the EHR, the patient could appear
overdue for screening even when the screening was completed.
";

ods text="
Missing information, duplicate records, incorrect dates,
and differences in documentation practices can also
affect the accuracy of quality measures.
";

ods text="
The dataset includes variables related to imaging
record completeness, EHR data validation, and Health
Information Exchange connectivity. These variables
could help the organization evaluate possible gaps
in documentation.
";

ods text="
In my opinion, reviewing data quality is just as
important as analyzing screening rates. If the
underlying information is incomplete, healthcare
organizations may make decisions based on results
that do not fully represent the care patients received.
";

ods text="
Regular data validation, standardized documentation,
and improved information sharing between healthcare
facilities could help improve the reliability of
breast cancer screening measures.
";


/*************************************************************************/
/* PART 4: EXECUTIVE RECOMMENDATION                                      */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=14pt]
Part 4: Executive Recommendation}";


/* Summary of findings */

ods text="^{style[fontweight=bold fontsize=12pt]
Summary of Findings}";

ods text="
The results of this analysis suggest that completing
an annual wellness visit is associated with higher
odds of being up-to-date on breast cancer screening.
";

ods text="
After adjusting for age, insurance type, and residence
location, the relationship was statistically significant.
Rural residence was also associated with lower odds
of being up-to-date on screening.
";


/* Recommended interventions */

ods text="^{style[fontweight=bold fontsize=12pt]
Recommended Interventions}";

ods text="
Healthcare organizations could use annual wellness
visits as an opportunity to review preventive screening
needs and remind eligible patients about mammograms.
";

ods text="
Additional outreach could focus on patients who are
overdue for screening, especially those living in
rural communities.
";

ods text="
Possible strategies include appointment reminders,
patient navigation services, transportation assistance,
and partnerships with mobile mammography programs.
";


/* Data infrastructure recommendations */

ods text="^{style[fontweight=bold fontsize=12pt]
Data Infrastructure Recommendations}";

ods text="
Improving EHR documentation should also be a priority.
Healthcare organizations should work toward more
consistent data entry and better communication
between facilities.
";

ods text="
Using interoperability standards such as HL7 FHIR
and strengthening Health Information Exchange
connections could help improve access to screening
records completed outside the organization.
";

ods text="
These improvements could reduce missing information
and help providers identify patients who truly need
follow-up screening.
";


/* Metrics to monitor */

ods text="^{style[fontweight=bold fontsize=12pt]
Metrics to Monitor}";

ods text="
To evaluate improvement efforts, the organization
should regularly monitor the percentage of eligible
patients who are up-to-date on breast cancer screening.
";

ods text="
Other useful measures include annual wellness visit
completion rates, screening rates by rural and urban
residence, follow-up appointment completion, and
the percentage of imaging records with complete
documentation.
";

ods text="
Monitoring these measures over time could help
leadership determine whether interventions are
working and identify areas that need additional support.
";


/* Final recommendation */

ods text="^{style[fontweight=bold fontsize=12pt]
Final Recommendation}";

ods text="
Based on these findings, I would recommend combining
annual wellness visit outreach with targeted efforts
to improve screening access for rural patients.
";

ods text="
At the same time, improving EHR data quality and
information exchange would help ensure that screening
performance is measured accurately.
";

ods text="
Together, these strategies could support better
preventive care and more informed quality improvement
decisions.
";


/*************************************************************************/
/* PART 5: AI EVALUATION                                                 */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=14pt]
Part 5: AI Evaluation}";

ods text="
Microsoft Copilot was selected to assist with this
project because it was accessible and useful for
explaining SAS programming steps in a way that was
easy to follow. It also helped organize the analytical
report and interpret statistical results.
";

ods text="
One of the most helpful parts was receiving guidance
on creating descriptive tables, graphs, and logistic
regression models. Copilot also helped explain the
difference between crude and adjusted odds ratios
and how to interpret statistical significance.
";

ods text="
However, not every suggestion worked correctly
the first time. For example, some ODS HTML statements
created permission errors in SAS OnDemand, and
formatting adjustments were needed to improve how
the interpretations appeared in the report.
";

ods text="
This experience showed me that AI can be helpful
for learning and troubleshooting, but the results
still need to be checked carefully. I verified
the statistical values against the SAS output
rather than relying only on the AI explanations.
";

ods text="
Overall, Copilot was useful for organizing the
analysis and making technical concepts easier
to understand. However, I believe the final
interpretation and recommendations should always
be reviewed by the person conducting the analysis,
especially when the results may influence
healthcare quality improvement decisions.
";


/*************************************************************************/
/* FINAL CONCLUSION                                                      */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=14pt]
Final Conclusion}";

ods text="
This project examined whether annual wellness visits
were associated with being up-to-date on breast cancer
screening after accounting for age, insurance type,
and rural or urban residence.
";

ods text="
The adjusted results showed a positive association
between annual wellness visits and screening status.
Patients living in rural areas also had lower odds
of being up-to-date on screening.
";

ods text="
These findings suggest that annual wellness visits
may be a useful opportunity to promote preventive
care. They also highlight the importance of improving
screening access and maintaining accurate EHR data.
";

ods text="
Although this analysis identifies associations rather
than proving cause and effect, the results can help
guide future quality improvement efforts.
";


/*************************************************************************/
/* CLOSE ODS                                                             */
/*************************************************************************/

title;
footnote;

ods graphics off;

ods html close;

/*************************************************************************/
/* END OF PROJECT                                                        */
/*************************************************************************/
