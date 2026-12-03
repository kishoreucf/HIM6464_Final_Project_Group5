# HIM6464 Final Project - Group 5
## Evidence-Based Quality Improvement Analytics Project
**Course:** HIM 6464C - Epidemiology, Analytics, and Quality Management  
**Term:** Fall 2026  
**GitHub Repository:** [https://github.com/kishoreucf/HIM6464_Final_Project_Group5](https://github.com/kishoreucf/HIM6464_Final_Project_Group5)  

---

## 1. Team Members & Roles (Group 5)
* **Kishore Biswas (Team Lead & SAS Programmer):** Data management, SAS statistical modeling, logistic regression, and SAS ODS HTML report generation.
* **Team Member 2 (Health Informatics Specialist):** EHR data validity review, outside imaging analysis, and Health Information Exchange (HIE) workflow recommendations.
* **Team Member 3 (Quality Improvement Analyst):** Literature review (Sprague et al., 2021), Harvard EHR case review, and executive brief for the Chief Quality Officer.

---

## 2. Project Description
Our team acted as health analytics consultants for a regional health system serving urban and rural patients across eight primary care clinics (Clinics A through H). Using a dataset of 500 eligible women aged 40 to 74, we evaluated breast cancer screening disparities, checked EHR data quality and outside imaging gaps, and developed practical recommendations for leadership.

---

## 3. Research Question
*Are rural female patients aged 40 to 74 less likely than urban female patients to be up-to-date on breast cancer screening after adjusting for age, insurance type, annual wellness visit completion, and missed appointment history?*

---

## 4. Summary of Key Findings
1. **Screening Gap:** Urban patients had a 79.4% screening rate compared to 70.6% for rural patients ($p = 0.0280$), both below the 80% target.
2. **Logistic Regression:** Rural patients had 37.7% lower odds of screening in the crude model ($\text{OR} = 0.623, p = 0.0287$) and **40.6% lower odds** after adjustment ($\text{aOR} = 0.594, p = 0.0185$).
3. **Other Predictors:** Skipping an annual wellness visit ($\text{aOR} = 0.641, p = 0.0490$) and having 2 missed appointments ($\text{aOR} = 0.518, p = 0.0200$) also reduced screening odds.
4. **Outside Imaging Impact:** Out of 124 patients with outside mammograms, 55 (44.4%) were missing prior records in the EHR, leading to a **34.5% callback rate** compared to 8.7% when outside records were available.

---

## 5. Repository Structure
```text
HIM6464_Final_Project_Group5/
├── README.md                                  # Project overview and team info
├── SAS_ONDEMAND_STEP_BY_STEP_GUIDE.md         # Guide to run SAS code in SAS OnDemand
├── data/
│   ├── bc.sas7bdat                            # Breast cancer screening dataset (N = 500)
│   ├── 2026 Fall HIM6464C Final Project Data Dictionary.docx
│   └── Peer_Assessment_Group5.md              # Group contribution evaluation
├── code/
│   └── Final_Project.sas                      # Complete SAS program (inline ODS HTML5)
├── output/
│   ├── Final_Project.html                     # Self-contained SAS ODS HTML report
│   ├── Final_Project.log                      # SAS execution log
│   ├── Figure1_Screening_by_Residence.png     # Figure 1 chart
│   └── Figure2_Callback_by_Prior_Imaging.png  # Figure 2 chart
└── final_report/
    ├── HIM6464C_Final_Project_Report.md       # Full written report
    ├── Executive_Briefing_CQO.md              # Executive brief for CQO
    └── Part5_AI_Evaluation_and_Appendix.md    # Part 5 AI evaluation and appendix
```
