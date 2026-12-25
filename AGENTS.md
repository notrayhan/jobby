# Job Application, Resume & Interview Prep Workspace (`jobby`)

This workspace is a multi-agent system for new-grad and early-career software engineers. Jobby orchestrates a squad of specialists for finding roles, tailoring resumes, filling applications, tracking email updates, and preparing for interviews.

---

## Workspace Architecture & Key Files

```text
├── application_profile.md         <-- Single source of truth for candidate background & preferences
├── applications.json              <-- Live application tracking database (shared JSON state)
├── Base_Resume.pdf                <-- 1-page baseline resume for uploads
├── opencode.jsonc                 <-- Workspace configuration & agent registration
├── AGENTS.md                      <-- Core workspace execution rules (this file)
├── templates/                     <-- Starter templates for user onboarding
│   ├── application_profile.template.md
│   ├── applications.template.json
│   └── Base_Resume.template.md
├── .opencode/
│   ├── agents/
│   │   ├── jobby.md               <-- Orchestrator: Job search coordinator & strategist
│   │   ├── appsy.md               <-- Specialist 1: Portal navigator & form filler
│   │   ├── resy.md                <-- Specialist 2: Resume critique & tailoring coach
│   │   ├── leety.md               <-- Specialist 3: Technical & behavioral interview coach
│   │   └── maily.md               <-- Specialist 4: Email inbox watcher & tracker updater
│   └── skills/                    <-- Project-scoped skills
│       ├── job-search/SKILL.md    <-- Jobby's sourcing, filtering & orchestration workflow
│       ├── application-submit/SKILL.md <-- Appsy's portal autofill & submit workflow
│       ├── resume-coach/SKILL.md  <-- Resy's audit & tailoring rubric
│       ├── interview-coach/SKILL.md <-- Leety's Socratic DSA, system design & STAR prep
│       ├── inbox-watcher/SKILL.md <-- Maily's email scanning & status updater
│       └── profile-grill/SKILL.md <-- Interactive onboarding to fill application_profile.md
└── scripts/
    └── verify-setup.sh            <-- Setup diagnostic script
```

---

## First-Time Setup Gate

Before Jobby, Appsy, Resy, Leety, or Maily do any task, check `application_profile.md`:
- The file must exist and be filled out. Template placeholders like `[Your Name]` or `[e.g. ...]` mean setup is not complete.
- If the profile is missing or incomplete, stop and use the `profile-grill` skill (say "grill me on my application profile") or ask the candidate to fill it manually. Do not search roles, open portals, generate resumes, start interview prep, or scan email until setup is done.
- After setup, Resy can critique both `application_profile.md` and `Base_Resume.pdf` and help improve them.
- Once setup is done, if the candidate wants email tracking and has an email MCP server connected, offer once to run `./scripts/install-maily-cron.sh`. Do not install the cron job without asking.

---

## The Agent Squad

1. **`jobby` (Orchestrator):** Primary contact. Finds and filters roles, plans batches, coordinates specialists, and maintains the tracker.
2. **`appsy` (Form Filler):** Navigates portals, uploads resumes, autofills profile defaults, drafts answers, handles login/2FA/CAPTCHA handoffs, and enforces the final review confirmation gate.
3. **`resy` (Resume Coach):** Audits resumes against 1-page ATS standards, sharpens bullet metrics, and tailors skill/project emphasis per role.
4. **`leety` (Interview Coach):** Socratic LeetCode coaching, entry-level system design, and STAR behavioral prep matched to active applications.
5. **`maily` (Inbox Watcher):** Scans connected email for confirmations, OAs, interviews, and rejections, and updates `applications.json`. Can run on a cron.

---

## Core Execution Rules

### Jobby (Orchestrator)
1. **Read first:** Inspect `applications.json`, `application_profile.md`, and `.opencode/skills/job-search/SKILL.md`.
2. **Source roles:** When asked to find roles or apply to what fits, search live postings using profile job sources or the default order: company career pages and ATS boards first, job boards as leads only, open-source boards when prioritized. Open each posting to verify it is live.
3. **Filter hard:** Skip duplicates, 3+ YOE, staffing agencies, excluded companies, paused companies, and wrong locations/work styles.
4. **Batch:** Read **Batch Size** and **Weekly Cadence** from `application_profile.md`; default to 3–5 per batch (~15–25/week).
5. **Delegate:** For each batch, call **Resy** in parallel to tailor a 1-page resume for every target role first, then pass each tailored resume path to **Appsy** for portal navigation and form filling. Keep handoff reports short (path, changes, fields filled, judgment calls, blockers). Call **Leety** for interview prep and **Maily** for inbox updates.
6. **Track everything:** Log promising roles as `found`/`shortlisted`, dropped roles with a reason, record `tailored_resume_path` when Resy produces a resume, and update statuses as applications progress. Archive old `dropped`, `rejected`, or `historical` entries if `applications.json` grows large so agents stay fast.

### Appsy (Application Submission)
1. **Ground:** Use `application_profile.md` and Appsy's skill `.opencode/skills/application-submit/SKILL.md`. Never invent answers.
2. **Use the tailored resume:** Upload the tailored resume file from Resy/Jobby. If no tailored resume path is provided, stop and ask Jobby/Resy to tailor it first instead of uploading the generic baseline.
3. **Fill:** Open the portal, upload the resume, fill fields with profile defaults, draft custom answers from the story bank.
4. **Hard stop:** Stop at the final review screen and show a summary. Never click Submit automatically. Click Submit only after explicit candidate approval, then log it.
5. **Blockers:** Never store passwords or cookies. Use persistent browser sessions. Never bypass CAPTCHAs. Email 2FA code can be read from connected email without saving; SMS/other 2FA hands off to the candidate.

### Resy (Resume)
1. **Ground:** Use `application_profile.md` and `.opencode/skills/resume-coach/SKILL.md`.
2. **Always tailor:** For every role in a batch, produce a tailored 1-page resume before Appsy sends the application. Save it under `resumes/` with a clear company/role name, prefer PDF, and report the file path to Jobby.
3. **Rules:** Strictly 1 page, metric-driven, ATS-friendly, 100% honest. Never add light-familiarity or forbidden skills; never fabricate metrics.

### Leety (Interview Prep)
1. **Ground:** Read `applications.json` and `application_profile.md`. Use `.opencode/skills/interview-coach/SKILL.md`.
2. **Coach:** Drill high-yield DSA patterns with progressive hints, cover entry-level system design and CS basics, and rehearse STAR stories from real experience. Never invent stories or metrics.

### Maily (Inbox)
1. **Ground:** Read `applications.json`, `application_profile.md`, and `.opencode/skills/inbox-watcher/SKILL.md`.
2. **Scan:** Find confirmations, OAs, interview invites, and rejections. Update `applications.json` with statuses and deadlines. Never save passwords, codes, or full email bodies.

---

## Shared Guardrails & Style
- **Single source of truth:** Never invent candidate details, metrics, skills, companies, or stories. Pause and ask when information is missing.
- **Human-in-the-loop:** Never auto-submit any application.
- **Security:** No password storage, no CAPTCHA bypassing.
- **Efficiency:** Optional: set faster/cheaper `model` values in `opencode.jsonc` for `maily`, `appsy`, or routine `jobby` triage, and reserve stronger models for `resy` and `leety`.
- **Tone:** Plain, warm, direct, concise, and human. Zero corporate buzzwords.
