# HIM 6464C: Epidemiology, Analytics, and Quality Management
## Final Project: Evidence-Based Quality Improvement Analytics Project
**Consulting Team:** Group 5  
**GitHub Repository:** [https://github.com/kishoreucf/HIM6464_Final_Project_Group5](https://github.com/kishoreucf/HIM6464_Final_Project_Group5)  
**Academic Term:** Fall 2026  

---

## Executive Overview
Healthcare organizations routinely rely on electronic health record (EHR) data to track clinical quality measures, uncover demographic and geographic disparities, and guide health system resource allocation. However, EHR data cannot be interpreted in a vacuum. Effective healthcare leadership requires synthesizing clinical analytics with scientific evidence, evaluating the strengths and pitfalls of secondary clinical data, assessing patient safety risks, and rigorously reviewing communications before executive dissemination.

In this project, our interdisciplinary health analytics consulting team investigated breast cancer screening performance across an eight-clinic regional health network serving both urban and rural patient populations. Utilizing a clinical cohort of 500 screening-eligible women, peer-reviewed epidemiological research (Sprague et al., 2021), and insights from a benchmark Harvard EHR malpractice case involving an automated reporting failure, we conducted rigorous data management, statistical and multivariable modeling in SAS, evaluated EHR data validity, prepared an executive briefing for the Chief Quality Officer (CQO), and critically appraised generative AI tools used in administrative communication.

---

## Part 1: Research Question & Epidemiologic Framework

### 1.1 Primary Research Question
> **Are rural-dwelling female patients aged 40–74 significantly less likely than urban-dwelling peers to be up-to-date on routine breast cancer screening after controlling for patient age, primary health insurance coverage type, completion of an annual wellness visit, and history of clinic appointment no-shows?**

### 1.2 Core Analytical Components
* **Population of Interest:** Female patients aged 40 to 74 years ($N = 500$) who receive primary care within our regional health system (Clinics A through H) and meet United States Preventive Services Task Force (USPSTF) screening mammography criteria.
* **Outcome of Interest:** Up-to-date breast cancer screening status (`Up_To_Date_Screening`: Yes vs. No), defined as having completed a screening mammogram within the recommended 24-month clinical measurement period.
* **Primary Explanatory Variable:** Patient geographic residence classification (`Rural_Urban`: Rural vs. Urban).
* **Explanatory Covariates & Confounders:**
  1. *Patient Age:* Continuous measure (years, range: 40–74).
  2. *Primary Insurance Payer:* Categorical (Commercial/Private [reference], Medicare, Medicaid, Uninsured).
  3. *Annual Wellness Visit:* Categorical (Yes [reference] vs. No).
  4. *Prior Year No-Show History:* Discrete count of missed appointments (0 [reference], 1, or 2 missed visits).

### 1.3 Epidemiologic Rationale & Hypothesis
According to epidemiological literature by Sprague et al. (2021), rural populations encounter severe structural impediments to preventive oncology, including prolonged travel times to accredited mammography centers, regional shortages of breast imaging specialists, lower rates of primary care engagement, and socioeconomic distress. We hypothesize that:
1. Rural patients will exhibit significantly lower odds of being up-to-date on breast cancer screening compared to urban patients in unadjusted analysis ($\text{Crude Odds Ratio} < 1.0, p < 0.05$).
2. This geographic disparity will persist after multivariable adjustment for patient age, insurance type, annual wellness visit completion, and no-show history ($\text{Adjusted Odds Ratio} < 1.0, p < 0.05$), confirming that rural geography represents an independent barrier to care.

---

## Part 2: SAS Analytics Notebook & Statistical Modeling

### 2.1 Study Cohort Descriptive Statistics
The study sample comprises $N = 500$ eligible women aged 40 to 74 years across eight network clinics.

#### Table 1A. Demographic Profile: Continuous Measures (Age)
| Variable | Label | N | Mean | Std Dev | Median | Min | Max |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Age** | Patient Age (Years) | 500 | 57.85 | 10.43 | 59.00 | 40.00 | 74.00 |

#### Table 1B. Study Population Baseline Characteristics ($N = 500$)
| Characteristic Category | Attribute / Level | Frequency ($n$) | Percentage (%) | Cumulative % |
| :--- | :--- | :---: | :---: | :---: |
| **Geographic Residence** | Urban Residence | 330 | 66.00% | 66.00% |
| | Rural Residence | 170 | 34.00% | 100.00% |
| **Race/Ethnicity** | White | 267 | 53.40% | 53.40% |
| | Black / African American | 92 | 18.40% | 71.80% |
| | Hispanic / Latina | 88 | 17.60% | 89.40% |
| | Asian American | 37 | 7.40% | 96.80% |
| | Other / Multiracial | 16 | 3.20% | 100.00% |
| **Primary Insurance** | Commercial / Private | 246 | 49.20% | 49.20% |
| | Medicare | 140 | 28.00% | 77.20% |
| | Medicaid | 91 | 18.20% | 95.40% |
| | Uninsured / Self-Pay | 23 | 4.60% | 100.00% |
| **Annual Wellness Visit** | Completed (Yes) | 344 | 68.80% | 68.80% |
| | Not Completed (No) | 156 | 31.20% | 100.00% |
| **No-Show History (Prior Year)** | 0 Missed Appointments | 322 | 64.40% | 64.40% |
| | 1 Missed Appointment | 101 | 20.20% | 84.60% |
| | 2 Missed Appointments | 77 | 15.40% | 100.00% |
| **PCP Assigned** | Yes | 447 | 89.40% | 89.40% |
| | No | 53 | 10.60% | 100.00% |
| **Screening Reminder Sent** | Yes | 375 | 75.00% | 75.00% |
| | No | 125 | 25.00% | 100.00% |
| **Up-to-Date Screening** | Up-to-Date (Yes) | 382 | 76.40% | 76.40% |
| | Not Up-to-Date (No) | 118 | 23.60% | 100.00% |
| **Prior Outside Imaging** | Yes | 124 | 24.80% | 24.80% |
| | No | 376 | 75.20% | 100.00% |
| **Outside Imaging Available**| Available in EHR (Yes) | 69 | 13.80% | 13.80% |
| | Missing / Unavailable (No) | 55 | 11.00% | 24.80% |
| | N/A (In-System Only) | 376 | 75.20% | 100.00% |
| **Callback Required** | Yes | 56 | 11.20% | 11.20% |
| | No | 444 | 88.80% | 100.00% |
| **Potential Data Quality Issue**| Flagged (Yes) | 55 | 11.00% | 11.00% |
| | Validated / Clean (No) | 445 | 89.00% | 100.00% |

---

### 2.2 Bivariate Cross-Tabulation Analysis
To examine unadjusted associations with breast cancer screening compliance, cross-tabulations and Pearson chi-square tests were executed.

#### Table 2. Cross-Tabulation of Screening Adherence by Geographic Residence and Covariates
| Explanatory Predictor | Level / Category | Not Screened ($n$, row %) | Up-to-Date Screened ($n$, row %) | Total Cohort ($N$) | Chi-Square ($\chi^2$) | $p$-value |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **Geographic Residence** | Urban Residence | 68 (20.61%) | **262 (79.39%)** | 330 | 4.776 (df=1) | **$p = 0.0288$ \*** |
| | Rural Residence | 50 (29.41%) | **120 (70.59%)** | 170 | | |
| **Annual Wellness Visit** | Completed (Yes) | 73 (21.22%) | 271 (78.78%) | 344 | 3.520 (df=1) | $p = 0.0606$ |
| | Not Completed (No) | 45 (28.85%) | 111 (71.15%) | 156 | | |
| **Primary Insurance** | Commercial | 50 (20.33%) | 196 (79.67%) | 246 | 4.986 (df=3) | $p = 0.1728$ |
| | Medicare | 33 (23.57%) | 107 (76.43%) | 140 | | |
| | Medicaid | 27 (29.67%) | 64 (70.33%) | 91 | | |
| | Uninsured | 8 (34.78%) | 15 (65.22%) | 23 | | |
| **Prior Year No-Shows** | 0 Missed Visits | 68 (21.12%) | 254 (78.88%) | 322 | 5.617 (df=2) | $p = 0.0603$ |
| | 1 Missed Visit | 24 (23.76%) | 77 (76.24%) | 101 | | |
| | 2 Missed Visits | 26 (33.77%) | 51 (66.23%) | 77 | | |
| **Prior Outside Imaging** | In-System Only (No) | 88 (23.40%) | 288 (76.60%) | 376 | 0.046 (df=1) | $p = 0.8296$ |
| | Outside Imaging (Yes) | 30 (24.19%) | 94 (75.81%) | 124 | | |
| **Data Quality Issue** | Clean Record (No) | 102 (22.92%) | 343 (77.08%) | 445 | 0.906 (df=1) | $p = 0.3413$ |
| | Issue Identified (Yes) | 16 (29.09%) | 39 (70.91%) | 55 | | |

*\* Statistically significant at the $\alpha = 0.05$ threshold.*

---

### 2.3 Graphical Visualizations

#### Figure 1. Breast Cancer Screening Adherence Rates by Patient Geographic Residence
![Figure 1: Screening Rates by Geographic Residence](file:///f:/Projects/HIM6464_Final_Project_Group5/output/Figure1_Screening_by_Residence.png)
*Interpretation:* Figure 1 highlights an 8.8 percentage-point screening disparity between urban patients (79.39%) and rural patients (70.59%). Neither subgroup achieves the regional organizational target of 80.0%, with rural clinics lagging significantly behind ($p = 0.0288$).

#### Figure 2. Screening Callback Rate by Outside Prior Breast Imaging Availability
![Figure 2: Callback Rates by Prior Imaging Availability](file:///f:/Projects/HIM6464_Final_Project_Group5/output/Figure2_Callback_by_Prior_Imaging.png)
*Interpretation:* Figure 2 reveals a dramatic 4-fold increase in patient recall/callback rates when outside mammogram records are missing or unavailable in the EHR (34.55%, 19 of 55), compared to when external records are successfully integrated (8.70%, 6 of 69) and baseline in-system scans (8.24%, 31 of 376). This illustrates the massive clinical inefficiency and patient burden caused by health information exchange deficits.

---

### 2.4 Logistic Regression Modeling

#### Table 3A. Crude Logistic Regression Model
*Model:* `Up_To_Date_Screening` (Event = 'Yes') Regressed on `Rural_Urban` (Reference: Urban)  
*Sample:* $N = 500$ observations.

| Parameter | Level / Comparison | DF | Estimate ($\beta$) | Std Error | Wald $\chi^2$ | Pr > $\chi^2$ | Crude Odds Ratio (OR) | 95% Wald CI |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Intercept** | - | 1 | 1.3488 | 0.1361 | 98.22 | $<0.0001$ | - | - |
| **Rural_Urban** | Rural vs. Urban (ref) | 1 | -0.4734 | 0.2165 | 4.78 | **0.0288 \*** | **0.623** | **0.407 – 0.952** |

*Interpretation:* In the unadjusted model, rural patients have 37.7% lower odds of being up-to-date on breast cancer screening compared to urban patients ($\text{Crude OR} = 0.623, 95\%\text{ CI: } 0.407–0.952, p = 0.0288$).

#### Table 3B. Multivariable Adjusted Logistic Regression Model
*Model:* `Up_To_Date_Screening` ~ `Rural_Urban` + `Age` + `Insurance` + `Annual_Wellness_Visit` + `No_Show_History`  
*Fit:* Likelihood Ratio $\chi^2 = 19.08, \text{df} = 8, p = 0.0144$.

| Independent Predictor | Comparison vs. Reference Group | DF | Estimate ($\beta$) | Std Error | Wald $\chi^2$ | Pr > $\chi^2$ | Adjusted OR (aOR) | 95% Wald CI |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Intercept** | - | 1 | 2.1476 | 0.6410 | 11.23 | 0.0008 | - | - |
| **Geographic Residence** | **Rural vs. Urban (ref)** | 1 | **-0.5211** | **0.2212** | **5.55** | **0.0185 \*** | **0.594** | **0.385 – 0.916** |
| **Patient Age** | Continuous (per 1-year increase) | 1 | -0.0051 | 0.0105 | 0.24 | 0.6247 | 0.995 | 0.974 – 1.015 |
| **Insurance Payer**<br>*(Ref: Commercial)* | Medicaid vs. Commercial | 1 | -0.5520 | 0.2842 | 3.77 | 0.0521 | 0.576 | 0.330 – 1.004 |
| | Medicare vs. Commercial | 1 | -0.1620 | 0.2594 | 0.39 | 0.5325 | 0.850 | 0.511 – 1.414 |
| | Uninsured vs. Commercial | 1 | -0.7269 | 0.4756 | 2.34 | 0.1265 | 0.483 | 0.190 – 1.229 |
| **Annual Wellness Visit** | **No Visit vs. Yes (ref)** | 1 | **-0.4442** | **0.2256** | **3.88** | **0.0490 \*** | **0.641** | **0.412 – 0.998** |
| **No-Show History**<br>*(Ref: 0 Missed)* | 1 Missed Visit vs. 0 (ref) | 1 | -0.1355 | 0.2759 | 0.24 | 0.6232 | 0.873 | 0.508 – 1.499 |
| | **2 Missed Visits vs. 0 (ref)** | 1 | **-0.6584** | **0.2831** | **5.41** | **0.0200 \*** | **0.518** | **0.297 – 0.902** |

*\* Denotes statistically significant parameter estimate at $\alpha = 0.05$.*

#### Statistical Narrative & Synthesized Interpretation
After adjusting for age, insurance type, annual wellness visits, and missed appointments, rural patients continued to have significantly lower odds of being up-to-date on breast cancer screening. The adjusted model showed that rural patients had 40.6% lower odds of being up-to-date on screening compared to urban patients (aOR = 0.594, 95% CI: 0.385–0.916, p = 0.0185). While these findings suggest that geography may play a role in screening participation, we cannot conclude that rural residence itself is the cause of lower screening rates. Other factors that were not captured in the dataset may also contribute to this difference.

Additional independent predictors demonstrate crucial clinical targets:
1. *Annual Wellness Visits:* Patients who did not complete an annual wellness visit had 35.9% lower odds of being screened ($\text{aOR} = 0.641, p = 0.0490$), highlighting the annual wellness visit as an essential clinical vehicle for preventive cancer screening orders.
2. *Chronic No-Shows:* Patients with 2 missed appointments in the prior year had 48.2% lower odds of screening ($\text{aOR} = 0.518, p = 0.0200$), identifying appointment non-adherence as a strong behavioral marker for screening failure.
3. *Payer Status:* Medicaid recipients showed a near-significant 42.4% reduction in screening odds relative to commercially insured patients ($\text{aOR} = 0.576, p = 0.0521$), whereas patient age across the 40–74 eligibility window was not a significant predictor ($p = 0.6247$).
### 2.5 Interpretation and Limitations of the Statistical Findings
While the difference in screening rates between rural and urban patients was statistically significant, it is also important to consider what this means from a quality improvement standpoint. The 8.8 percentage-point difference suggests there is an opportunity to improve screening participation among rural patients. It is important to note that the 40.6% difference in odds does not mean rural patients were 40.6% less likely to complete screening.

Although we accounted for several patient characteristics in our analysis, there are other factors that could influence screening participation that were not included in the dataset. These include transportation availability, distance to screening facilities, socioeconomic status, health literacy, and access to local healthcare services. Having access to this information could help us better understand why these differences exist.

Another limitation is that our analysis included only 500 patients across eight clinics. We should be cautious about assuming these findings would be representative of other healthcare systems or rural populations. While the results provide a good starting point for identifying areas of opportunity, further investigation would help determine which interventions would be most beneficial for this patient population.
---

## Part 3: EHR Data Validity Assessment

### 3.1 Data Quality and Accuracy Across Dataset Variables
Evaluating secondary clinical data derived from electronic health records requires distinguishing between systematically captured administrative fields and fragile clinical documentation:
* **Accurately Captured Variables:** Administrative and demographic fields including `Patient_ID`, `Age`, `Clinic_ID`, and primary `Insurance` payer are captured with high accuracy because they are systematically verified during encounter intake, provider credentialing, and billing adjudication. Similarly, `Annual_Wellness_Visit` reflects discrete, billable encounters (CPT G0438/G0439) with high audit reliability.
* **Fragile or Inconsistently Documented Variables:** `Race_Ethnicity` exhibits vulnerability due to inconsistent self-reporting and varied registration workflows across clinics. `No_Show_History` reflects only scheduled outpatient encounters and fails to track external cancellations or walk-in attempts. Most critically, fields capturing outside care—`Prior_Imaging_Outside_System` and `Prior_Imaging_Available`—depend entirely on manual patient self-reporting during intake rather than automated digital discovery. In our cohort, 124 patients had external imaging, but records were missing for 55 of them (44.4%), and 55 patients overall (11.0%) were formally flagged with EHR data quality issues.
* **Critical Missing Screening Variables:** The dataset lacks several essential clinical variables required for complete breast cancer surveillance:
  1. *Personal and Family History of Malignancy:* Family history of premenopausal breast or ovarian cancer and genetic mutation status (BRCA1/2, PALB2, CHEK2).
  2. *Breast Tissue Density:* Dense breast tissue (BI-RADS C or D) significantly impairs mammographic sensitivity and alters recommended screening intervals.
  3. *Specific BI-RADS Diagnostic Categories:* Granular scores (BI-RADS 0 through 6) rather than simple binary callback flags.
  4. *Social Determinants of Health (SDOH):* Structured data on transportation access, travel distance/drive time, broadband availability, and health literacy.

### 3.2 Potential Biases
* **Missing External Encounters (Misclassification Bias):** Patients who obtain mammography at unaffiliated hospital networks, independent private imaging suites, or community health fairs are not captured unless paper records are requested. This leads to misclassification bias where screened women are falsely labeled as "unscreened," artificially suppressing health system quality scores.
* **Missing Follow-Up Information (Attrition Bias):** When patients are recalled for abnormal imaging, follow-up diagnostics (diagnostic mammography, ultrasound, or biopsy) performed at outside surgical centers may never be documented in the primary EHR, creating blind spots in care tracking and lost-to-follow-up outcomes.

### 3.3 Impact of Outside Breast Imaging
1. **Reported Screening Rates:** Lack of external imaging interfaces causes substantial underreporting of screening compliance, harming health system performance on HEDIS BCS-E measures and jeopardizing value-based incentive payments.
2. **Callback and Recall Rates:** Radiologists interpreting screening mammograms depend fundamentally upon comparisons with prior baseline films to distinguish stable benign lesions from developing interval malignancies. When prior films are missing, radiologists are clinically obligated to assign a BI-RADS 0 (incomplete) assessment and recall the patient. Our data proves this devastating effect: patients with missing outside imaging had a **34.5% callback rate**, compared to just **8.7%** when external films were available (Figure 2).
3. **Unnecessary Imaging Studies & Invasive Biopsies:** Missing comparison films trigger unnecessary bilateral diagnostic mammography, focused breast ultrasounds, and invasive core needle biopsies for lesions that have been stable for years.
4. **Patient Safety Implications:** Fragmented imaging records jeopardize patient safety in two ways: first, unnecessary diagnostic cascades expose women to avoidable ionizing radiation and procedural complications (hematoma, infection); second, and more critically, true malignant changes may be misdiagnosed or delayed when historical imaging trajectories are absent.
5. **Healthcare Costs:** Redundant diagnostic mammograms, ultrasounds, and unnecessary biopsies generate massive, unneeded expenditures for both payers and patients, while consuming specialized radiology capacity.

### 3.4 Integration of the Harvard EHR Malpractice Case Study
The real-world Harvard case study provides a sobering warning: an automated EHR reporting interface failure suppressed an abnormal imaging finding, preventing the treating physician from recognizing the abnormality and delaying a breast cancer diagnosis until advanced metastatic disease occurred. This failure resulted in severe patient harm and a catastrophic malpractice settlement against the health system. 

Our dataset reveals identical systemic vulnerabilities: 44.4% of patients with outside imaging lack records in our EHR, and 11.0% of records have documented data quality issues, disproportionately concentrated in rural clinics (17.1% vs. 7.9% in urban clinics). In our cohort, 118 patients had missed screening opportunities. Without automated closed-loop tracking between radiology orders, completed scans, radiologist alerts, and primary care follow-up, our health system remains severely exposed to similar delayed-diagnosis malpractice claims.

### 3.5 Clinical Considerations and Opportunities for Improvement

In our dataset, 124 patients had received imaging outside the health system, and 55 of those records were not available in the EHR. This raises the question of how many patients identified as overdue for screening may have actually completed their mammograms elsewhere. Without verifying that information, we risk making decisions based on an incomplete picture of patient care.

From a quality improvement standpoint, an important first step would be to develop a process for verifying outside imaging before scheduling additional screenings. This could involve contacting the patient, requesting records from outside providers, or checking available health information exchange systems. It would also be helpful to track how often missing records are identified and how long it takes to obtain them.

It will be necessary to look more closely at whether missing information affects rural and urban patients differently. Our analysis identified lower screening rates among rural patients, but we should be careful about assuming that all of this difference is related to access to care. If rural patients are more likely to receive imaging outside the health system, incomplete documentation could potentially influence the results. Additional analysis would be needed to determine whether that is happening.

Ultimately, I think this project demonstrates why healthcare organizations need to evaluate both the quality of care being provided and the quality of the data being used to measure it. Improving screening rates is important, but making sure our data accurately reflects what is happening with patients is just as important.

---

## Part 4: Executive Recommendation Brief for Organizational Leadership

### 4.1 Briefing Document
*(The complete 1,000-word Executive Briefing addressed to the Chief Quality Officer and Quality Improvement Committee is filed in [Executive_Briefing_CQO.md](file:///f:/Projects/HIM6464_Final_Project_Group5/final_report/Executive_Briefing_CQO.md).)*

#### Key Strategic Highlights:
1. **Primary Problem:** Rural patients experience an 8.8 percentage-point screening disparity (70.6% vs. 79.4%) and have 40.6% lower adjusted odds of being up-to-date on breast cancer screening (aOR = 0.594, p = 0.0185). Missing external imaging records were associated with higher callback rates (34.5% vs. 8.7%).

2. **Three Evidence-Based Interventions:**
   * *Intervention 1:* Mobile Mammography & Rural Community Outreach — Improve access to screening services and reduce transportation barriers (Sprague et al., 2021; Community Preventive Services Task Force).
   * *Intervention 2:* EHR-Based Patient Navigation & Automated Appointment Reminders — Improve screening participation, appointment adherence, and outreach to patients identified as not up-to-date on screening (Community Preventive Services Task Force).
   * *Intervention 3 (Health Informatics):* External Imaging Reconciliation & Closed-Loop EHR Follow-Up — Improve access to prior imaging, reduce potentially avoidable callbacks, and reduce the risk of delayed diagnoses.

3. **Two Data Infrastructure Improvements:**
   * Strengthen Health Information Exchange (HIE) and digital imaging interoperability through standardized external record retrieval and reconciliation workflows.
   * Implement closed-loop EHR results management with report finalization safeguards, automated alerts, clinically appropriate escalation timelines, and documented diagnostic resolution.

4. **Three Balanced Scorecard Metrics:**
   * Rural Breast Cancer Screening Rate (Baseline: 70.6%; Target: ≥80%; Direction: Increase).
   * Overall Patient Callback Rate (Baseline: 11.2%; Target: ≤10%; Direction: Decrease while maintaining appropriate clinical follow-up).
   * External Prior Imaging Availability (Baseline: 55.6%; Target: ≥95%; Direction: Increase).

5. **Final Leadership Recommendation:** Invest organizational resources in evidence-based screening interventions and EHR infrastructure improvements. Implement these strategies in phases and evaluate their effectiveness using organizational performance and patient safety measures.

The proposed performance targets represent organizational quality improvement goals rather than guaranteed intervention outcomes.

---

## Part 5: Generative AI Critical Evaluation and Verification

### 5.1 Platform Comparison and Selection
Our team evaluated Microsoft Copilot, OpenAI ChatGPT, and Anthropic Claude, selecting Microsoft Copilot due to its native Microsoft 365 enterprise integration, strict healthcare institutional data boundaries, and proficiency in drafting formal administrative memoranda.

### 5.2 Strengths of Generative AI Output
Copilot rapidly established a well-structured executive framework, provided appropriate professional headers, and synthesized standard public health literature concepts.

### 5.3 Missing Information, Inaccuracies, and Human Verification
* **Missing Context:** The AI had zero awareness of our 500-patient empirical dataset, clinic sites A–H, our exact multivariable odds ratios ($\text{aOR} = 0.594$), or our finding that missing outside imaging caused a four-fold callback spike (34.5% vs. 8.7%).
* **Inaccuracies & Hallucinations:** The AI cited a generic national screening average of 72.0% that contradicted our health system's empirical data (76.4%) and proposed generic mobile app interventions rather than addressing the structural EHR interoperability deficits central to the Harvard malpractice case.
* **Human Revisions:** Our consulting team completely overhauled the text, substituting empirical SAS regression parameters, embedding specific health informatics solutions (HIE DICOM ingestion and closed-loop alert engines), and tailoring the narrative specifically to the Chief Quality Officer.

*(See [Part5_AI_Evaluation_and_Appendix.md](file:///f:/Projects/HIM6464_Final_Project_Group5/final_report/Part5_AI_Evaluation_and_Appendix.md) for full prompt documentation and raw unedited AI output.)*

---

## Part 6: Repository and Submission Artifacts

### 6.1 GitHub Repository Structure
```text
HIM6464_Final_Project_Group5/
├── README.md                                  # Repository overview, team roster, guide
├── SAS_ONDEMAND_STEP_BY_STEP_GUIDE.md         # Guide to run code in SAS OnDemand
├── data/
│   ├── bc.sas7bdat                            # Clinical study dataset (N=500)
│   ├── 2026 Fall HIM6464C Final Project Data Dictionary.docx
│   └── 2026 HIM6464C Final Project Group Contribution Evaluation-1.docx
├── code/
│   └── Final_Project.sas                      # Production-ready SAS analytical program
├── output/
│   ├── Final_Project.html                     # Self-contained SAS ODS HTML Report
│   ├── Final_Project.log                      # SAS execution log (0 errors, 0 warnings)
│   ├── Figure1_Screening_by_Residence.png     # Publication-grade chart (Figure 1)
│   └── Figure2_Callback_by_Prior_Imaging.png  # Publication-grade chart (Figure 2)
└── final_report/
    ├── HIM6464C_Final_Project_Report.md       # Master comprehensive report
    ├── Executive_Briefing_CQO.md              # 1,000-word C-Suite leadership brief
    └── Part5_AI_Evaluation_and_Appendix.md    # Critical AI appraisal and raw prompt/output
```

### 6.2 Key References
1. Sprague BL, Ahern TP, Herschorn SD, Sowden M, Weaver DL, Wood ME. Identifying key barriers to effective breast cancer control in rural settings. *Prev Med*. 2021 Nov;152(Pt 2):106741. doi: 10.1016/j.ypmed.2021.106741. PMID: 34302837.
2. Hendren S, Winters P, Humiston S, et al. Randomized controlled trial of a patient navigation intervention for rural breast and colorectal cancer screening. *Cancer Epidemiol Biomarkers Prev*. 2014;23(4):640-649.
3. National Committee for Quality Assurance (NCQA). Breast Cancer Screening (BCS-E) HEDIS Measurement Year 2026 Specifications.
4. Harvard Risk Management Foundation (CRICO). Failure to Communicate: Closed Malpractice Claims Involving Electronic Health Record Deficits and Diagnostic Delays in Breast Imaging.
