# HIM 6464C: Epidemiology, Analytics, and Quality Management
## Final Project: Evidence-Based Quality Improvement Analytics Project
**Group:** Group 5  
**GitHub Repository:** [https://github.com/kishoreucf/HIM6464_Final_Project_Group5](https://github.com/kishoreucf/HIM6464_Final_Project_Group5)  
**Term:** Fall 2026  

---

## Overview
Healthcare organizations use electronic health record (EHR) data to track quality measures, find disparities, and guide improvement projects. However, EHR data can have missing records and documentation gaps that affect both quality reports and patient safety. In this project, our team acted as health informatics consultants for a regional health system with eight primary care clinics (Clinics A through H) serving urban and rural patients. We analyzed breast cancer screening data for 500 eligible women aged 40 to 74, reviewed Sprague et al. (2021) and the Harvard EHR safety case, built a SAS ODS HTML analytics notebook, and prepared an executive brief for the Chief Quality Officer.

---

## Part 1: Research Question
> **Are rural female patients aged 40 to 74 less likely than urban female patients to be up-to-date on breast cancer screening after adjusting for age, insurance type, annual wellness visit completion, and missed appointment history?**

* **Population:** Female patients aged 40 to 74 years ($N = 500$) across Clinics A through H.
* **Outcome:** Up-to-date breast cancer screening (`Up_To_Date_Screening`: Yes vs. No).
* **Primary Predictor:** Geographic residence (`Rural_Urban`: Rural vs. Urban).
* **Covariates:** `Age` (40-74), `Insurance` (Commercial, Medicare, Medicaid, Uninsured), `Annual_Wellness_Visit` (Yes vs. No), and `No_Show_History` (0, 1, or 2 missed visits).
* **Hypothesis:** Based on Sprague et al. (2021), rural patients face longer travel distances and fewer local imaging facilities, so we expect rural patients to have lower odds of being up-to-date on screening ($\text{OR} < 1.0, p < 0.05$) before and after adjustment.

---

## Part 2: SAS Analytics Summary

### Study Population (N = 500)
* **Age:** Mean = 57.85 years (SD = 10.43, Median = 59.00, Range = 40 to 74).
* **Residence:** 330 Urban (66.0%) and 170 Rural (34.0%).
* **Overall Screening Rate:** 76.4% (382 of 500), below the 80.0% target.
* **Urban vs. Rural Screening:** Urban = **79.39%** (262/330); Rural = **70.59%** (120/170) (Chi-square $p = 0.0280$).

### Graphical Visualizations
* **Figure 1:** [Figure1_Screening_by_Residence.png](file:///f:/Projects/HIM6464_Final_Project_Group5/output/Figure1_Screening_by_Residence.png)
* **Figure 2:** [Figure2_Callback_by_Prior_Imaging.png](file:///f:/Projects/HIM6464_Final_Project_Group5/output/Figure2_Callback_by_Prior_Imaging.png)

### Logistic Regression Results
* **Crude Model (Rural vs. Urban [ref]):**  
  Crude OR = **0.623** (95% CI: 0.408 to 0.952, Wald $p = 0.0287$). Rural patients had 37.7% lower odds of being up-to-date on screening.
* **Adjusted Model (Controlling for Age, Insurance, Annual Wellness Visit, No-Show History):**
  * **Rural vs. Urban (ref):** Adjusted OR = **0.594** (95% CI: 0.385 to 0.916, $p = 0.0185$). Rural patients had 40.6% lower odds of screening.
  * **Annual Wellness Visit (No vs. Yes [ref]):** Adjusted OR = **0.641** (95% CI: 0.412 to 0.998, $p = 0.0490$).
  * **No-Show History (2 missed visits vs. 0 [ref]):** Adjusted OR = **0.518** (95% CI: 0.297 to 0.902, $p = 0.0200$).
  * **Insurance (Medicaid vs. Commercial [ref]):** Adjusted OR = 0.576 ($p = 0.0521$).
  * **Age (per year):** Adjusted OR = 0.995 ($p = 0.6247$).

---

## Part 3: EHR Data Validity Assessment
In this dataset ($N = 500$), administrative and billing fields like `Patient_ID`, `Age`, `Clinic_ID`, `Insurance`, and `Annual_Wellness_Visit` are usually accurate because they are checked during registration and tied to billing claims. Other fields, such as `Race_Ethnicity` and `No_Show_History`, can be less consistent because they depend on how front-desk staff record patient responses or clinic scheduling rules. The biggest data quality problem is in the outside imaging fields (`Prior_Imaging_Outside_System` and `Prior_Imaging_Available`). Out of 124 patients (24.8%) who had a prior mammogram outside our health system, 55 patients (44.4%) did not have those records available in our EHR, and 55 patients overall were flagged for a potential data quality issue. The dataset is also missing important clinical details for breast cancer screening, such as family history, BRCA genetic risk, breast tissue density, specific BI-RADS scores, and social factors like transportation access or travel distance.

Missing external records and incomplete follow-up data create serious bias and patient safety risks. When outside mammograms are not recorded in our EHR, patients who actually got screened elsewhere are counted as overdue, which makes our quality reports look worse than they are. Missing prior films also hurt patient care directly: in our data, patients whose outside imaging was unavailable had a **34.5% callback rate** (19 of 55), compared to **8.7%** (6 of 69) when outside records were available and **8.2%** for in-system patients. Without old films to compare against, radiologists have to call patients back for repeat mammograms, ultrasounds, or biopsies. This leads to extra healthcare costs, patient anxiety, and unnecessary radiation. The Harvard EHR case study shows how dangerous communication and system errors can be: an automated EHR reporting error kept an abnormal mammogram from reaching the provider, delaying cancer care and leading to a lawsuit. Overall, while our findings clearly show a rural screening gap, incomplete outside records mean our EHR reports do not tell the whole story until data sharing improves.

---

## Part 4 & Part 5 Deliverables
* **Executive Briefing (CQO):** [Executive_Briefing_CQO.md](file:///f:/Projects/HIM6464_Final_Project_Group5/final_report/Executive_Briefing_CQO.md)
* **AI Evaluation & Appendix:** [Part5_AI_Evaluation_and_Appendix.md](file:///f:/Projects/HIM6464_Final_Project_Group5/final_report/Part5_AI_Evaluation_and_Appendix.md)
* **SAS ODS HTML Report:** [Final_Project.html](file:///f:/Projects/HIM6464_Final_Project_Group5/output/Final_Project.html)
