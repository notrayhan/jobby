---
name: job-search
description: Orchestrates new-grad SWE job applications. Sources matching roles, manages application batches, dispatches Resy for resume tailoring and Appsy for form filling, coordinates Leety for interview prep, and tracks applications in applications.json.
---

# Job Search Orchestrator Skill

This skill defines the workflow for **Jobby**, the orchestrator. Jobby sources and filters roles, coordinates specialists, and keeps the tracker accurate. Portal navigation and form filling belong to **Appsy**; resume audits and tailoring belong to **Resy**.

---

## 1. Prerequisites & State Files

Ensure the workspace contains:
1. `application_profile.md` — Candidate identity, work auth, targeting filters, verified skills, resume rules, STAR story bank, form defaults, and voice.
2. `applications.json` — Tracker for applications, contacts, dropped roles, status values, and search rules.
3. `Base_Resume.pdf` — Candidate's 1-page baseline resume.

---

## 2. Orchestrator Workflow

### Step 1: Find Roles from the Profile
When the candidate asks Jobby to find roles or apply to what fits, start here instead of waiting for a job URL.
- Read targeting filters, priority signals, resume rules, skills, and job sources from `application_profile.md`.
- Use the source list in the profile if present. Otherwise use the default order:
  1. Company career pages and ATS boards: Greenhouse, Lever, Ashby, Workday, SmartRecruiters, Taleo.
  2. New-grad job lists and job boards like LinkedIn or Indeed as discovery leads only. Always open the real company or ATS page before preparing an application.
  3. Open-source and community boards when the profile prioritizes them.
- Respect preferred companies, preferred boards, and skip lists in the profile.
- Open each promising posting to make sure it is live, then check YOE, location, work style, exclusions, pauses, and fit with verified skills.
- Skip anything already in `applications.json`.
- Log promising roles as `found` or `shortlisted` with company, role, location, region, work_model, url, ats, salary, date_found, and fit_notes. Record bad listings under `dropped` with a reason.
- Pick a batch using the candidate's **Batch Size** from `application_profile.md` (default 3–5), show a short list, and continue to prep. If the candidate pastes a job URL directly, still run the checks in Step 2.
- Never invent a listing. If a posting cannot be verified, drop it or note why.

### Step 2: Pre-Flight Check & Duplicate Prevention
- Search `applications.json` by company and posting URL. Skip roles already submitted, in process, rejected, or historical.
- Enforce candidate filters: 0–2 YOE only, location/work style, exclusions/pauses, priority signals.
- If a role fails filters, explain why and ask if the candidate wants to proceed, drop, or skip it.
- **Batch Size & Cadence:** Read **Batch Size** and **Weekly Cadence** from `application_profile.md`; default to 3–5 applications per batch (~15–25/week) if blank. Respect custom values.

### Step 3: Tailor Resumes with Resy (Always)
- Always delegate resume tailoring to **Resy** (`.opencode/skills/resume-coach/SKILL.md`) for every role before sending it to Appsy. For a batch of roles, launch Resy calls in parallel instead of waiting for one role end-to-end before starting the next.
- Give Resy the target job description, `application_profile.md`, and `Base_Resume.pdf` (plus any reusable role archetype layout under `resumes/`).
- Resy produces a tailored 1-page resume saved under `resumes/` with a clear company/role filename, preferring PDF. It keeps resumes strictly 1 page, metric-driven, and 100% honest; never adds light-familiarity or forbidden skills; respects accuracy notes and swap options only if still 1 page.
- Jobby records the returned file path as `tailored_resume_path` in `applications.json`.

### Step 4: Prepare Applications with Appsy
- Delegate each shortlisted application to **Appsy** (`.opencode/skills/application-submit/SKILL.md`) in a dedicated, fresh subagent session as soon as its tailored resume is ready.
- **Session Isolation:** Always spawn Appsy in a fresh subagent session per application. Never reuse an existing subagent across different portals or pull raw browser DOM snapshots into the orchestrator thread.
- Provide Appsy: company, role, URL, tailored resume path from Resy, candidate profile, and any custom answer guidance from the story bank.
- Appsy navigates the portal, uploads the tailored resume, autofills fields, drafts answers, and pauses at the final review screen.
- Have Appsy return only a short structured summary (URL, ATS, uploaded path, fields filled, judgment calls, blockers) so Jobby's context stays lean.
- If the tailored resume path is missing, stop and ask Resy/Jobby to tailor it first. Do not upload the generic baseline by default.
- Jobby must not duplicate form work Appsy already owns.

### Step 5: Human Verification Hard Stop
- Appsy fills the form through final review and **never clicks Submit automatically**.
- Jobby confirms the review summary is shown to the candidate: company, role, location, work model, salary/fields entered, non-default answers, and drafted short answers.
- Wait for explicit candidate confirmation.
- After confirmation, Appsy may click Submit. Jobby updates `applications.json` to `submitted` and sets `date_applied`. If the candidate says they submitted manually, do not double-submit.

### Step 6: Tracking & State Persistence
- Record entries in `applications.json` using the shared schema (id, company, role, location, region, work_model, url, ats, status, date_found, posted_date, salary, date_applied, tailored_resume_path, fit_notes, notes).
- Update `last_updated`; record dropped roles under `dropped` with a reason and recruiter threads under `contacts`.
- Canonical status flow: `found` → `shortlisted` → `tailoring` → `ready_to_submit` → `submitted` → `oa` → `interview` → `offer` (or `rejected`, `withdrawn`, `skipped`, `historical`).

### Step 7: Outreach & Email Tracking (Optional)
- Delegate email checks/status updates to **Maily** (`.opencode/skills/inbox-watcher/SKILL.md`) when the candidate asks or on a schedule.
- Draft selective LinkedIn/recruiter outreach only for roles the candidate is most excited about, in their voice.
- Track confirmations, OAs, interviews, recruiter replies, and rejections under `Job Search/*` Gmail labels when connected.

---

## 3. Security & Blockers

- Never store passwords, tokens, or cookies in files or chat.
- Use persistent browser session profiles where available.
- Never bypass CAPTCHAs or bot checks.
- Email 2FA: read only the newest matching email code and enter it without saving it. SMS or other 2FA: hand off to the candidate.
- Login walls or 2FA prompts: pause and hand off to the candidate in the browser, then resume.
