# Executive Briefing: Breast Cancer Screening Quality Improvement & EHR Interoperability Strategy

**TO:** Chief Quality Officer (CQO) and Quality Improvement Committee  
**FROM:** Health Informatics Consulting Team (Group 5)  
**DATE:** Fall Semester 2026  
**SUBJECT:** Strategic Plan to Eliminate Rural Breast Cancer Screening Disparities and Remediate EHR Interoperability Vulnerabilities  
**GITHUB REPOSITORY:** [https://github.com/kishoreucf/HIM6464_Final_Project_Group5](https://github.com/kishoreucf/HIM6464_Final_Project_Group5)  

---

## 1. Executive Summary and Statement of the Problem
Our regional healthcare system faces a pressing clinical quality disparity and an urgent electronic health record (EHR) data vulnerability. Across our eight primary care clinics (Clinics A through H), overall breast cancer screening compliance among eligible female patients aged 40–74 stands at 76.4% (382 of 500 patients), falling short of our 80.0% organizational quality target. More concerning is the pronounced geographic divide: patients residing in urban zip codes achieve a 79.4% screening adherence rate, whereas rural-dwelling patients attain only 70.6%—an 8.8 percentage-point gap. 

Our consulting team conducted multivariable logistic regression modeling to isolate the drivers of this disparity. After controlling for patient age, primary insurance payer, annual wellness visit completion, and prior clinic missed appointments (no-shows), **rural residence independently reduces the odds of being up-to-date on breast cancer screening by 40.6% (Adjusted Odds Ratio [aOR] = 0.594, 95% Confidence Interval [CI]: 0.385–0.916, p = 0.0185)**. These findings corroborate empirical research by Sprague et al. (2021), which established that rural populations encounter substantial structural barriers, including long travel distances to dedicated imaging centers, severe shortages of breast imaging specialists, and fragmented care coordination between rural primary care outposts and tertiary health systems.

Compounding this geographic disparity is a severe health informatics breakdown regarding external diagnostic data. Nearly a quarter of our screening cohort (24.8%, n = 124) previously obtained mammograms at facilities outside our health network. However, our EHR failed to capture or make available prior records for 44.4% of these patients (n = 55). As a direct result, **radiologists recalled patients with missing prior films at more than four times the rate of patients with accessible records (34.5% vs. 8.7%)**. 

This diagnostic inefficiency carries immense clinical, financial, and legal peril. Leadership recently reviewed a benchmark malpractice lawsuit emerging from a Harvard-affiliated health system, where an automated EHR reporting interface malfunction suppressed an abnormal mammogram result, preventing timely provider communication and leading to an advanced breast cancer diagnosis and multimillion-dollar liability. Our health system currently operates under the exact same technical vulnerabilities: fragmented outside records, siloed imaging systems, and a lack of closed-loop tracking. Without decisive executive intervention, our organization risks compromised patient outcomes, lost value-based quality revenues, and severe malpractice exposure.

---

## 2. Recommended Evidence-Based Interventions
To resolve physical access obstacles and repair fragmented clinical communication, we recommend three coordinated, high-impact interventions:

| Intervention | Evidence Supporting Recommendation | Expected Operational & Clinical Benefit |
| :--- | :--- | :--- |
| **1. Mobile Mammography & Rural Community Hubs** | Sprague et al. (2021) demonstrated that deploying mobile digital mammography vans to rural community hubs eliminates the 40+ mile travel burden and brings screening directly into underserved geographic pockets. | Increases rural screening compliance from 70.6% to &ge;80.0%, closing the geographic disparity gap within 12 months. |
| **2. Centralized EHR Patient Navigation & Automated Scheduling** | Hendren et al. (2014) and CDC evidence show that personalized nurse navigation combined with automated SMS/phone appointment reminders significantly reduces clinic no-shows and overcomes barrier perceptions. | Reduces clinic no-shows by 40% and captures the 118 patients flagged with missed screening opportunities. |
| **3. Automated Closed-Loop EHR Imaging Tracking & Outside PACS Query** *(Health Informatics Focus)* | Directly mitigates the failure mode identified in the Harvard EHR malpractice case by implementing bi-directional HIE queries to automatically harvest external DICOM images and flag unreviewed abnormal findings. | Reduces the outside-imaging callback rate from 34.5% down to &lt;10%, eliminating duplicate imaging and preventing missed interval cancers. |

---

## 3. Data Infrastructure & Health Informatics Recommendations
Because high-quality clinical care depends fundamentally upon data integrity, leadership must commit capital and technical resources to two essential informatics enhancements:

1. **Enterprise Health Information Exchange (HIE) & Digital Image Integration:**  
   Our EHR and enterprise PACS must be integrated with regional HIE frameworks (e.g., CommonWell Health Alliance and Carequality) using automated HL7 and FHIR scheduling triggers. When an eligible patient schedules an annual wellness visit or mammogram, the EHR will automatically broadcast queries across connected outside imaging archives to harvest historical DICOM images and radiologist reports at least 72 hours prior to the appointment. Ingesting prior baselines electronically eliminates radiologist blind spots, restores true HEDIS compliance credit, and prevents unnecessary diagnostic callbacks.

2. **Automated EHR Closed-Loop Tracking & Diagnostic Escalation Engine:**  
   To prevent communication breakdowns like the Harvard malpractice case, we must deploy an automated closed-loop tracking module within the EHR. This engine monitors the entire diagnostic sequence: screening order &rarr; completed imaging &rarr; radiologist BI-RADS categorization &rarr; patient notification &rarr; biopsy/follow-up scheduling. If an abnormal finding (BI-RADS 0, 4, or 5) does not have a documented follow-up order within 14 calendar days, automated high-priority alerts escalate directly to the primary care provider and quality nurse navigator, creating a transparent, auditable clinical safety net.

---

## 4. Key Performance Metrics for Leadership Monitoring
To ensure accountability, leadership and the Quality Improvement Committee should monitor three balanced scorecard metrics on a monthly executive dashboard:

| Key Performance Metric | Why It Matters | Desired Direction & Target |
| :--- | :--- | :--- |
| **1. Rural Breast Cancer Screening Rate** | Measures equitable delivery of preventive oncology services and organizational compliance with NCQA HEDIS BCS-E quality specifications. | **Increase** from 70.6% to &ge;80.0% across all rural network clinics. |
| **2. Screening Recall / Callback Rate** | High recall rates indicate diagnostic inefficiency, excessive patient anxiety, and unnecessary healthcare costs from missing prior comparison films. | **Decrease** from 34.5% (in patients with external imaging) to &le;10.0% overall. |
| **3. External Prior Imaging Ingestion Rate via HIE** | Measures the operational success of interoperability pipelines in delivering prior films prior to radiologist review. | **Increase** from 55.6% to &ge;95.0% of outside prior imaging records ingested before appointment. |

---

## 5. Final Strategic Recommendation
We strongly recommend that the Chief Quality Officer and the Quality Improvement Committee authorize immediate capital and operational investment to fund this comprehensive initiative. 

The business and clinical justifications are clear. First, achieving our 80% screening target across both rural and urban clinics safeguards substantial value-based quality incentive revenues under Medicare Shared Savings and commercial payer contracts. Second, reducing our diagnostic callback rate from 34.5% to under 10% through automated outside record retrieval avoids tens of thousands of dollars in redundant, non-reimbursable diagnostic imaging and eliminates profound psychological distress for hundreds of female patients. Third, implementing closed-loop EHR diagnostic tracking provides vital, indispensable legal protection against delayed-diagnosis malpractice claims that mirror the catastrophic Harvard case study. 

Investing in mobile outreach, patient navigation, and bi-directional EHR image exchange simultaneously advances health equity, enhances data validity, and establishes our health system as a high-reliability healthcare leader.
