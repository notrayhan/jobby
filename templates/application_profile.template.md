# Candidate Application Profile (Template)

This file is the single source of truth for your AI job application assistant (**Jobby**) and interview coach (**Leety**).
Copy this template to `application_profile.md` in the root of your workspace and fill in your details:

```bash
cp templates/application_profile.template.md application_profile.md
```

> **Privacy Warning:** `application_profile.md` contains sensitive personal information. Keep this file git-ignored and never push it to a public GitHub repository.

> **Make It Detailed:** The agents only work as well as you're willing to make them work. Be as detailed as possible — real metrics, real stories, exact filters, and your actual tone of voice. Jobby and Leety are instructed not to invent anything, so every fact you leave out is a fact they can't use for you.

---

## 0. Base Resume & Resume Rules

- **Base Resume File:** `Base_Resume.pdf` (in workspace root)
- **Tailored Resume Folder:** `resumes/` (git-ignored). Keep each tailored resume with a clear company/role filename; record its path in `applications.json` (`tailored_resume_path`).
- **Tailoring Rule:** Always tailor a resume with Resy before Appsy sends an application. Keep tailored resumes **strictly 1 page**, clean, metric-driven, and 100% accurate, and leave `Base_Resume.pdf` untouched.
- **Per-Role Tailoring:** Reorder and highlight the most relevant skills, projects, and experience bullets for each role so you can expand naturally in interviews.
- **Never Include:** Do not add skills listed as "light familiarity" or unverified to resumes. Do not fabricate metrics or experience.
- **GPA Rule:** Keep GPA off resumes unless it is >= 3.5 (or your profile explicitly says otherwise); only enter it on forms when strictly required.

---

## 1. Candidate Identity & Contact Details

- **Full Name:** [e.g. Jane Doe]
- **Preferred Name:** [e.g. Jane]
- **Email:** [e.g. jane.doe@example.com] *(Primary email for applications and recruiter communications)*
- **Phone:** [e.g. (555) 123-4567]
- **Location:** [e.g. Seattle, WA, United States] (Timezone: `America/Los_Angeles`)
- **Links & Profiles:**
  - LinkedIn: `https://linkedin.com/in/janedoe`
  - GitHub (Personal): `https://github.com/janedoe`
  - Portfolio / Personal Website: `https://janedoe.dev`

---

## 2. Education & Availability Timeline

- **Degree:** [e.g. B.S. in Computer Science and Software Engineering]
- **University:** [e.g. University of Washington]
- **Graduation Date:** [e.g. March 2027 / Expected May 2027]
- **Earliest Available Start Date:** [e.g. Late March 2027 (flexible for summer 2027 cohorts)]
- **GPA:** `3.50`
- **Current Status / Employment:** [e.g. Full-time student and part-time peer tutor]

---

## 3. Work Authorization & Legal Status

- **Primary Work Country:** [e.g. United States]
- **Legal Authorization Status:** [e.g. US Citizen / US Permanent Resident (Green Card) / F-1 OPT / UK Citizen / EU Passport]
- **Visa Sponsorship Required Now or in the Future?** [No / Yes]
- **Secondary Regional Work Authorization (if applicable):** [e.g. Irish Passport — full right to work across Ireland, the EU, and the UK under Common Travel Area without sponsorship]
- **Export Control / Defense Eligibility (if applicable):** [e.g. Satisfies ITAR lawful permanent resident requirements]

---

## 4. Targeting & Pre-Flight Filters

Specify your strict rules so Jobby skips irrelevant or undesirable job listings:

- **Target Level:** New-Grad, University Graduate, Entry-Level SWE (0–2 Years of Experience).
- **Target Locations:** [e.g. Seattle, WA; San Francisco Bay Area, CA; New York, NY; Dublin, Ireland; London, UK]
- **Work Style Preferences:** [e.g. In-office or Hybrid in a major city. Skip 100% remote-only roles.]
- **Company Types:** [e.g. Big tech, mid-size, funded startups, open-source focused teams.]
- **Priority Signals:** [e.g. Prioritize open-source companies/teams where my OSS contributions stand out.]
- **Hard Exclusions & Pauses:**
  - **Skip 3+ YOE Roles:** Automatically skip any listing requiring 3 or more years of professional experience.
  - **Skip Staffing Agencies:** Exclude third-party recruiting, staffing, or contract agencies.
  - **Excluded Companies:** [List any companies you explicitly do NOT want to apply to]
  - **Temporary Pauses:** [e.g. Pause applications to Company Z until Jan 15 while awaiting recruiter follow-up]

### Where to Find Jobs (Optional)

Leave this blank to use the default source order: company career pages and ATS boards first, then job boards as leads that must be checked on the company page. Add notes only if you want to override or narrow it.

- **Preferred Boards / ATS Sites:** [e.g. Wellfound, company Greenhouse boards, OSS company boards]
- **Companies to Watch:** [e.g. specific companies or teams you want Jobby to check regularly]
- **Sources to Skip:** [e.g. avoid aggregators that hide the company name, specific sites, or staffing agencies]

---

## 5. Technical Skills & Tools

Be honest and granular. Jobby and Leety will strictly enforce these distinctions so you are never caught unprepared in an interview:

- **Languages Known Well (Primary):** [e.g. Python, Java, TypeScript, C++, JavaScript]
- **Frameworks & Databases:** [e.g. React, Next.js, Spring Boot, PostgreSQL, SQLite, Redis, REST APIs]
- **Developer Tools & Infrastructure:** [e.g. Docker, Git, GitHub Actions, Linux (bash/zsh), CI/CD]
- **Languages with Light / Reading Familiarity (Secondary):** [e.g. Go, Rust, SQL]
  - *Rule:* Do **not** list these as core strengths on resumes; do not claim deep mastery during interviews. If a target role requires them, Leety will draft a targeted ramp-up plan.
- **Forbidden / Unverified Skills:** [e.g. Kubernetes, AWS CloudFormation]
  - *Rule:* Never add these to tailored resumes or application answers unless verified in this profile.
- **Default Coding Language for Interview Practice:** [e.g. Python or Java unless the target role uses something else]

---

## 6. STAR Story Bank (Experiences & Technical Wins)

Document 2 to 4 concrete stories using the **STAR** method (Situation, Task, Action, Result). Jobby uses these to draft honest cover letters and essay responses; Leety uses them to drill behavioral interview questions.

### Signature Story (Your #1 Proudest Technical Moment)
- **Title / Context:** [e.g. Legacy service CVE triage & patched backports]
- **Situation -> Task -> Action -> Result:** [Write a tight paragraph covering how you picked up the problem, diagnosed it, owned the fix end-to-end, and what changed. Jobby and Leety will reuse this as your flagship story.]

### Story 1: Flagship Project / Internship Win (Fast Ramp-up & Ownership)
- **Context / Company:** [e.g. Software Engineering Intern at Tech Corp — Distributed Systems Team]
- **Situation:** [e.g. Legacy message queue service suffered from security vulnerabilities (CVEs) and slow CI pipelines.]
- **Task:** [e.g. Assigned to investigate CVE reachability and migrate continuous integration workflows to modern runners.]
- **Action:** [e.g. Traced upstream vulnerability commits, backported 7 critical security patches in Erlang, and redesigned GitHub Actions pipelines with multi-stage Docker layer caching.]
- **Result & Metrics:** [e.g. Successfully merged patches upstream, resolved 46+ CVE alerts, and cut CI execution time by 60% across 3 core repositories.]

### Story 2: Complex Debugging / Systems Diagnostics Under Pressure
- **Context / Project:** [e.g. Embedded Linux / Homelab Cluster Recovery]
- **Situation:** [e.g. A headless edge device failed to boot after an under-voltage power sag, flashing fatal activity LED blinks.]
- **Task:** [e.g. Needed to recover the operating system and running services without wiping the existing drive or losing configuration state.]
- **Action:** [e.g. Mounted the boot partition on another machine, verified gzip corruption with `gzip -t`, downloaded the exact version-matched Debian kernel package to preserve `/lib/modules/` ABI compatibility, and extracted/replaced the corrupted kernel image in-place.]
- **Result & Metrics:** [e.g. Restored system to full functionality with zero data loss, verified power telemetry, and eliminated the root hardware power fault.]

### Story 3: Collaborative Project / Hackathon / Mentorship
- **Context / Experience:** [e.g. Lead Peer Tutor at University Skills Center]
- **Situation:** [e.g. Many first- and second-year CS students struggled with dynamic programming and memory management in C++.]
- **Task:** [e.g. Facilitated weekly small-group study sessions and guided pair-programming labs.]
- **Action:** [e.g. Developed visual recursion-tree diagrams, broke down complex state transitions into bite-sized subproblems, and mentored new student tutors on Socratic coaching methods.]
- **Result & Metrics:** [e.g. Supported 30+ students weekly, resulting in a measurable increase in course pass rates and student confidence.]

### Project Accuracy Notes & Swap Options
- **Do-Not-Oversell Notes:** [e.g. Do not claim deep DNSSEC expertise; do not cite minor hobby metrics as impact; do not list terminal/streaming setup as SWE stack.]
- **Swap Options:** [e.g. Project X can be swapped in for frontend/hackathon-heavy roles as long as the resume stays 1 page.]
- **Interview-Ready Details:** [Optional: bullet-point deep details you can speak to in interviews that were trimmed from the resume to keep it 1 page.]

---

## 7. Application Form Defaults & Workflow Preferences

Standard answers to automate form filling and run your search the way you want:

- **Batch Size:** [e.g. 3–5 applications per batch. If left blank, Jobby defaults to 3–5.]
- **Weekly Cadence:** [e.g. ~15–25 applications per week]
- **Verification Gate:** Always pause right before final Submit for my review.
- **Voluntary Demographic Self-Identification (EEO):**
  - Gender: `Prefer not to say`
  - Race / Ethnicity: `Prefer not to say`
  - Veteran Status: `No` / `Prefer not to say`
  - Disability Status: `Prefer not to say`
- **Desired Starting Compensation:**
  - Standard policy: Leave blank or enter `"Negotiable"` whenever optional.
  - Mandatory US field: [e.g. `$95,000 – $115,000 USD`]
  - Mandatory EU/UK field: [e.g. `€50,000 – €60,000 EUR` / `£45,000 – £55,000 GBP`]
- **Notice Period:** [e.g. Immediate / Available upon university graduation]
- **2FA / Verification Codes:** [e.g. Email 2FA is readable through my connected email tool; for SMS or other 2FA, pause and ask me to enter the code. Never write codes to tracker files or chat logs.]
- **Cover Letters:** [e.g. Skip optional cover letters except for top-choice or target-region roles where a brief, genuine note helps.]
- **Recruiter Outreach:** [e.g. Only look up and draft outreach for select roles I am most excited about; keep messages short and in my voice.]
- **Email Tracking (Optional):** [e.g. Track confirmations, OAs, interviews, recruiter replies, and rejections in Gmail under `Job Search/*` labels.]

---

## 8. Voice, Tone & Culture-Fit Context

Provide authentic background details so Jobby can draft culture-fit responses and optional cover letters that sound like a real human rather than generic corporate buzzwords:

- **Personal Voice & Tone:** Plain, warm, direct, conversational, and humble. No corporate fluff or buzzword stuffing.
- **Why Software Engineering?** [e.g. Enjoys treating programming like an intricate puzzle; loves the craft of finding clean, optimal solutions; inspired by open-source communities where developers build for the love of the craft.]
- **Core Strengths to Highlight:**
  1. [e.g. Fast ramp-up in unfamiliar systems and languages]
  2. [e.g. Pragmatic open-source / infrastructure impact with concrete metrics]
  3. [e.g. Clear communication, mentorship, and team energy]
- **Authentic Hobbies & Real Details (for culture-fit / fun-fact prompts):** [e.g. Plays guitar/bass in an indie band; plays competitive chess; loves tactical video games; enjoys tinkering with home networking and Raspberry Pi projects.]
- **Team Culture Preferences:** [e.g. Thrives in collaborative, high-trust, social teams where people enjoy sharing knowledge, discussing architecture, and pair programming.]
