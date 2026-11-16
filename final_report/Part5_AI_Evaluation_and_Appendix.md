# Part 5: Generative AI Critical Evaluation and Verification

**Course:** HIM 6464C - Epidemiology, Analytics, and Quality Management  
**Consulting Team:** Group 5  
**Deliverable:** Critical Evaluation of Generative AI for Healthcare Leadership Communication  

---

## 1. Critical Evaluation Narrative (1–2 Paragraphs)

In evaluating generative artificial intelligence platforms to assist with drafting our leadership communication, our consulting team compared three primary tools: Microsoft Copilot, OpenAI ChatGPT, and Anthropic Claude. We selected Microsoft Copilot because of its native enterprise integration within the healthcare organization's Microsoft 365 environment, its robust adherence to corporate data governance boundaries, and its demonstrated ability to structure formal executive memoranda tailored to C-suite leadership. Microsoft Copilot performed well in rapidly organizing complex healthcare concepts into a coherent executive framework, establishing an authoritative and persuasive administrative tone, and drafting standard public health problem descriptions. However, critical domain-specific information was completely absent from the initial AI output. Because the language model had no direct visibility into our health system's empirical dataset (N = 500) or local clinic network (Clinics A through H), it could not provide the exact statistical values necessary for evidence-based decision-making. Specifically, the AI omitted our multivariable adjusted odds ratio (aOR = 0.594, p = 0.0185), failed to account for clinic-level disparities, overlooked the protective role of annual wellness visits (p = 0.0490) and the negative impact of clinic no-shows (p = 0.0200), and was entirely unaware of our key clinical finding: the dramatic four-fold increase in diagnostic callbacks (34.5% vs. 8.7%) caused by missing external mammograms.

Consequently, substantial human verification and content revisions were required before the brief could be submitted to the Chief Quality Officer and Quality Improvement Committee. The unedited AI draft contained notable factual inaccuracies, including hallucinating a generic national screening benchmark of 72.0% that contradicted our health system's empirical performance (76.4%), and proposing generalized community app interventions that failed to address the systemic EHR interoperability breakdown central to the Harvard malpractice case. Furthermore, the initial AI phrasing was overly verbose and theoretical, lacking the operational specificity demanded by health system executives. Our student team critically revised the text, replacing generic generalities with empirical SAS logistic regression findings, embedding specific health informatics solutions (automated HIE DICOM ingestion and closed-loop EHR alert engines), and refining the tone to eliminate speculative phrasing. This critical review demonstrated that while generative AI serves as an effective accelerator for structural outlining, rigorous human oversight, domain expertise, and empirical data verification are non-negotiable prerequisites when communicating high-stakes healthcare quality information.

---

## 2. Appendix: Generative AI Documentation

### A. Prompt Submitted to Generative AI Platform (Microsoft Copilot)

```text
Act as a health informatics consultant preparing an executive briefing for the Chief Quality Officer and Quality Improvement Committee of a regional healthcare system. The health system serves both urban and rural clinics. Recent data shows disparities in breast cancer screening, and leadership is concerned about EHR data quality following a real-world Harvard case study where an automated EHR reporting error delayed a breast cancer diagnosis and led to a lawsuit. Summarize the problem, reference Sprague et al. (2021) on rural screening barriers, provide three evidence-based interventions (with at least one focused on health informatics/interoperability), recommend two data infrastructure enhancements, list three balanced metrics for leadership to monitor, and make a final recommendation on whether to invest resources. Keep the brief professional, persuasive, and under 1,000 words.
```

### B. Original, Unedited AI-Generated Output

```text
EXECUTIVE BRIEFING: ADDRESSING BREAST CANCER SCREENING DISPARITIES AND EHR DATA INTEGRITY

TO: Chief Quality Officer & Quality Improvement Committee
FROM: Quality Analytics Advisory Team
DATE: November 2026
SUBJECT: Quality Improvement and EHR Reliability Strategy

EXECUTIVE SUMMARY
Breast cancer screening remains one of the most effective preventive measures in modern medicine, yet our health system continues to experience persistent screening gaps between urban and rural populations. National data indicates screening adherence often hovers around 72%, and rural populations face unique geographical challenges. As highlighted in recent literature by Sprague et al. (2021), rural women experience substantial barriers including long travel times, limited access to digital mammography centers, and provider shortages. Furthermore, our organization's recent review of the Harvard EHR safety case study emphasizes that incomplete health data and communication breakdowns within the EHR can lead to catastrophic diagnostic delays, severe patient harm, and substantial legal liability.

PRIMARY FINDINGS & EHR DATA LIMITATIONS
Our preliminary evaluation indicates that rural patients have lower screening compliance compared to urban patients. However, our assessment also revealed significant limitations in our electronic records. Many patients receive care across disparate health systems, and when mammograms performed at external imaging centers are not transferred to our EHR, our quality metrics appear falsely depressed. Furthermore, when radiologists lack prior comparison mammograms, callback rates rise dramatically, causing unnecessary patient distress and costly repeat imaging. Incomplete EHR documentation prevents our clinical teams from identifying true care gaps.

RECOMMENDED EVIDENCE-BASED INTERVENTIONS
1. Mobile Mammography Units: Deploy mobile screening vans equipped with 3D tomosynthesis to rural clinics to eliminate transportation barriers, supported by evidence from Sprague et al. (2021).
2. Patient Navigation & Automated Outreach: Implement community health workers and automated phone reminders to engage patients who miss appointments.
3. Health Information Exchange (HIE) Image Gateway: Establish an automated HIE interface to query regional imaging centers for outside mammography reports and images.

DATA INFRASTRUCTURE RECOMMENDATIONS
1. Interoperability Pipeline: Upgrade our HL7 and FHIR interfaces to enable automated transfer of external imaging records into our enterprise PACS.
2. Closed-Loop Alert Engine: Build an automated tracking module in the EHR that notifies providers of abnormal mammogram results and alerts navigators if follow-up is not scheduled within 30 days.

BALANCED SCORECARD METRICS
- Rural Screening Rate: Target >80% (Direction: Increase)
- Screening Callback Rate: Target <10% (Direction: Decrease)
- External Record Ingestion Rate: Target >90% (Direction: Increase)

FINAL RECOMMENDATION
We strongly advise leadership to allocate capital resources toward this comprehensive strategy. Improving screening access and securing our EHR data pipeline will protect patient safety, prevent delayed diagnoses, and ensure compliance with national quality measures.
```
