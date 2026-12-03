/*************************************************************************/
/* HIM 6464C Final Project                                               */
/* Evidence-Based Quality Improvement Analytics Project - Group 5        */
/* GitHub URL: https://github.com/kishoreucf/HIM6464_Final_Project_Group5 */
/*************************************************************************/

/* Set SAS OnDemand folder path */
%let sas_path = /home/u64541413/sasuser.v94/HIM6464;
libname final "&sas_path";

/* Formats for reporting */
proc format;
    value $ynfmt
        'Yes' = 'Yes / Up to Date'
        'No'  = 'No / Not Up to Date';
    value $geo
        'Rural' = 'Rural Residence'
        'Urban' = 'Urban Residence';
    value $avail
        'Yes' = 'Available via HIE/Records'
        'No'  = 'Missing / Unavailable'
        'N/A' = 'No External Imaging (In-System Only)';
run;

/* Data preparation, labels, formats, and numeric indicator variables */
data WORK.bc_study;
    set final.bc;

    Screened_Num = (Up_To_Date_Screening = 'Yes');
    Callback_Num = (Callback_Required = 'Yes');

    label Patient_ID                   = 'Patient Identification Number'
          Age                          = 'Patient Age (Years)'
          Race_Ethnicity               = 'Self-Reported Race/Ethnicity'
          Insurance                    = 'Primary Health Insurance Payer'
          Rural_Urban                  = 'Geographic Residence'
          Clinic_ID                    = 'Primary Care Clinic Site'
          Annual_Wellness_Visit        = 'Annual Wellness Visit Completed'
          No_Show_History              = 'Missed Appointments in Prior Year'
          PCP_Assigned                 = 'Primary Care Provider Assigned'
          Reminder_Sent                = 'Screening Reminder Distributed'
          Up_To_Date_Screening         = 'Current Breast Cancer Screening'
          Prior_Imaging_Outside_System = 'Prior Imaging Outside Health System'
          Prior_Imaging_Available      = 'Outside Imaging Available in EHR'
          Callback_Required            = 'Screening Recall / Callback Required'
          Additional_Imaging           = 'Diagnostic Workup / Additional Imaging'
          Biopsy_Recommended           = 'Biopsy Recommended Post-Imaging'
          Follow_Up_Completed          = 'Recommended Clinical Follow-Up Completed'
          HIE_Connected                = 'Facility Connected to Regional HIE'
          Imaging_Record_Complete      = 'Breast Imaging History Complete in EHR'
          EHR_Data_Validated           = 'EHR Clinical Data Formally Validated'
          Missed_Screening_Opportunity = 'Missed Clinical Screening Opportunity'
          Potential_Data_Quality_Issue = 'Identified Data Completeness Issue';

    format Rural_Urban $geo.
           Up_To_Date_Screening $ynfmt.
           Prior_Imaging_Available $avail.;
run;

/* ODS HTML5 setup with inline images so the HTML file is self-contained */
ods escapechar='^';
ods graphics on / imagemap=off width=640px height=440px;
ods html5 path="&sas_path"
          file="Final_Project.html"
          style=htmlblue
          options(bitmap_mode='inline');

title;
footnote;

/*************************************************************************/
/* PART 1: RESEARCH QUESTION                                             */
/*************************************************************************/

ods text = "^{style [fontweight=bold fontsize=16pt color=#112244] HIM 6464C Final Project: Breast Cancer Screening Quality Improvement Report}";
ods text = "^{style [fontweight=bold fontsize=11pt color=#335588] Group 5 | GitHub Repository: https://github.com/kishoreucf/HIM6464_Final_Project_Group5}";
ods text = "^{style [fontweight=bold fontsize=14pt color=#112244] Part 1: Research Question and Study Framework}";

ods text = "^{style [fontweight=bold] Primary Research Question:} Are rural female patients aged 40 to 74 less likely than urban female patients to be up-to-date on breast cancer screening after adjusting for age, insurance type, annual wellness visit completion, and missed appointment history?";
ods text = "^{style [fontweight=bold] Study Population:} Female patients aged 40 to 74 years (N = 500) eligible for routine breast cancer screening across 8 primary care clinics (Clinics A through H).";
ods text = "^{style [fontweight=bold] Outcome Variable:} Up-to-date breast cancer screening status (Up_To_Date_Screening: Yes vs. No).";
ods text = "^{style [fontweight=bold] Explanatory Variable:} Patient geographic residence (Rural_Urban: Rural vs. Urban).";
ods text = "^{style [fontweight=bold] Covariates:} Age (years, 40-74), primary insurance (Commercial, Medicare, Medicaid, Uninsured), annual wellness visit (Yes vs. No), and prior year no-show history (0, 1, or 2 missed visits).";
ods text = "^{style [fontweight=bold] Hypothesis:} Based on Sprague et al. (2021), rural patients face longer travel distances and fewer local imaging centers. We expect rural patients to have lower odds of being up-to-date on screening compared to urban patients (Odds Ratio < 1.0, p < 0.05), both before and after adjusting for other factors.";

/*************************************************************************/
/* PART 2: SAS ANALYTICS NOTEBOOK                                        */
/*************************************************************************/

title;
footnote;
ods text = "^{style [fontweight=bold fontsize=14pt color=#112244] Part 2: SAS Analytics Notebook and Statistical Results}";
ods text = "^{style [fontweight=bold fontsize=11pt color=#2B5C8F] Section 2.1: Descriptive Analysis of Study Population}";

/* Table 1A: Age summary */
title1 "Table 1A. Demographic Profile: Patient Age (N = 500)";
proc means data=WORK.bc_study n mean std median min max maxdec=2;
    var Age;
run;

/* Table 1B: Categorical baseline frequencies */
title1 "Table 1B. Study Population Baseline Characteristics (N = 500)";
proc freq data=WORK.bc_study;
    tables Rural_Urban
           Race_Ethnicity
           Insurance
           Clinic_ID
           Annual_Wellness_Visit
           No_Show_History
           PCP_Assigned
           Reminder_Sent
           Up_To_Date_Screening
           Prior_Imaging_Outside_System
           Prior_Imaging_Available
           Callback_Required
           Potential_Data_Quality_Issue / nocum;
run;

title;
footnote;
ods text = "^{style [fontweight=bold fontsize=11pt color=#2B5C8F] Section 2.2: Bivariate Cross-Tabulations}";

/* Table 2A: Screening adherence by residence and covariates */
title1 "Table 2A. Breast Cancer Screening Adherence by Residence and Patient Factors";
proc freq data=WORK.bc_study;
    tables (Rural_Urban Insurance Annual_Wellness_Visit No_Show_History Prior_Imaging_Outside_System Potential_Data_Quality_Issue) * Up_To_Date_Screening
           / chisq relrisk nocol nopercent;
run;

/* Table 2B: Callback rates by outside prior imaging availability */
title1 "Table 2B. Screening Callback Rates by Outside Prior Imaging Availability";
proc freq data=WORK.bc_study;
    tables Prior_Imaging_Available * Callback_Required / chisq nocol nopercent;
run;

title;
footnote;
ods text = "^{style [fontweight=bold fontsize=11pt color=#2B5C8F] Section 2.3: Graphical Visualizations}";

/* Prepare summary datasets for accurate percentage bar charts */
proc sql;
    create table WORK.fig1_rates as
    select Rural_Urban,
           round(mean(Screened_Num)*100, 0.1) as Screening_Rate format=5.1
    from WORK.bc_study
    group by Rural_Urban;

    create table WORK.fig2_rates as
    select Prior_Imaging_Available,
           round(mean(Callback_Num)*100, 0.1) as Callback_Rate format=5.1
    from WORK.bc_study
    group by Prior_Imaging_Available;
quit;

/* Figure 1: Screening Rates by Geographic Residence */
title1 "Figure 1. Breast Cancer Screening Rates by Geographic Residence";
footnote1 "Urban screening rate: 79.4%; Rural screening rate: 70.6% (p = 0.0280). Regional target = 80%.";
proc sgplot data=WORK.fig1_rates;
    vbar Rural_Urban / response=Screening_Rate datalabel fillattrs=(color=CX2B5C8F) barwidth=0.5;
    refline 80 / axis=y lineattrs=(color=CX1B7837 pattern=shortdash thickness=2) label="Target (80%)";
    yaxis label="Up-to-Date Screening Rate (%)" values=(0 to 100 by 10) grid;
    xaxis label="Residence Type";
run;

/* Figure 2: Callback Rates by Outside Prior Imaging Availability */
title1 "Figure 2. Screening Callback Rate by Outside Prior Imaging Availability";
footnote1 "Callback rate is 34.5% when outside records are missing vs. 8.7% when available and 8.2% for in-system only.";
proc sgplot data=WORK.fig2_rates;
    vbar Prior_Imaging_Available / response=Callback_Rate datalabel fillattrs=(color=CXC0392B) barwidth=0.5;
    refline 10 / axis=y lineattrs=(color=CX555555 pattern=shortdash thickness=2) label="Benchmark (10%)";
    yaxis label="Callback Rate (%)" values=(0 to 45 by 5) grid;
    xaxis label="Outside Prior Imaging Availability";
run;

title;
footnote;
ods text = "^{style [fontweight=bold fontsize=11pt color=#2B5C8F] Section 2.4: Logistic Regression Models}";

/* Crude Logistic Regression */
title1 "Table 3A. Crude Logistic Regression: Rural Residence and Screening Adherence";
proc logistic data=WORK.bc_study descending;
    class Rural_Urban (ref='Urban Residence') / param=ref;
    model Up_To_Date_Screening = Rural_Urban / clodds=wald;
run;

/* Adjusted Logistic Regression */
title1 "Table 3B. Adjusted Logistic Regression: Multivariable Model";
proc logistic data=WORK.bc_study descending;
    class Rural_Urban (ref='Urban Residence')
          Insurance (ref='Commercial')
          Annual_Wellness_Visit (ref='Yes')
          No_Show_History (ref=first) / param=ref;
    model Up_To_Date_Screening = Rural_Urban Age Insurance Annual_Wellness_Visit No_Show_History / clodds=wald;
run;

title;
footnote;
ods text = "^{style [fontweight=bold] Interpretation of Logistic Regression Results:} In the crude model, rural patients had 37.7% lower odds of being up-to-date on breast cancer screening than urban patients (Crude OR = 0.623, 95% CI: 0.408 to 0.952, p = 0.0287). After adjusting for age, insurance type, annual wellness visits, and no-show history, rural residence remained a significant predictor with 40.6% lower odds of screening (Adjusted OR = 0.594, 95% CI: 0.385 to 0.916, p = 0.0185). Patients who did not have an annual wellness visit also had lower odds of screening (Adjusted OR = 0.641, 95% CI: 0.412 to 0.998, p = 0.0490), and patients with 2 missed appointments had 48.2% lower odds of screening compared to those with 0 missed appointments (Adjusted OR = 0.518, 95% CI: 0.297 to 0.902, p = 0.0200).";

/*************************************************************************/
/* PART 3: EHR DATA VALIDITY ASSESSMENT                                  */
/*************************************************************************/

title;
footnote;
ods text = "^{style [fontweight=bold fontsize=14pt color=#112244] Part 3: EHR Data Validity Assessment}";

ods text = "In this dataset (N = 500), some variables are much more reliable than others. Administrative and billing fields like Patient_ID, Age, Clinic_ID, Insurance, and Annual_Wellness_Visit are usually accurate because they are checked during registration and tied to billing claims. Other fields, such as Race_Ethnicity and No_Show_History, can be less consistent because they depend on how front-desk staff record patient responses or clinic scheduling rules. The biggest data quality problem is in the outside imaging fields (Prior_Imaging_Outside_System and Prior_Imaging_Available). Out of 124 patients (24.8%) who had a prior mammogram outside our health system, 55 patients (44.4%) did not have those records available in our EHR, and 55 patients overall were flagged for a potential data quality issue. The dataset is also missing important clinical details for breast cancer screening, such as family history, BRCA genetic risk, breast tissue density, specific BI-RADS scores, and social factors like transportation access or travel distance.";

ods text = "Missing external records and incomplete follow-up data create serious bias and patient safety risks. When outside mammograms are not recorded in our EHR, patients who actually got screened elsewhere are counted as overdue, which makes our quality reports look worse than they are. Missing prior films also hurt patient care directly: in our data, patients whose outside imaging was unavailable had a 34.5% callback rate (19 of 55), compared to 8.7% (6 of 69) when outside records were available and 8.2% for in-system patients. Without old films to compare against, radiologists have to call patients back for repeat mammograms, ultrasounds, or biopsies. This leads to extra healthcare costs, patient anxiety, and unnecessary radiation. The Harvard EHR case study shows how dangerous communication and system errors can be: an automated EHR reporting error kept an abnormal mammogram from reaching the provider, delaying cancer care and leading to a lawsuit. Overall, while our findings clearly show a rural screening gap, incomplete outside records mean our EHR reports do not tell the whole story until data sharing improves.";

/*************************************************************************/
/* PART 4: EXECUTIVE RECOMMENDATION BRIEF                                */
/*************************************************************************/

title;
footnote;
ods text = "^{style [fontweight=bold fontsize=14pt color=#112244] Part 4: Executive Recommendation Brief for Organizational Leadership}";
ods text = "^{style [fontweight=bold fontsize=11pt color=#335588] To: Chief Quality Officer and Quality Improvement Committee | From: Health Analytics Consulting Team (Group 5)}";

ods text = "^{style [fontweight=bold fontsize=12pt] 1. Summary of Findings}";
ods text = "Our health system is below its 80% breast cancer screening target, with an overall screening rate of 76.4% (382 of 500 patients). There is a clear gap between urban and rural patients: 79.4% of urban patients are up-to-date compared to only 70.6% of rural patients (p = 0.0280). Our consulting team was asked to evaluate this gap after leadership reviewed Sprague et al. (2021) on rural screening barriers and the Harvard EHR safety case, where a reporting error delayed a breast cancer diagnosis and caused a lawsuit. Our primary research question asked whether rural patients are less likely to be up-to-date on screening after accounting for age, insurance, wellness visits, and no-shows. Logistic regression confirmed that rural patients have 40.6% lower odds of being screened (Adjusted OR = 0.594, p = 0.0185). Skipping an annual wellness visit (p = 0.0490) and having 2 missed appointments (p = 0.0200) also lowered screening odds. In addition, 44.4% of patients with outside mammograms were missing prior records in our EHR, which drove their callback rate up to 34.5% compared to 8.7% when prior records were available.";

ods text = "^{style [fontweight=bold fontsize=12pt] 2. Recommended Evidence-Based Interventions}";

/* Native SAS dataset and PROC REPORT for Interventions Table */
data WORK.interventions;
    length Intervention $55 Evidence $160 Expected_Benefit $140;
    Intervention = "1. Mobile Mammography and Rural Outreach";
    Evidence = "Sprague et al. (2021) showed that travel distance and lack of local imaging centers are major barriers for rural women.";
    Expected_Benefit = "Brings screening directly to rural communities and helps raise rural screening from 70.6% toward the 80% target.";
    output;
    Intervention = "2. Patient Navigation and Reminder Calls";
    Evidence = "Evidence shows personal navigation and automated reminders reduce missed appointments and help patients complete preventive visits.";
    Expected_Benefit = "Lowers no-shows and reaches the 118 patients who missed a screening opportunity.";
    output;
    Intervention = "3. HIE Outside Image Sharing and Tracking (Informatics)";
    Evidence = "Addresses the communication and data gaps seen in the Harvard EHR case by pulling outside mammograms before appointments.";
    Expected_Benefit = "Cuts the 34.5% callback rate for missing outside records down toward 10% and prevents missed follow-ups.";
    output;
run;

title1 "Table 4. Recommended Evidence-Based Interventions";
proc report data=WORK.interventions nowd;
    column Intervention Evidence Expected_Benefit;
    define Intervention / display "Intervention" style(column)=[width=2.2in fontweight=bold];
    define Evidence / display "Evidence Supporting Recommendation" style(column)=[width=3.0in];
    define Expected_Benefit / display "Expected Benefit" style(column)=[width=2.8in];
run;

title;
footnote;
ods text = "^{style [fontweight=bold fontsize=12pt] 3. Data Infrastructure Recommendations}";
ods text = "First, we should connect our EHR and imaging system to the regional Health Information Exchange (HIE) so prior outside mammograms and reports are pulled automatically 72 hours before a scheduled visit. Second, we should add an automated closed-loop tracking alert in the EHR that tracks every abnormal screening result and alerts the primary care provider and care coordinator if follow-up is not scheduled within 14 days.";

ods text = "^{style [fontweight=bold fontsize=12pt] 4. Measuring Success}";

/* Native SAS dataset and PROC REPORT for Metrics Table */
data WORK.metrics;
    length Metric $50 Why_It_Matters $160 Desired_Direction $110;
    Metric = "1. Rural Breast Cancer Screening Rate";
    Why_It_Matters = "Tracks whether our rural outreach is closing the 8.8% gap and meeting HEDIS quality targets.";
    Desired_Direction = "Increase (from 70.6% to >= 80.0%)";
    output;
    Metric = "2. Screening Callback Rate";
    Why_It_Matters = "Shows whether radiologists have prior films needed to avoid unnecessary repeat imaging and patient anxiety.";
    Desired_Direction = "Decrease (from 34.5% in missing-record group to <= 10.0%)";
    output;
    Metric = "3. Outside Prior Imaging Availability Rate";
    Why_It_Matters = "Measures how well our HIE connection pulls external mammograms into the EHR before the patient's visit.";
    Desired_Direction = "Increase (from 55.6% to >= 95.0%)";
    output;
run;

title1 "Table 5. Key Metrics for Leadership Monitoring";
proc report data=WORK.metrics nowd;
    column Metric Why_It_Matters Desired_Direction;
    define Metric / display "Metric" style(column)=[width=2.2in fontweight=bold];
    define Why_It_Matters / display "Why It Matters" style(column)=[width=3.2in];
    define Desired_Direction / display "Desired Direction" style(column)=[width=2.4in];
run;

title;
footnote;
ods text = "^{style [fontweight=bold fontsize=12pt] 5. Final Recommendation}";
ods text = "We recommend that the Chief Quality Officer invest organizational resources in these three interventions and informatics upgrades. Improving rural screening helps us meet quality benchmarks tied to value-based care payments, pulling outside records saves money by reducing repeat diagnostic scans, and closed-loop result tracking protects patients from delayed diagnoses like the one in the Harvard EHR case.";

/*************************************************************************/
/* PART 5: AI EVALUATION AND APPENDIX                                    */
/*************************************************************************/

title;
footnote;
ods text = "^{style [fontweight=bold fontsize=14pt color=#112244] Part 5: Generative AI Evaluation}";

ods text = "To help draft the initial outline of our executive brief, our team compared Microsoft Copilot, ChatGPT, and Claude. We chose Microsoft Copilot because it works directly inside our school Microsoft 365 tools and gave a clean, structured memo format for hospital leadership. Copilot did well at organizing the main headings and keeping the tone professional for a Chief Quality Officer. However, it was missing all of our actual project data: it did not know our 500-patient sample size, our rural vs. urban rates (70.6% vs. 79.4%), our adjusted odds ratio (0.594), or our 34.5% callback rate for missing outside imaging.";

ods text = "Because of those gaps, we had to check every number and rewrite most of the draft. Copilot also included a generic national screening rate of 72% that did not match our health system's 76.4% rate, and it suggested a generic phone app instead of HIE image sharing and closed-loop tracking tied to the Harvard case study. Overall, the initial AI draft was a useful starting outline, but it was not ready for leadership until our team replaced the generic statements with our verified SAS results and specific health informatics recommendations.";

ods text = "^{style [fontweight=bold fontsize=12pt] Appendix: Prompt Submitted and Unedited Draft Output}";
ods text = "^{style [fontweight=bold] Prompt:} Act as a health informatics consultant preparing an executive brief under 1,000 words for a Chief Quality Officer and Quality Improvement Committee. Cover rural vs. urban breast cancer screening disparities (Sprague et al., 2021), EHR data risks from the Harvard case study, three interventions (at least one informatics), two data infrastructure improvements, three metrics, and a final investment recommendation.";
ods text = "^{style [fontweight=bold] Unedited Draft Output:} EXECUTIVE BRIEFING: BREAST CANCER SCREENING DISPARITIES AND EHR DATA QUALITY. National screening rates are around 72%, and rural patients face barriers like travel time and fewer specialists (Sprague et al., 2021). The Harvard EHR case shows that reporting errors can delay diagnosis and cause lawsuits. Recommended Interventions: 1. Mobile mammography vans for rural clinics. 2. Community health worker outreach and a patient app. 3. Health Information Exchange (HIE) gateway for outside images. Infrastructure: 1. Upgrade HL7/FHIR interfaces to pull outside images. 2. Build a 30-day closed-loop alert engine for abnormal results. Metrics: Rural screening rate (>80%, increase), callback rate (<10%, decrease), and outside record capture (>90%, increase). Final Recommendation: Invest resources to improve screening access and EHR safety.";

/*************************************************************************/
/* CLOSE ODS HTML5                                                       */
/*************************************************************************/

ods html5 close;
ods graphics off;
