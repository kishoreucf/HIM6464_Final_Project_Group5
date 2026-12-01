# Executive Briefing: Breast Cancer Screening Quality Improvement & EHR Interoperability Strategy

**TO:** Chief Quality Officer (CQO) and Quality Improvement Committee  
**FROM:** Health Informatics Consulting Team (Group 5)  
**DATE:** Fall Semester 2026  
**SUBJECT:** Strategic Plan to Eliminate Rural Breast Cancer Screening Disparities and Remediate EHR Interoperability Vulnerabilities  
**GITHUB REPOSITORY:** [https://github.com/kishoreucf/HIM6464_Final_Project_Group5](https://github.com/kishoreucf/HIM6464_Final_Project_Group5)  

---

## 1. Executive Summary and Statement of the Problem
Our regional healthcare system faces a pressing clinical quality disparity and an urgent electronic health record (EHR) data vulnerability. Across our eight primary care clinics (Clinics A through H), overall breast cancer screening compliance among eligible female patients aged 40–74 stands at 76.4% (382 of 500 patients), falling short of our 80.0% organizational quality target. More concerning is the pronounced geographic divide: patients residing in urban zip codes achieve a 79.4% screening adherence rate, whereas rural-dwelling patients attain only 70.6%—an 8.8 percentage-point gap. 

Our consulting team conducted multivariable logistic regression modeling to isolate the drivers of this disparity. After controlling for patient age, primary insurance payer, annual wellness visit completion, and prior clinic missed appointments (no-shows), **rural residence was associated with 40.6% lower odds of being up-to-date on breast cancer screening (Adjusted Odds Ratio [aOR] = 0.594, 95% Confidence Interval [CI]: 0.385–0.916, p = 0.0185)**. These findings corroborate empirical research by Sprague et al. (2021), which established that rural populations encounter substantial structural barriers, including long travel distances to dedicated imaging centers, severe shortages of breast imaging specialists, and fragmented care coordination between rural primary care outposts and tertiary health systems.

Compounding this geographic disparity is a severe health informatics breakdown regarding external diagnostic data. Nearly a quarter of our screening cohort (24.8%, n = 124) previously obtained mammograms at facilities outside our health network. However, our EHR failed to capture or make available prior records for 44.4% of these patients (n = 55). As a direct result, **radiologists recalled patients with missing prior films at more than four times the rate of patients with accessible records (34.5% vs. 8.7%)**. 

This diagnostic inefficiency carries immense clinical, financial, and legal peril. Leadership recently reviewed a benchmark malpractice lawsuit emerging from a Harvard-affiliated health system, where an automated EHR reporting interface malfunction suppressed an abnormal mammogram result, preventing timely provider communication and leading to an advanced breast cancer diagnosis and multimillion-dollar liability. Our health system currently operates under the exact same technical vulnerabilities: fragmented outside records, siloed imaging systems, and a lack of closed-loop tracking. Without decisive executive intervention, our organization risks compromised patient outcomes, lost value-based quality revenues, and severe malpractice exposure.

---

## 2. Recommended Evidence-Based Interventions
To resolve physical access obstacles and repair fragmented clinical communication, we recommend three coordinated, high-impact interventions:

To address geographic barriers, improve screening participation, and strengthen clinical information exchange, we recommend three coordinated quality improvement interventions.

| Intervention | Evidence Supporting Recommendation | Expected Operational & Clinical Benefit |
| :--- | :--- | :--- |
| **1. Mobile Mammography & Rural Community Outreach** | Sprague et al. (2021) identified geographic distance and healthcare access barriers affecting breast cancer control in rural populations. The Community Preventive Services Task Force (CPSTF) recommends reducing structural barriers to breast cancer screening, including through mobile mammography services. | Improve access to screening services, reduce transportation barriers, and support progress toward the organizational rural screening target of 80%. |
| **2. EHR-Based Patient Navigation & Automated Appointment Reminders** | The CPSTF found that patient navigation interventions increased breast cancer screening by a median of 12 percentage points across 11 studies. Our regression analysis also identified missed appointments and lack of annual wellness visits as factors associated with lower screening odds. | Improve appointment adherence and screening participation through personalized outreach, scheduling assistance, and verification of screening status among the 118 patients identified as not up-to-date. |
| **3. External Imaging Reconciliation & Closed-Loop EHR Follow-Up (Health Informatics Focus)** | Our analysis identified higher callback rates among patients with unavailable external imaging compared with those whose records were accessible (34.5% vs. 8.7%). The assigned Harvard EHR case study also highlights the patient safety risks associated with failures in clinical information communication. | Improve access to prior imaging, reduce potentially avoidable callbacks and repeat testing, strengthen care coordination, and reduce the risk of delayed diagnosis. |

The effectiveness of these interventions should be evaluated using organizational performance data. Published research findings should not be interpreted as guaranteed outcomes for our healthcare system.

---

## 3. Data Infrastructure & Health Informatics Recommendations
Because high-quality clinical care depends fundamentally upon data integrity, leadership must commit capital and technical resources to two essential informatics enhancements:

To improve the accuracy of EHR-derived quality measures and reduce patient safety risks, we recommend that leadership prioritize the following two health informatics improvements:

1. **Enterprise Health Information Exchange (HIE) & Digital Imaging Integration:**

   Strengthen interoperability between the organization's EHR, Picture Archiving and Communication System (PACS), and external healthcare organizations. Establish standardized workflows for identifying, requesting, retrieving, and reconciling outside mammography reports and images before scheduled screening appointments. Where technically feasible, utilize interoperability standards such as HL7 FHIR and DICOM to support electronic information exchange. Manual record retrieval should remain available when electronic exchange is not possible.

   Improving access to prior imaging may reduce unnecessary callbacks and repeat testing while improving the completeness and accuracy of breast cancer screening quality measures. Leadership should also routinely monitor missing imaging records and the effectiveness of record retrieval processes.

2. **Closed-Loop EHR Results Management & Diagnostic Escalation:**

   Implement an EHR-based tracking system that monitors the diagnostic process from the initial imaging order through report finalization, provider review, patient notification, diagnostic follow-up, and documented clinical resolution.

   To address patient safety concerns highlighted in the Harvard EHR case study, automated final-result notifications should not be generated from incomplete or unfinalized imaging reports. The system should also generate alerts for incomplete reports, unacknowledged results, and overdue follow-up activities. Escalation timelines should be based on BI-RADS classifications and established clinical protocols rather than a single standardized timeframe.

   Assigning clear accountability to healthcare providers and patient navigators, along with routine auditing of automated EHR workflows, may reduce the risk of communication failures and delayed diagnoses.

These improvements would support more reliable organizational decision-making, strengthen care coordination, and improve patient safety.

---

## 4. Key Performance Metrics for Leadership Monitoring

To determine if the recommended interventions are working, we would recommend that leadership monitor the following three metrics. It will be important to define how each measure is calculated so that we can consistently track changes over time.

| Key Performance Metric | How It Is Measured | Why It Matters | Desired Direction & Target |
| :--- | :--- | :--- | :--- |
| **1. Rural Breast Cancer Screening Rate** | Rural patients up-to-date on screening divided by the total number of eligible rural patients. | Helps determine if we are improving screening rates among rural patients and closing the gap between rural and urban populations. | **Increase** from 70.6% (120/170) to ≥80%. |
| **2. Overall Patient Callback Rate** | Patients requiring a callback divided by the total number of patients in the study cohort. | Helps identify opportunities to reduce unnecessary testing, patient anxiety, and healthcare costs. | **Decrease** from 11.2% (56/500) to ≤10%. |
| **3. External Prior Imaging Availability** | Patients with available outside imaging records divided by the total number of patients who had imaging completed outside the health system. | Helps determine if we are getting better at obtaining outside records and if our EHR data more accurately reflects the care patients have received. | **Increase** from 55.6% (69/124) to ≥95%. |

We would recommend reviewing these measures monthly. It would also be helpful to continue looking at callback rates separately for patients with and without access to prior imaging. This could help us determine if our efforts to obtain outside records are making a difference.

One thing we need to be careful about is assuming that a lower callback rate is always a good thing. While we want to reduce unnecessary testing, we do not want to discourage appropriate follow-up when there is a legitimate clinical concern. We may also need to adjust our proposed targets as we learn more about the organization's performance.


---

## 5. Final Strategic Recommendation

Based on our findings, we recommend that the Chief Quality Officer and Quality Improvement Committee invest resources in improving breast cancer screening participation and the availability of outside imaging records.

From a quality improvement standpoint, we believe there is an opportunity to address both access to care and the accuracy of the data being used to measure performance. Improving screening participation among rural patients could help reduce the disparities identified in our analysis. Improving access to outside imaging records may also help reduce unnecessary testing, improve the patient experience, and make better use of available healthcare resources.

We  recommend implementing these interventions in phases and monitoring their effectiveness over the next year. This would allow leadership to evaluate which interventions are having the greatest impact before committing additional resources. It would also be important to monitor patient safety, healthcare costs, and the accuracy of EHR reporting throughout this process.

