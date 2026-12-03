# Part 5: Generative AI Evaluation and Appendix

**Course:** HIM 6464C - Epidemiology, Analytics, and Quality Management  
**Group:** Group 5  

---

## 1. AI Evaluation (1-2 Paragraphs)

To help draft the initial outline of our executive brief, our team compared Microsoft Copilot, ChatGPT, and Claude. We chose Microsoft Copilot because it works directly inside our school Microsoft 365 tools and gave a clean, structured memo format for hospital leadership. Copilot did well at organizing the main headings and keeping the tone professional for a Chief Quality Officer. However, it was missing all of our actual project data: it did not know our 500-patient sample size, our rural vs. urban screening rates (70.6% vs. 79.4%), our adjusted odds ratio (0.594), or our 34.5% callback rate for missing outside imaging.

Because of those gaps, we had to check every number and rewrite most of the draft. Copilot also included a generic national screening rate of 72% that did not match our health system's 76.4% rate, and it suggested a generic phone app instead of HIE image sharing and closed-loop tracking tied to the Harvard case study. Overall, the initial AI draft was a useful starting outline, but it was not ready for leadership until our team replaced the generic statements with our verified SAS results and specific health informatics recommendations.

---

## 2. Appendix: Prompt Submitted and Unedited Draft Output

### Prompt Submitted to Microsoft Copilot
```text
Act as a health informatics consultant preparing an executive brief under 1,000 words for a Chief Quality Officer and Quality Improvement Committee. Cover rural vs. urban breast cancer screening disparities (Sprague et al., 2021), EHR data risks from the Harvard case study, three interventions (at least one informatics), two data infrastructure improvements, three metrics, and a final investment recommendation.
```

### Original, Unedited Draft Output
```text
EXECUTIVE BRIEFING: BREAST CANCER SCREENING DISPARITIES AND EHR DATA QUALITY

National screening rates are around 72%, and rural patients face barriers like travel time and fewer specialists (Sprague et al., 2021). The Harvard EHR case shows that reporting errors can delay diagnosis and cause lawsuits.

Recommended Interventions:
1. Mobile mammography vans for rural clinics.
2. Community health worker outreach and a patient app.
3. Health Information Exchange (HIE) gateway for outside images.

Infrastructure:
1. Upgrade HL7/FHIR interfaces to pull outside images.
2. Build a 30-day closed-loop alert engine for abnormal results.

Metrics:
- Rural screening rate (>80%, increase)
- Callback rate (<10%, decrease)
- Outside record capture (>90%, increase)

Final Recommendation:
Invest resources to improve screening access and EHR safety.
```
