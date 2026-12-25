---
name: job-search
description: Automated new-grad SWE job search and application preparation workflow. Finds roles matching candidate targeting filters, tailors metric-driven application answers, prepares forms up to the final review screen, and logs applications to applications.json.
---

# Job Search & Application Preparation Skill

This skill defines the standardized workflow for finding entry-level SWE jobs and preparing applications.

## Prerequisites
Before running this skill, ensure the workspace contains:
1. `application_profile.md` (candidate profile, targeting filters, and defaults).
2. `applications.json` (live tracker of all ongoing and past applications).
3. `Base_Resume.pdf` (1-page baseline resume).

## Workflow Steps

### 1. Verification & Filter Check
- Always inspect `applications.json` first to prevent duplicate applications.
- Filter out:
  - Roles requiring 3+ years of experience.
  - Staffing or recruiting agencies.
  - Excluded companies listed in the candidate profile.
  - Roles outside target locations or preferred work styles (e.g. in-office vs remote).

### 2. Application Form Preparation
- Navigate to the job application URL.
- Upload the baseline 1-page PDF resume.
- Autofill fields using the exact answers specified in `application_profile.md`.
- For short-answer questions and cover letters:
  - Draw facts strictly from the candidate's story bank.
  - Write in plain, active, human language.
  - Never fabricate metrics, experience, or skills.

### 3. State Logging
- Record the application entry in `applications.json`:
  - `company`: Name of employer
  - `role`: Title of posting
  - `location`: Office location / remote status
  - `url`: Direct link to posting
  - `date_prepared`: Current date
  - `status`: Mark as `ready_to_submit`
  - `tech_stack`: Primary languages and tools listed in the posting

### 4. Human-in-the-Loop Stop
- **Hard Stop:** Never click the final "Submit" button automatically.
- Present a concise review summary to the user:
  - Company & Role
  - Location & Tech Stack
  - Any custom short-answer responses drafted
- Ask the user for final confirmation before submitting.
