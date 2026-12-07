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

title;
footnote;

ods text="^{style[fontweight=bold fontsize=14pt]
Part 3: EHR Data Validity Assessment}";

ods text="
Although EHR data are valuable for evaluating breast cancer
screening performance, the accuracy and completeness of these
records can affect how reliable our findings are. Variables
such as patient ID and age are likely to be recorded accurately
because they are routinely collected during patient registration.
However, information such as insurance coverage, residential
location, annual wellness visit completion, screening status,
and follow-up care may be outdated, incomplete, or
inconsistently documented. For example, patients who receive
wellness visits, mammograms, or follow-up care outside the
healthcare system may be incorrectly classified as not having
completed these services.
";

ods text="
This could introduce bias and affect the relationship we
observed between annual wellness visits and breast cancer
screening. Although our adjusted analysis found a statistically
significant association, incomplete documentation could
influence the results. The dataset also does not include
important details such as exact screening dates, mammography
results, family history of breast cancer, transportation
barriers, or reasons for missed screenings. Having this
information would help us better understand the factors
contributing to screening differences.
";

ods text="
Missing mammography records from outside the healthcare
system can affect both organizational quality reports and
patient care. If a patient completed a mammogram at another
facility but the record is unavailable in the EHR, the
organization may incorrectly classify that patient as overdue.
This could make reported screening rates appear lower than
they actually are.
";

ods text="
Without access to previous mammograms, providers may also
have difficulty determining whether imaging findings are
new or have remained unchanged over time. This could lead
to additional callbacks, unnecessary imaging studies,
higher healthcare costs, and increased patient anxiety.
More importantly, missing records or inaccurate reporting
of abnormal findings could delay follow-up care, diagnosis,
and treatment.
";

ods text="
The Harvard EHR case study demonstrates how problems with
automated reporting and communication of abnormal imaging
findings can contribute to delayed diagnosis and patient
harm. This example shows why accurate documentation and
reliable follow-up processes are essential for patient safety.
";

ods text="
Overall, our findings should be interpreted with caution.
Some differences in reported screening rates may reflect
gaps in EHR documentation rather than actual differences
in screening behavior. Improving interoperability, regularly
validating EHR data, and strengthening follow-up tracking
could help the organization produce more accurate quality
reports while reducing potential risks to patients.
";
/*************************************************************************/
/* PART 4: EXECUTIVE RECOMMENDATION                                      */
/*************************************************************************/

title;
footnote;

ods text="^{style[fontweight=bold fontsize=14pt]
Part 4: Executive Recommendation}";


/*************************************************************************/
/* SUMMARY OF FINDINGS                                                   */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=12pt]
Summary of Findings}";

ods text="
Breast cancer screening is an important quality improvement
priority because screening rates remain below organizational
targets and vary across patient populations. Sprague et al.
(2021) discussed barriers that rural patients may face when
accessing breast cancer screening, including limited access
to healthcare providers. The Harvard EHR case study also
demonstrated how reporting errors can contribute to delayed
diagnosis and patient harm.
";

ods text="
Our consulting team was asked to evaluate breast cancer
screening performance, identify potential disparities,
and recommend strategies to improve healthcare quality
and patient safety.
";

ods text="
Our research examined whether patients who completed an
annual wellness visit had higher odds of being up-to-date
on breast cancer screening after adjusting for age,
insurance type, and rural or urban residence.
";

ods text="
Of the 500 patients included in our analysis, 76.4%
were up-to-date on breast cancer screening. Patients
who completed an annual wellness visit had a higher
screening rate (78.8%) than those who did not (71.2%).
";

ods text="
After adjusting for other variables, patients who
completed a wellness visit had approximately 55.3%
higher odds of being up-to-date on screening
(OR = 1.553, p = 0.0498).
";

ods text="
We also found that rural patients had approximately
40.3% lower odds of being up-to-date on screening
compared with urban patients (OR = 0.597, p = 0.0189).
Age and insurance type were not statistically significant.
";

ods text="
Although these findings suggest that annual wellness
visits may provide an opportunity to encourage screening,
some limitations should be considered. Patients may
have received screening or follow-up care outside the
healthcare system without that information being
documented in the EHR.
";

ods text="
As a result, reported screening rates may not fully
reflect actual screening completion. The association
between annual wellness visits and screening was also
close to the statistical significance threshold.
Therefore, we cannot conclude that completing a
wellness visit directly causes better screening outcomes.
";


/*************************************************************************/
/* RECOMMENDED INTERVENTIONS                                             */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=12pt]
Recommended Interventions}";


/* Intervention 1 */

ods text="^{style[fontweight=bold]
1. Implement Automated Preventive Care Reminders}";

ods text="
The organization should use its EHR system to identify
patients who are overdue for annual wellness visits
or breast cancer screening and send reminders through
text messages, phone calls, or patient portals.
";

ods text="
Our findings showed that patients who completed an
annual wellness visit had higher odds of being
up-to-date on breast cancer screening. The Community
Preventive Services Task Force also recommends patient
reminders as an effective strategy for increasing
breast cancer screening participation.
";

ods text="
This intervention could encourage patients to stay
current with preventive care and reduce missed
screening opportunities.
";


/* Intervention 2 */

ods text="^{style[fontweight=bold]
2. Incorporate Breast Cancer Screening Assessments
Into Annual Wellness Visits}";

ods text="
Annual wellness visits provide an opportunity for
healthcare providers to review screening history,
discuss patient concerns, and recommend mammograms
when needed.
";

ods text="
Our analysis showed that 78.8% of patients who
completed a wellness visit were up-to-date on
screening, compared with 71.2% of patients who
did not complete a wellness visit.
";

ods text="
Sprague et al. (2021) also discussed the importance
of primary care access in breast cancer screening.
Making screening assessments a routine part of
wellness visits could help identify overdue patients
and improve coordination between primary care
providers and imaging departments.
";


/* Intervention 3 */

ods text="^{style[fontweight=bold]
3. Provide Patient Navigation Services
for Rural Populations}";

ods text="
Our analysis found that rural patients had approximately
40.3% lower adjusted odds of being up-to-date on
breast cancer screening compared with urban patients.
";

ods text="
As discussed by Sprague et al. (2021), patients
living in rural areas may face additional challenges
when accessing healthcare services.
";

ods text="
The organization should consider providing patient
navigation services to assist with scheduling
mammograms, arranging transportation, addressing
insurance concerns, and completing follow-up care.
";

ods text="
This approach could improve access to preventive
services and help reduce screening disparities
between rural and urban populations.
";


/*************************************************************************/
/* DATA INFRASTRUCTURE RECOMMENDATIONS                                   */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=12pt]
Data Infrastructure Recommendations}";


/* Recommendation 1 */

ods text="^{style[fontweight=bold]
1. Improve EHR Interoperability and Data Validation}";

ods text="
The organization should strengthen its Health
Information Exchange capabilities so providers
can access mammography records and preventive
care information from outside healthcare facilities.
";

ods text="
Regular data quality assessments should also
be conducted to identify missing records,
outdated information, and inconsistencies
in screening status.
";

ods text="
Having more complete and accurate patient records
could help reduce unnecessary imaging and allow
leadership to better determine whether differences
in screening rates reflect actual healthcare
disparities or gaps in EHR documentation.
";


/* Recommendation 2 */

ods text="^{style[fontweight=bold]
2. Develop a Centralized Quality Monitoring Dashboard}";

ods text="
The organization should develop a centralized
dashboard that allows leadership to monitor
breast cancer screening rates, annual wellness
visit completion, missed screening opportunities,
and follow-up care.
";

ods text="
The dashboard should allow users to compare
performance across clinics, insurance types,
and rural and urban populations.
";

ods text="
Since our findings showed lower screening odds
among rural patients, this information could
help leadership identify populations that need
additional support and allocate resources
more effectively.
";

ods text="
Automated alerts and follow-up tracking should
also be incorporated to ensure abnormal imaging
results are addressed in a timely manner.
";

ods text="
This would support better decision-making,
improve care coordination, and reduce potential
risks to patient safety.
";


/*************************************************************************/
/* MEASURING SUCCESS                                                     */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=12pt]
Measuring Success Over the Next Year}";


/* Metric 1 */

ods text="^{style[fontweight=bold]
Metric 1: Breast Cancer Screening Completion Rate}";

ods text="
Why it matters:
Overall screening completion is the organization's
primary quality improvement goal. Our analysis found
that 76.4% of eligible patients were up-to-date
on screening, indicating room for improvement.
";

ods text="
Desired direction: Increase.
";


/* Metric 2 */

ods text="^{style[fontweight=bold]
Metric 2: Rural Breast Cancer Screening Rate}";

ods text="
Why it matters:
Rural patients had approximately 40.3% lower
adjusted odds of being up-to-date on screening
compared with urban patients.
";

ods text="
Tracking this metric will help determine whether
patient navigation and outreach efforts are
reducing geographic screening disparities.
";

ods text="
Desired direction: Increase.
";


/* Metric 3 */

ods text="^{style[fontweight=bold]
Metric 3: Abnormal Screening Follow-Up Completion Rate}";

ods text="
Why it matters:
The Harvard EHR case study demonstrated how
missed or delayed follow-up can contribute
to patient harm.
";

ods text="
Monitoring timely completion of recommended
follow-up after abnormal findings can help
improve patient safety, strengthen care
coordination, and identify gaps in data
exchange or communication processes.
";

ods text="
Desired direction: Increase.
";


/*************************************************************************/
/* FINAL EXECUTIVE RECOMMENDATION                                        */
/*************************************************************************/

ods text="^{style[fontweight=bold fontsize=12pt]
Final Executive Recommendation}";

ods text="
Based on our findings, we recommend that the
organization strengthen preventive care outreach,
incorporate breast cancer screening assessments
into annual wellness visits, and expand patient
navigation services for rural populations. According to the reading, 
research has also shown that rural patients face barriers such 
as limited access to healthcare providers, transportation 
challenges, and longer travel distances, which can negatively 
affect breast cancer outcomes (Sprague et al., 2021).
";

ods text="
At the same time, improving EHR interoperability
and implementing a centralized quality monitoring
dashboard would help leadership track screening
performance more accurately and identify patients
who may need additional support.
";

ods text="
These strategies should be evaluated over the
next year using screening completion rates,
rural screening performance, and timely
follow-up after abnormal findings.
";

ods text="
By implementing these improvements and monitoring 
screening and follow-up rates over the next year, 
the organization can evaluate their effectiveness 
and make adjustments as needed. Investing in these 
initiatives would support earlier detection, improve 
care coordination, reduce healthcare disparities, 
and strengthen the overall quality and safety of 
patient care. Overall, our recommendations focus on improving
screening participation while also strengthening
the accuracy of healthcare data and protecting
patient safety.
";
/*************************************************************************/
/* PART 5: AI EVALUATION                                                 */
/*************************************************************************/

title;
footnote;

ods text="^{style[fontweight=bold fontsize=14pt]Part 5: AI Evaluation}";

ods text="
For this project, we used Microsoft Copilot to help organize
our SAS analysis and improve the clarity of our report.
We selected Copilot because it was accessible, easy to use,
and helpful for explaining technical information in a way
that was easier to understand. Compared with other AI
platforms discussed in class, such as ChatGPT and Claude,
Copilot seemed like a practical option for supporting
our SAS programming and healthcare informatics project.
";

ods text="
One of the things Copilot did well was helping us understand
how to organize the SAS code, create descriptive tables,
generate graphs, and run logistic regression models.
It was also useful when interpreting odds ratios,
confidence intervals, and p-values. This helped us
connect the statistical results to our research question
and explain the findings in a way that would be
understandable to healthcare leadership.
";

ods text="
However, we also noticed some limitations. Not every
suggestion worked correctly the first time. For example,
we experienced errors when trying to create the ODS HTML
report in SAS OnDemand for Academics. Some formatting
suggestions also caused problems with how the text
appeared in the final output. We had to review the
SAS log, identify the errors, and make adjustments.
";

ods text="
Another important limitation was that Copilot could
help interpret statistical results, but the information
still needed to be verified against the actual SAS output.
We checked the odds ratios, confidence intervals,
p-values, and screening percentages to make sure
the interpretations matched our analysis.
";

ods text="
We also had to review the recommendations to make
sure they were supported by the assigned readings
and appropriate for the Chief Quality Officer and
Quality Improvement Committee. AI can generate
useful suggestions, but it does not always have
the complete context of the organization or the
limitations of the available EHR data.
";

ods text="
Overall, we found Copilot helpful as a learning and
writing tool, especially for understanding SAS
programming and organizing a professional report.
At the same time, this experience reminded us that
AI-generated information should not be accepted
without verification. We believe Copilot was useful
for developing an initial draft, but human review
was necessary to ensure the final recommendations
were accurate, realistic, and appropriate for
healthcare leadership.
";
