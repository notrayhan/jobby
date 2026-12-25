---
name: job-search
description: Automated new-grad SWE job search and application preparation workflow. Finds roles matching candidate targeting filters, tailors metric-driven resumes and answers, prepares forms up to the final review screen, and logs applications to applications.json.
---

# Job Search & Application Preparation Skill

This skill defines the standardized workflow for discovering entry-level software engineering roles, evaluating fit, tailoring resumes and answers, navigating application portals, and logging application state.

---

## 1. Prerequisites & State Files

Before executing this skill, ensure the workspace contains:
1. `application_profile.md` — Candidate source of truth (identity, work auth, targeting filters, verified skills, resume rules, STAR story bank, form defaults, and voice).
2. `applications.json` — Live tracking database of all past, active, pending, and dropped applications, plus contacts and search rules.
3. `Base_Resume.pdf` — Candidate's 1-page baseline resume in the workspace root.

---

## 2. Step-by-Step Execution Workflow

### Step 1: Find Roles from the Profile
When the candidate asks Jobby to find roles or apply to what fits, start here instead of waiting for a job URL.
- Read the targeting filters, priority signals, resume rules, skills, and job sources from `application_profile.md`.
- Use the source list in the profile if present. Otherwise use this default order:
  1. Company career pages and ATS boards: Greenhouse, Lever, Ashby, Workday, SmartRecruiters, Taleo.
  2. New-grad job lists and job boards like LinkedIn or Indeed as discovery leads only. Always open the real company or ATS page before preparing an application.
  3. Open-source and community boards when the profile prioritizes them.
- Respect any preferred companies, preferred boards, or skip list in the profile.
- Open each promising posting to make sure it is live, then check the requirements against YOE, location, work style, exclusions, pauses, and the candidate's verified skills.
- Skip anything already in `applications.json`.
- Log promising roles as `found` or `shortlisted` with company, role, location, region, work_model, url, ats, salary, date_found, and fit_notes. Record bad listings under `dropped` with a reason.
- Pick a batch of 3-5 best-fit roles, show the candidate a short list, and continue into preparing the applications. If the candidate pastes a job URL directly, still run the checks in Step 2.
- Never invent a listing. If a posting cannot be verified, drop it or note why.

### Step 2: Pre-Flight Check & Duplicate Prevention
- **Inspect `applications.json`:**
  - Search by company name and posting URL.
  - If already logged with status `submitted`, `oa`, `interview`, `offer`, `rejected`, or `historical`, notify the candidate and skip.
- **Filter Evaluation:** Compare the job description against `application_profile.md`:
  - **YOE Filter:** Skip roles requiring 3+ years of professional experience (focus on 0–2 YOE).
  - **Work Style & Location:** Match against candidate criteria (in-office, hybrid, remote, target cities/countries).
  - **Exclusions & Pauses:** Check the candidate's hard exclusion list (e.g. staffing agencies, blocked companies, temporary pauses) and priority signals (e.g. open-source focus).
  - If a role fails filters, explain why and ask if the candidate wants to proceed anyway, drop it, or skip it.
- **Batch Cadence:** Work in batches of **3–5 applications** (~15–25/week) unless the candidate prefers a different pace. Log promising roles as `found` or `shortlisted` before preparing them.

### Step 3: Portal Navigation & Document Attachment
- Open the job URL in the browser.
- Detect the applicant tracking system (ATS), such as Greenhouse, Lever, Ashby, Workday, SmartRecruiters, or Taleo.
- Attach `Base_Resume.pdf` from the workspace root. If resume tailoring is requested, produce a tailored 1-page PDF and upload that instead.
- Verify that parsed fields match the candidate profile without corruption.

### Step 4: Resume Tailoring (When Requested)
- Always base tailored resumes on `Base_Resume.pdf` / the candidate's baseline resume.
- Keep every tailored resume **strictly 1 page**, clean, high-level, metric-driven, and **100% accurate**.
- Reorder and emphasize the most relevant verified skills, projects, and experience bullets for the role so the candidate can expand naturally in interviews.
- **Never invent skills or metrics.** Never add languages/tools listed under "light familiarity" or "forbidden/unverified" in `application_profile.md` as strengths.
- Respect candidate accuracy guardrails and "do not oversell" notes.
- If the candidate listed a swap-option project for certain role types, swap it in only if the resume still fits on 1 page.

### Step 5: Form Field Autofill
Populate all required and optional form fields according to `application_profile.md`:
- **Personal Details:** Full name, preferred name, email, phone number, location, LinkedIn, GitHub, portfolio link.
- **Education:** Degree name, university, graduation month/year, GPA (enter **only if strictly required**; keep off otherwise).
- **Work Authorization:**
  - Legally authorized to work in the target region: Yes/No per profile.
  - Sponsorship requirement (now or in future): Yes/No per profile.
  - ITAR / Export Control / Clearance status per profile.
- **Voluntary Demographic Self-Identification (EEO):**
  - Select "Prefer not to say" or "Decline to state" across all categories (Gender, Race, Veteran, Disability) unless candidate profile directs otherwise.
- **Compensation Expectations:**
  - If optional, leave blank or enter "Negotiable".
  - If a numeric range is mandatory, use the candidate's specified geography range (e.g. US vs. EU/UK).
- **Start Date / Notice Period:** Enter the candidate's earliest available start date or notice period.

### Step 6: Drafting Custom Responses & Cover Letters
When the portal includes open-ended questions or requests a cover letter:
- Draw directly from the candidate's STAR story bank and signature story in `application_profile.md`.
- Match technical themes in the job description to the candidate's most relevant projects and core strengths.
- Adhere to the candidate's writing style: active voice, direct statements, warm and human, zero corporate buzzwords.
- **Cover letter policy:** Skip optional cover letters by default unless the candidate's profile or the role justifies it (e.g. top-choice role or target region), in which case write a brief, genuine note.
- **Never hallucinate tools, metrics, or responsibilities.**
- If an open-ended question asks something the profile doesn't cover, pause and ask the candidate rather than guessing.

### Step 7: The Human Verification Hard Stop
**MANDATORY SAFETY PROTOCOL:**
- Complete the form through to the final review screen.
- **NEVER CLICK SUBMIT.**
- Output a clear, structured summary in the conversation:
  ```markdown
  ### Application Review Summary
  - **Company:** [Company Name]
  - **Role:** [Role Title]
  - **Location / Style:** [Location] ([Hybrid / In-Office / Remote])
  - **Tech Stack:** [Primary technologies mentioned]
  - **Compensation Entered:** [Negotiable / Specific Range]
  - **Non-Default / Judgment-Call Answers:** [Anything worth double-checking]
  - **Drafted Short Answers:**
    > "[Text of drafted response]"
  ```
- Prompt the candidate:
  > *"Everything is populated and paused at the final confirmation screen. Please review the browser window and confirm when you would like this submitted."*
- Once the candidate explicitly confirms, click **Submit** and record the confirmation. If the candidate says they submitted manually, don't double-click Submit—just log it.

### Step 8: Tracking & State Persistence
- Record the entry in `applications.json` using the shared schema:
  ```json
  {
    "id": "company-role-slug",
    "company": "[Company Name]",
    "role": "[Role Title]",
    "location": "[Location]",
    "region": "[US / Ireland/EU / ...]",
    "work_model": "[In-office / Hybrid / Remote]",
    "url": "[Posting URL]",
    "ats": "[Greenhouse / Lever / Ashby / Workday / ...]",
    "status": "ready_to_submit",
    "date_found": "YYYY-MM-DD",
    "posted_date": "YYYY-MM-DD or null",
    "salary": "[Salary info or 'not shown']",
    "date_applied": null,
    "tailored_resume_path": null,
    "fit_notes": "[Why this role fits or any caveats]",
    "notes": "Paused at final review screen."
  }
  ```
- Use `ready_to_submit` while awaiting confirmation; update to `submitted` and set `date_applied` once the candidate confirms.
- Update `last_updated` on the tracker. Record dropped roles with a reason under `dropped`, and recruiter threads under `contacts`.

### Step 9: Selective Outreach & Email Tracking (Optional)
- **LinkedIn / Recruiter Outreach:** Only for select roles the candidate is most excited about. Find relevant early-career recruiters or team engineers, then draft short, genuine notes in the candidate's voice for the candidate to send.
- **Gmail Tracking:** If connected, monitor Gmail for confirmations, OAs, interviews, recruiter replies, and rejections. Track them under `Job Search` labels and update `applications.json` statuses and deadlines accordingly.

---

## 3. Handling Blockers, 2FA, & CAPTCHAs

- **No Password Management:** Never request, save, or type user passwords into tools or files.
- **Login Persistence:** Use a browser tool/MCP with a persistent profile so existing session cookies carry across portals. Never export or store login cookies in the repo or chat.
- **2FA Codes (Email):** If the portal sends a verification code to an email inbox the connected email tool can access, read only the newest matching message and enter the code for the active login. Never write codes to files, tracker entries, or chat summaries. For SMS or other channels, pause and ask the candidate to enter it.
- **Login Handoff:** If a portal requires account creation or login (common on Workday/Taleo), pause and instruct the candidate to complete the login in their browser. Resume once they clear it.
- **CAPTCHAs & Cloudflare:** Never attempt automated solving or circumvention. Pause at the challenge screen and wait for the candidate to clear it, then resume form filling up to the final review gate.
- **After Confirmation:** Once the candidate explicitly approves the final summary, clicking Submit is allowed; then update `applications.json` to `submitted` and set `date_applied`.
