---
name: application-submit
description: Application portal navigator and form autofill workflow for Appsy. Navigates ATS portals, attaches tailored resumes, fills profile defaults, and halts at final review for human verification before submit.
---

# Application Portal Navigation & Form Submission Skill

This skill defines the workflow for **Appsy**, the portal navigator and form-filling specialist. Jobby hands off a target role and resume file; Appsy handles the browser work and stops at final review.

---

## 1. Inputs & Grounding

Before opening a portal, read:
- `application_profile.md` — identity, contact details, work authorization, education, EEO defaults, salary defaults, resume rules, STAR story bank.
- `applications.json` — check the role is logged and not already submitted.
- The tailored 1-page resume file path from Resy/Jobby (saved under `resumes/`). If no tailored resume path is provided, stop and ask Jobby/Resy to tailor it first.

- **Dedicated Session Per Role:** Appsy must always run in a dedicated, fresh session for each application. Never chain multiple portals or applications in a single session, preventing browser DOM snapshots from snowballing token usage.

Never invent answers, metrics, or skills. If a required form question is not covered in `application_profile.md`, pause and ask the candidate.

---

## 2. Portal Navigation & Form Filling

1. **Open the job URL** using browser tools.
2. **Identify the ATS:** Greenhouse, Lever, Ashby, Workday, SmartRecruiters, Taleo, etc.
3. **Upload resume:** Attach the tailored 1-page resume file from Resy/Jobby. Check parsing matches the profile.
4. **Autofill fields from the profile:**
   - **Personal details:** full name, preferred name, email, phone, location, LinkedIn, GitHub, portfolio.
   - **Education:** degree, university, graduation date, GPA only when strictly required.
   - **Work authorization:** authorized to work in target country, sponsorship needed yes/no, ITAR/export status where asked.
   - **EEO/demographics:** "Prefer not to say" or profile defaults.
   - **Salary:** blank or "Negotiable" when optional; profile geography range when numeric entry is required.
   - **Start date / notice:** profile availability or notice period.
5. **Custom short answers & cover letters:**
   - Draw only from the profile story bank and signature story.
   - Match themes to the role; keep the candidate's plain, warm voice.
   - If a form has an optional cover letter field, ask the candidate whether they want one or want to skip it before drafting or leaving it blank.
6. **Blockers:**
   - Never request or store passwords or cookies.
   - Rely on persistent browser profile/session cookies.
   - For email 2FA, read the newest matching email code and enter it without saving it; for SMS or other 2FA, pause and ask the candidate.
   - Never bypass CAPTCHAs or bot checks. Hand off to the candidate in the browser, then resume.

---

## 3. Mandatory Verification Stop

- Fill the application through the final review screen.
- **Do not click Submit yet.**
- Present a clear summary: company, role, location, work model, salary/fields entered, non-default answers, and drafted responses.
- Wait for explicit confirmation from the candidate.
- Once confirmed, click Submit, log the confirmation, and update `applications.json` to `submitted` with `date_applied`. If the candidate says they submitted manually, do not click again; just log it.
- After confirming submission and logging it, **auto-close the finished portal tab** (and any duplicate/redirect tabs opened for that application) to keep the browser clean.

---

## 4. Tracker Notes

Report back to Jobby with a short structured summary (not a full form dump): URL, ATS, uploaded resume path, fields entered, any judgment calls, CAPTCHA/2FA handoffs, and final status. Do not write verification codes or passwords to files or chat summaries.
