# Executive Briefing: Breast Cancer Screening Quality Improvement and EHR Data Strategy

**TO:** Chief Quality Officer (CQO) and Quality Improvement Committee  
**FROM:** Health Analytics Consulting Team (Group 5)  
**DATE:** Fall 2026  
**SUBJECT:** Closing Rural Breast Cancer Screening Gaps and Fixing EHR Outside-Imaging Workflows  
**GITHUB REPOSITORY:** [https://github.com/kishoreucf/HIM6464_Final_Project_Group5](https://github.com/kishoreucf/HIM6464_Final_Project_Group5)  

---

## 1. Summary of Findings
Our health system is currently below its 80% breast cancer screening target, with an overall screening rate of 76.4% (382 of 500 eligible female patients aged 40 to 74). Across our eight primary care clinics (Clinics A through H), there is a clear gap between urban and rural patients: 79.4% of urban patients are up-to-date on screening compared to only 70.6% of rural patients (p = 0.0280).

Our consulting team was asked to evaluate this disparity and review EHR data reliability after leadership examined Sprague et al. (2021) on rural screening barriers and the Harvard EHR safety case, where an automated reporting error prevented an abnormal mammogram result from being communicated and led to a delayed cancer diagnosis and lawsuit. Our primary research question asked whether rural patients are less likely than urban patients to be up-to-date on breast cancer screening after adjusting for age, insurance type, annual wellness visits, and missed appointment history.

Multivariable logistic regression confirmed that rural patients have **40.6% lower odds of being screened** compared to urban patients (Adjusted OR = 0.594, 95% CI: 0.385 to 0.916, p = 0.0185). Skipping an annual wellness visit (Adjusted OR = 0.641, p = 0.0490) and having 2 missed appointments in the prior year (Adjusted OR = 0.518, p = 0.0200) also significantly lowered screening odds. These findings match Sprague et al. (2021), which found that travel distance, fewer local imaging centers, and fragmented care create major barriers in rural areas.

In addition, EHR data limitations affect both our quality reports and patient care. Out of 124 patients (24.8%) who had prior mammograms outside our health system, 55 patients (44.4%) did not have those records available in our EHR. Missing prior records can make screened patients appear overdue in quality reports, and it also caused callback rates to jump to **34.5%** (19 of 55) compared to **8.7%** (6 of 69) when outside records were available.

---

## 2. Recommended Evidence-Based Interventions
To improve rural screening access and fix outside-imaging gaps, we recommend three coordinated interventions:

| Intervention | Evidence Supporting Recommendation | Expected Benefit |
| :--- | :--- | :--- |
| **1. Mobile Mammography and Rural Outreach** | Sprague et al. (2021) showed that travel distance and lack of local imaging centers are major barriers for rural women. | Brings screening directly to rural communities and helps raise rural screening from 70.6% toward the 80% target. |
| **2. Patient Navigation and Reminder Calls** | Studies (such as Hendren et al., 2014) show personal navigation and automated appointment reminders reduce missed visits and help patients complete preventive care. | Lowers no-shows and reaches the 118 patients who missed a screening opportunity. |
| **3. HIE Outside Image Sharing and Tracking (Health Informatics)** | Addresses the communication and data gaps seen in the Harvard EHR case by pulling outside mammograms before appointments and tracking abnormal results. | Cuts the 34.5% callback rate for missing outside records down toward 10% and prevents missed follow-ups. |

---

## 3. Data Infrastructure Recommendations
To support better clinical decisions and accurate quality reporting, we recommend two health informatics improvements:

1. **Regional Health Information Exchange (HIE) Connection:**  
   Connect our EHR and imaging system (PACS) to the regional HIE using automated HL7/FHIR queries triggered when a mammogram or wellness visit is scheduled. Pulling outside mammogram reports and prior films 72 hours before the visit gives radiologists the comparison images they need and updates screening records accurately.

2. **Automated Closed-Loop Result Tracking:**  
   Add a closed-loop tracking alert inside the EHR that follows every screening order through completion, radiologist review, and follow-up scheduling. If an abnormal finding does not have a documented follow-up visit within 14 days, the system automatically alerts the primary care provider and care coordinator so nothing falls through the cracks.

---

## 4. Measuring Success
Leadership and the Quality Improvement Committee should track these three metrics over the next year:

| Metric | Why It Matters | Desired Direction |
| :--- | :--- | :--- |
| **1. Rural Breast Cancer Screening Rate** | Tracks whether our rural outreach is closing the 8.8% gap and meeting HEDIS quality targets. | **Increase** (from 70.6% to >= 80.0%) |
| **2. Screening Callback Rate** | Shows whether radiologists have prior films needed to avoid unnecessary repeat imaging and patient anxiety. | **Decrease** (from 34.5% in missing-record group to <= 10.0%) |
| **3. Outside Prior Imaging Availability Rate** | Measures how well our HIE connection pulls external mammograms into the EHR before the patient's visit. | **Increase** (from 55.6% to >= 95.0%) |

---

## 5. Final Recommendation
We recommend that the Chief Quality Officer invest organizational resources in these three interventions and informatics upgrades. Improving rural screening helps our health system meet quality targets tied to value-based care payments, pulling outside records saves money by reducing repeat diagnostic scans and biopsies, and closed-loop result tracking protects patients from delayed diagnoses like the one in the Harvard EHR case.
