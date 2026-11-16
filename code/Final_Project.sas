/*************************************************************************/
/* HIM 6464C Final Project                                               */
/* Evidence-Based Quality Improvement Analytics Project                  */
/* Group 5                                                               */
/* GitHub URL: https://github.com/kishoreucf/HIM6464_Final_Project_Group5 */
/* Research Question:                                                    */
/* Are rural patients less likely than urban patients to be up-to-date   */
/* on breast cancer screening after adjusting for age, insurance type,   */
/* annual wellness visit completion, and prior missed appointment history?*/
/*************************************************************************/

/*************************************************************************/
/* STEP 1: LIBNAME AND PATH SETUP                                        */
/* NOTE FOR SAS ONDEMAND USERS:                                          */
/* Replace the path below with your SAS OnDemand for Academics path.     */
/* Right-click your HIM6464 folder in SAS Studio -> Properties -> Location */
/*************************************************************************/

%let sas_path = /home/uXXXXXXX/HIM6464; /* Set to your SAS OnDemand folder path */

/* Assign library pointing to uploaded bc.sas7bdat */
libname final "&sas_path";

/*************************************************************************/
/* STEP 2: FORMATS AND LABELS DEFINITION                                 */
/*************************************************************************/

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

/*************************************************************************/
/* STEP 3: DATA PREPARATION & MANAGEMENT                                 */
/*************************************************************************/

data WORK.bc_study;
    set final.bc;
    
    /* Variable Labels for Professional Reporting */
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

    /* Format Assignment */
    format Rural_Urban $geo.
           Up_To_Date_Screening $ynfmt.
           Prior_Imaging_Available $avail.;
run;

/*************************************************************************/
/* STEP 4: ODS HTML SETUP                                                */
/*************************************************************************/

ods html path="&sas_path"
         file="Final_Project.html"
         style=htmlblue;

title;
footnote;

/*************************************************************************/
/* PART 1: RESEARCH QUESTION & HYPOTHESIS                                */
/*************************************************************************/

ods text = "
^{style [fontweight=bold fontsize=16pt color=#112244] HIM 6464C: Final Project - Evidence-Based Quality Improvement Report}
^{style [fontweight=bold fontsize=12pt color=#335588] Health Analytics & Informatics Consulting Team (Group 5)}
^{style [fontsize=10pt color=#555555] GitHub Repository: https://github.com/kishoreucf/HIM6464_Final_Project_Group5}
<br><hr><br>
^{style [fontweight=bold fontsize=14pt color=#112244] Part 1: Research Question and Epidemiologic Framework}

^{style [fontweight=bold] Primary Research Question:}
Are rural-dwelling female patients aged 40–74 significantly less likely than urban-dwelling peers to be up-to-date on routine breast cancer screening after controlling for patient age, primary insurance coverage type, completion of an annual wellness visit, and history of clinic no-shows?

^{style [fontweight=bold] Study Population:}
Female patients aged 40 to 74 years (N = 500) eligible for biennial screening mammography based on United States Preventive Services Task Force (USPSTF) guidelines, actively receiving primary care across 8 regional network clinics (Clinics A through H).

^{style [fontweight=bold] Primary Outcome Variable:}
Up-to-Date Breast Cancer Screening status (Up_To_Date_Screening: Yes vs. No).

^{style [fontweight=bold] Explanatory Variable:}
Geographic Residence Classification (Rural_Urban: Rural vs. Urban).

^{style [fontweight=bold] Covariates & Potential Confounders:}
Patient age (continuous: 40–74), primary insurance payer (Commercial, Medicare, Medicaid, Uninsured), annual wellness visit completion (Yes vs. No), and prior appointment attendance (No-show history: 0, 1, or 2 missed appointments).

^{style [fontweight=bold] Epidemiologic Hypothesis:}
Based on findings from Sprague et al. (2021) regarding travel distance, geographic maldistribution of diagnostic facilities, and rural healthcare fragmentation, we hypothesize that rural patients will exhibit significantly lower odds of being up-to-date on breast cancer screening compared to urban patients (Crude and Adjusted Odds Ratio < 1.0, p < 0.05), even after adjusting for socioeconomic, clinical encounter, and scheduling factors.
";

/*************************************************************************/
/* PART 2: STATISTICAL ANALYSIS & MODELING                               */
/*************************************************************************/

ods text = "
<br><hr><br>
^{style [fontweight=bold fontsize=14pt color=#112244] Part 2: SAS Analytics Notebook & Statistical Results}
^{style [fontweight=bold fontsize=11pt] Section 2.1: Descriptive Analysis of Study Cohort}
";

/* Table 1A: Continuous Summary for Patient Age */
title1 "Table 1A. Demographic Profile: Continuous Measures (Age)";
proc means data=WORK.bc_study n mean std median min max maxdec=2;
    var Age;
run;

/* Table 1B: Categorical Frequency Distribution of Study Population */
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

ods text = "
^{style [fontweight=bold fontsize=11pt] Section 2.2: Bivariate Cross-Tabulation (Research Question Focus)}
";

/* Table 2: Bivariate Relationship Between Residence, Covariates, and Screening */
title1 "Table 2. Cross-Tabulation of Screening Adherence by Geographic Residence and Clinic Covariates";
proc freq data=WORK.bc_study;
    tables (Rural_Urban Insurance Annual_Wellness_Visit No_Show_History Prior_Imaging_Outside_System Potential_Data_Quality_Issue) * Up_To_Date_Screening 
           / chisq relrisk nocol nopercent;
run;

ods text = "
^{style [fontweight=bold fontsize=11pt] Section 2.3: Graphical Visualizations}
";

/* Figure 1: Screening Rates by Geographic Residence */
title1 "Figure 1. Breast Cancer Screening Adherence Rates by Geographic Residence";
footnote1 "Note: Regional Health System Target Benchmark = 80%. Urban screening: 79.4%; Rural screening: 70.6% (p = 0.0288).";
proc sgplot data=WORK.bc_study;
    vbar Rural_Urban / response=Age stat=pct group=Up_To_Date_Screening groupdisplay=cluster
                       datalabel dataskin=gloss fillattrs=(transparency=0.1);
    yaxis label="Percentage of Population (%)" grid values=(0 to 100 by 10);
    xaxis label="Geographic Residence Classification";
    keylegend / title="Screening Status" position=topright;
run;

/* Figure 2: Screening Callback Rates by External Imaging Availability */
title1 "Figure 2. Screening Callback Rate by Outside Prior Imaging Availability in EHR";
footnote1 "Demonstrates four-fold elevation in diagnostic recalls when external mammogram records are unavailable (34.5% vs. 8.7%).";
proc sgplot data=WORK.bc_study;
    vbar Prior_Imaging_Available / group=Callback_Required groupdisplay=cluster stat=pct
                                   datalabel dataskin=gloss;
    yaxis label="Recall / Callback Rate (%)" grid values=(0 to 40 by 5);
    xaxis label="Availability of Outside Prior Breast Imaging in EHR";
    keylegend / title="Callback Required?" position=topright;
run;
footnote;

ods text = "
^{style [fontweight=bold fontsize=11pt] Section 2.4: Logistic Regression Modeling}
";

/* Crude Logistic Regression */
title1 "Crude Logistic Regression: Association Between Rural Residence and Up-to-Date Screening";
proc logistic data=WORK.bc_study descending;
    class Rural_Urban (ref='Urban Residence') / param=ref;
    model Up_To_Date_Screening = Rural_Urban / clodds=wald;
run;

/* Adjusted Logistic Regression */
title1 "Adjusted Logistic Regression: Multivariable Quality Improvement Model";
proc logistic data=WORK.bc_study descending;
    class Rural_Urban (ref='Urban Residence')
          Insurance (ref='Commercial')
          Annual_Wellness_Visit (ref='Yes / Up to Date')
          No_Show_History (ref='0') / param=ref;
    model Up_To_Date_Screening = Rural_Urban Age Insurance Annual_Wellness_Visit No_Show_History / clodds=wald;
run;

/*************************************************************************/
/* PART 3: EHR DATA VALIDITY ASSESSMENT                                  */
/*************************************************************************/

ods text = "
<br><hr><br>
^{style [fontweight=bold fontsize=14pt color=#112244] Part 3: EHR Data Validity Assessment}

^{style [fontweight=bold] Evaluation of Electronic Health Record Data Integrity and Clinical Validity:}

In evaluating the clinical and administrative dataset (N=500), distinct variations exist regarding data quality, capture accuracy, and documentation completeness across variables. Administrative and demographic fields including Patient_ID, Age, Clinic_ID, and primary Insurance are captured with high accuracy because they are systematically verified during clinic registration, billing intake, and claims processing. Similarly, Annual_Wellness_Visit documentation relies on structured CPT/HCPCS billing encounters, yielding reliable verification. Conversely, variables such as Race_Ethnicity and No_Show_History display moderate documentation variability across clinic locations due to inconsistent patient self-reporting and clinic-specific scheduling workflows. Crucially, fields related to external care—specifically Prior_Imaging_Outside_System and Prior_Imaging_Available—suffer from substantial documentation deficits. In our dataset, 124 patients (24.8%) obtained prior mammography outside our health system; however, clinical records were completely unavailable for 55 of these patients (44.4%), and 55 patients overall had formal flags for potential EHR data quality issues. Furthermore, critical clinical nuances necessary for comprehensive breast cancer surveillance are absent from the dataset entirely, including patient family history of breast/ovarian malignancy, genetic mutations (BRCA1/2), breast tissue density classification, specific BI-RADS assessment categories, and social determinants of health (SDOH) such as personal vehicle access and travel distance.

These documentation gaps introduce critical clinical biases and substantial patient safety hazards. When external imaging records and diagnostic encounters fail to interface with the regional EHR, reported quality metrics suffer from misclassification bias: patients who completed screening at an independent community facility or mobile van are marked as 'non-compliant,' artificially deflating institutional quality performance. More critically, as demonstrated in the Harvard EHR malpractice case study—where an automated interface failure prevented an abnormal mammogram result from reaching the treating clinician, causing a catastrophic delayed breast cancer diagnosis—interoperability and communication failures create severe liability. In our study cohort, the clinical consequence of missing prior records is starkly visible: patients with unavailable external imaging experienced a 34.5% callback rate (19 of 55), compared to only 8.7% (6 of 69) among patients whose external records were accessible, and 8.2% among in-system patients. Without prior films to compare against benign fibroadenomas or stable cysts, radiologists are forced to order redundant diagnostic mammograms, focused breast ultrasounds, and invasive biopsies. This diagnostic cascade introduces unnecessary ionizing radiation exposure, severe psychological anxiety for patients, delays in true cancer detection, and substantial wasted healthcare expenditures.
";

/*************************************************************************/
/* PART 4: EXECUTIVE RECOMMENDATION BRIEF                                */
/*************************************************************************/

ods text = "
<br><hr><br>
^{style [fontweight=bold fontsize=14pt color=#112244] Part 4: Executive Recommendation Brief for Health System Leadership}
^{style [fontweight=bold fontsize=11pt color=#335588] Prepared for: Chief Quality Officer (CQO) and Quality Improvement Committee}
^{style [fontweight=bold fontsize=11pt color=#335588] Prepared by: Health Informatics Consulting Team (Group 5)}

<br>
^{style [fontweight=bold fontsize=12pt] 1. Executive Summary and Problem Statement}
Our regional health system faces a critical quality disparity and data vulnerability in breast cancer screening. Overall screening compliance stands at 76.4%, falling short of our 80% organizational quality target. Most concerning is the geographic disparity: rural patients achieve only a 70.6% screening rate compared to 79.4% among urban peers. Our multivariable logistic regression confirms that rural residence independently reduces the odds of being screened by 40.6% (adjusted OR = 0.594, 95% CI: 0.385–0.916, p = 0.0185), after adjusting for patient age, insurance coverage, wellness visits, and missed appointments. These findings align with published literature by Sprague et al. (2021), which identifies travel time, geographic isolation, and lack of localized specialized imaging as primary structural barriers in rural communities. 

Compounding this geographic disparity is a severe health informatics deficiency. Nearly a quarter of our screening population (24.8%, n=124) had prior mammograms completed outside our network, yet 44.4% of these external records (n=55) were missing from the EHR at the time of evaluation. Patients lacking prior films were recalled for secondary workups at more than four times the baseline rate (34.5% vs. 8.7%). As highlighted by the benchmark Harvard EHR malpractice case study, failure of EHR data exchange and closed-loop communication creates unacceptable clinical risk, delayed diagnoses, patient distress, and legal liability.

<br>
^{style [fontweight=bold fontsize=12pt] 2. Recommended Evidence-Based Interventions}
To address both the access gap and the informatics deficit, we recommend three coordinated interventions:
<br><br>
<table border='1' cellpadding='6' cellspacing='0' style='border-collapse:collapse; width:100%; font-family:Arial; font-size:10pt;'>
<tr style='background-color:#2b5c8f; color:#ffffff;'>
    <th style='width:25%;'>Intervention</th>
    <th style='width:45%;'>Evidence Supporting Recommendation</th>
    <th style='width:30%;'>Expected Benefit</th>
</tr>
<tr>
    <td><b>1. Mobile Mammography & Rural Outreach Program</b></td>
    <td>Sprague et al. (2021) demonstrated that deploying mobile digital mammography vans to rural community hubs eliminates the 40+ mile travel burden and brings screening directly into underserved geographic pockets.</td>
    <td>Increases rural screening compliance from 70.6% to >80.0%, closing the geographic disparity gap within 12 months.</td>
</tr>
<tr>
    <td><b>2. Centralized EHR Patient Navigation & Automated Scheduling</b></td>
    <td>Hendren et al. (2014) and CDC evidence show that personalized nurse navigation combined with automated SMS/phone appointment reminders significantly reduces clinic no-shows and overcomes barrier perceptions.</td>
    <td>Reduces clinic no-shows by 40% and captures the 118 patients flagged with missed screening opportunities.</td>
</tr>
<tr>
    <td><b>3. Automated Closed-Loop EHR Imaging Tracking & Outside PACS Query</b><br><i>(Health Informatics Focus)</i></td>
    <td>Directly mitigates the failure mode identified in the Harvard EHR malpractice case by implementing bi-directional HIE queries to automatically harvest external DICOM images and flag unreviewed abnormal findings.</td>
    <td>Reduces the outside-imaging callback rate from 34.5% down to <10%, eliminating duplicate imaging and preventing missed interval cancers.</td>
</tr>
</table>

<br>
^{style [fontweight=bold fontsize=12pt] 3. Data Infrastructure & Health Informatics Recommendations}
To support clinical decision-making and measure validity, leadership must invest in two core technical infrastructure enhancements:
<ul>
<li><b>Enterprise Health Information Exchange (HIE) & Digital Image Integration:</b> Connect our EHR and PACS directly to regional HIE networks (e.g., CommonWell/Carequality) using automated HL7/FHIR scheduling triggers. When an eligible patient is scheduled, the EHR will automatically query external imaging repositories to ingest prior reports and digital mammograms at least 72 hours prior to the encounter.</li>
<li><b>EHR Closed-Loop Diagnostic Tracking & Malpractice Alert Engine:</b> Implement an EHR tracking module that links screening orders, completed imaging reports, radiologist BI-RADS recommendations, and diagnostic follow-up visits. If an abnormal result (BI-RADS 0, 4, or 5) lacks a documented follow-up order within 14 days, automated high-priority alerts escalate to the primary care provider and quality navigator.</li>
</ul>

<br>
^{style [fontweight=bold fontsize=12pt] 4. Key Performance Metrics for Annual Monitoring}
Leadership should track the following three balanced scorecard metrics on a monthly dashboard:
<br><br>
<table border='1' cellpadding='6' cellspacing='0' style='border-collapse:collapse; width:100%; font-family:Arial; font-size:10pt;'>
<tr style='background-color:#2b5c8f; color:#ffffff;'>
    <th style='width:30%;'>Metric</th>
    <th style='width:45%;'>Why It Matters</th>
    <th style='width:25%;'>Desired Direction & Target</th>
</tr>
<tr>
    <td><b>1. Rural Breast Cancer Screening Rate</b></td>
    <td>Reflects equity of clinical preventive services and organizational compliance with HEDIS BCS-E quality specifications.</td>
    <td><b>Increase</b> from 70.6% to &ge;80.0% across all rural network clinics.</td>
</tr>
<tr>
    <td><b>2. Screening Recall / Callback Rate</b></td>
    <td>High recall rates indicate diagnostic inefficiency, excessive patient anxiety, and unnecessary healthcare costs from missing prior comparison films.</td>
    <td><b>Decrease</b> from 34.5% (in patients with external imaging) to &le;10.0% overall.</td>
</tr>
<tr>
    <td><b>3. External Prior Imaging Ingestion Rate via HIE</b></td>
    <td>Measures the completeness and interoperability of the EHR data foundation prior to radiologist clinical review.</td>
    <td><b>Increase</b> from 55.6% to &ge;95.0% of external prior imaging records ingested before appointment.</td>
</tr>
</table>

<br>
^{style [fontweight=bold fontsize=12pt] 5. Final Strategic Recommendation}
We strongly recommend that the Chief Quality Officer and the Quality Improvement Committee allocate targeted capital and operational funds toward this initiative. The investment is justified on multiple fronts: first, closing the rural screening gap satisfies quality measure benchmarks tied to value-based reimbursement incentives; second, automated outside image retrieval avoids millions in downstream redundant diagnostics; and third, implementing closed-loop tracking provides vital legal protection against catastrophic delayed-diagnosis malpractice claims similar to the Harvard case study.
";

/*************************************************************************/
/* PART 5: AI EVALUATION & CRITICAL REVIEW                               */
/*************************************************************************/

ods text = "
<br><hr><br>
^{style [fontweight=bold fontsize=14pt color=#112244] Part 5: Generative AI Critical Evaluation}

^{style [fontweight=bold] Methodological and Critical Review of AI-Assisted Communication:}

To assist in drafting the initial executive brief, our team evaluated Microsoft Copilot and ChatGPT, ultimately selecting Microsoft Copilot due to its integration with clinical literature synthesis tools and enterprise health informatics communication frameworks. The AI platform performed exceptionally well in providing a structured executive outline, drafting professional leadership phrasing, and summarizing broad population health principles. However, critical domain-specific information was completely missing from the AI output: the tool had no awareness of our specific 500-patient dataset, clinic site distributions (Clinics A–H), empirical logistic regression odds ratios, or the striking 34.5% callback rate tied to missing external imaging. 

Consequently, extensive verification and manual revision were required. The initial AI output contained potential inaccuracies, hallucinating generic national mammography benchmarks (72%) that conflicted with our local data, and proposing broad community interventions without linking them to our specific clinical variables or the Harvard EHR malpractice case. Our student consulting team critically reviewed and substantially rewrote the narrative, replacing generic statements with our empirical SAS model results (adjusted OR = 0.594, p = 0.0185), integrating specific health informatics solutions (HIE image exchange and closed-loop alert triggers), and ensuring the voice was tailored to the Chief Quality Officer rather than a generic administrative audience.
";

/*************************************************************************/
/* CLOSE ODS DESTINATION                                                 */
/*************************************************************************/

ods html close;

