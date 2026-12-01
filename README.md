# HIM6464 Final Project - Group 5
## Evidence-Based Quality Improvement Analytics Project
**Course:** HIM 6464C - Epidemiology, Analytics, and Quality Management  
**Term:** Fall Semester 2026  
**GitHub Repository:** [https://github.com/kishoreucf/HIM6464_Final_Project_Group5](https://github.com/kishoreucf/HIM6464_Final_Project_Group5)  

---

## 1. Consulting Team Members & Roles (Group 5)
* **Team Lead & Lead SAS Programmer:** Analytical modeling, SAS macro programming, regression analysis, ODS HTML notebook generation.
* **Health Informatics Specialist:** EHR data validity assessment, data dictionary mapping, HIE and PACS workflow architecture.
* **Quality Improvement Consultant:** Literature review (Sprague et al., 2021), Harvard malpractice case analysis, executive recommendation briefing for leadership.
* **Peer Reviewer & AI Evaluator:** Generative AI critical evaluation, verification of statistical outputs, repository version control management.

---

## 2. Project Overview & Background
Healthcare systems frequently utilize electronic health record (EHR) data to evaluate quality measures, track screening adherence, and detect health disparities. However, secondary EHR data often suffers from missing external records, documentation gaps, and interoperability breakdowns. 

Acting as health analytics consultants for a regional health system comprising eight primary care clinics (Clinics A through H), Group 5 evaluated breast cancer screening adherence among 500 screening-eligible women aged 40–74. Following concerns regarding an automated reporting error that caused a delayed cancer diagnosis and malpractice suit at a Harvard-affiliated health system, our team analyzed screening disparities between rural and urban patients, assessed EHR data validity, and developed an evidence-based executive strategy for the Chief Quality Officer (CQO) and Quality Improvement Committee.

---

## 3. Primary Research Question & Hypothesis
* **Primary Research Question:**  
  *Are rural-dwelling female patients aged 40–74 significantly less likely than urban-dwelling peers to be up-to-date on routine breast cancer screening after controlling for patient age, primary health insurance coverage type, completion of an annual wellness visit, and history of clinic appointment no-shows?*
* **Study Population:** Female patients aged 40–74 ($N = 500$) eligible for biennial screening mammography under USPSTF guidelines across Clinics A–H.
* **Outcome Variable:** Current with recommended breast cancer screening (`Up_To_Date_Screening`: Yes vs. No).
* **Primary Predictor:** Patient geographic residence (`Rural_Urban`: Rural vs. Urban).
* **Epidemiologic Hypothesis:** Grounded in peer-reviewed findings by Sprague et al. (2021), we hypothesized that rural patients would demonstrate significantly lower screening compliance due to travel burdens and specialist shortages, persisting as an independent disparity after multivariable adjustment ($\text{Adjusted Odds Ratio} < 1.0, p < 0.05$).

---

## 4. Key Analytic Findings

1. **Overall Screening Performance:** Breast cancer screening adherence was 76.4% (382 of 500 patients), falling below the organizational quality benchmark of 80.0%.

2. **Screening Disparity:** Urban patients achieved a screening rate of 79.4%, compared with 70.6% among rural patients, representing a statistically significant 8.8 percentage-point disparity (`p = 0.0288`).

3. **Crude Logistic Regression:** Rural residence was associated with 37.7% lower odds of being up-to-date on breast cancer screening (`Crude OR = 0.623, 95% CI: 0.407–0.952, p = 0.0288`).

4. **Multivariable Adjusted Logistic Regression:** After controlling for age, insurance type, annual wellness visits, and missed appointments, rural residence remained associated with **40.6% lower odds of being up-to-date on breast cancer screening** (`aOR = 0.594, 95% CI: 0.385–0.916, p = 0.0185`).

5. **Additional Predictors:** Patients who did not complete an annual wellness visit had 35.9% lower adjusted odds of screening (`aOR = 0.641, p = 0.0490`), while patients with two prior missed appointments had 48.2% lower adjusted odds (`aOR = 0.518, p = 0.0200`).

6. **EHR Data Interoperability:** Among the 124 patients (24.8%) who received imaging outside the healthcare system, 55 (44.4%) had unavailable external imaging records. Callback rates were substantially higher among patients with unavailable prior imaging (34.5%) compared with those whose records were available (8.7%). The overall patient callback rate was 11.2%.

7. **Clinical and Quality Improvement Implications:** These findings highlight opportunities to improve rural screening access, patient engagement, external imaging availability, and EHR-based diagnostic follow-up. The observed statistical associations do not establish causation, and additional research is needed to evaluate the effectiveness of proposed interventions.

---

## 5. Repository Directory Structure
Organized strictly in accordance with course guidelines:

```text
HIM6464_Final_Project_Group5/
├── README.md                                  # Repository documentation and overview
├── SAS_ONDEMAND_STEP_BY_STEP_GUIDE.md         # Instructions for running code in SAS OnDemand
├── data/                                      # Data assets and dictionary
│   ├── bc.sas7bdat                            # SAS analytical dataset (500 obs, 22 vars)
│   ├── 2026 Fall HIM6464C Final Project Data Dictionary.docx
│   └── 2026 HIM6464C Final Project Group Contribution Evaluation-1.docx
├── code/                                      # Analytical programs
│   └── Final_Project.sas                      # Master SAS program with full ODS HTML output
├── output/                                    # Generated analytical reports and graphs
│   ├── Final_Project.html                     # Standalone SAS ODS HTML Report with embedded graphs
│   ├── Final_Project.log                      # SAS execution log (0 errors, 0 warnings)
│   ├── Figure1_Screening_by_Residence.png     # Figure 1: Screening adherence by residence
│   └── Figure2_Callback_by_Prior_Imaging.png  # Figure 2: Callback rate by imaging availability
└── final_report/                              # Written briefing deliverables
    ├── HIM6464C_Final_Project_Report.md       # Comprehensive master academic report
    ├── Executive_Briefing_CQO.md              # 1,000-word C-Suite leadership briefing
    └── Part5_AI_Evaluation_and_Appendix.md    # Critical AI evaluation narrative and appendix
```

---

## 6. How to Run the SAS Code in SAS OnDemand for Academics
For a complete visual walkthrough, please refer to [SAS_ONDEMAND_STEP_BY_STEP_GUIDE.md](file:///f:/Projects/HIM6464_Final_Project_Group5/SAS_ONDEMAND_STEP_BY_STEP_GUIDE.md).
1. Log in to [SAS OnDemand for Academics](https://welcome.oda.sas.com/) and open **SAS Studio**.
2. Create a folder named `HIM6464` in your **Files (Home)** directory.
3. Upload `data/bc.sas7bdat` and `code/Final_Project.sas`.
4. Right-click the folder, note your path (e.g., `/home/uXXXXXXX/HIM6464`), and verify line 8 of `Final_Project.sas`:
   ```sas
   %let sas_path = /home/uXXXXXXX/HIM6464;
   ```
5. Click **Run** (F3). View the results and download `Final_Project.html` and `Final_Project.log`.

---

## 7. Submission Checklist
- [x] **Part 1:** Research Question, Population, Outcome, Predictor, Covariates, and Hypotheses completed.
- [x] **Part 2:** SAS program, Descriptive Tables (Table 1A/B, Table 2), Figures 1 & 2, Crude and Adjusted Logistic Regressions completed.
- [x] **Part 3:** EHR Data Validity Assessment thoroughly addressing data quality, biases, external imaging impact, and Harvard case integration.
- [x] **Part 4:** Executive Briefing (~1,000 words) for the Chief Quality Officer with Intervention Table, Data Infrastructure, Metrics Table, and Strategic Recommendation.
- [x] **Part 5:** AI Critical Evaluation comparing platforms, analyzing inaccuracies, and presenting prompt/raw output in Appendix.
- [x] **SAS ODS Notebook:** Complete HTML report created and verified.
- [x] **GitHub Repository:** Structured per guidelines with commit history.
