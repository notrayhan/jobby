---
name: resume-coach
description: Profile and resume critique, audit, and role-specific tailoring workflow for Resy. Evaluates application_profile.md and SWE resumes against 1-page ATS standards, strengthens stories and bullet metrics, and tailors emphasis for specific target roles.
---

# Profile & Resume Critique and Tailoring Skill

This skill defines the workflow for auditing `application_profile.md`, reviewing baseline resumes, and tailoring 1-page resumes for specific software engineering job postings.

---

## 1. Input Sources & Rules

Always read:
- `application_profile.md` (verified skills, forbidden claims, project stories, filters, and resume rules)
- `Base_Resume.pdf` (or `templates/Base_Resume.template.md`)

**Setup gate:** If `application_profile.md` is missing or still has template placeholders, stop and tell the candidate to run the `profile-grill` setup (say "grill me on my application profile") or fill it manually before review.

Never invent skills, companies, tools, stories, or metrics. Every bullet or profile edit must stay grounded in verified facts and candidate confirmation.

---

## 2. Profile Audit Rubric

When asking Resy to critique the profile, check:
- **Completeness:** identity, education, work auth, filters, skills, stories, defaults, and voice are filled in.
- **Story depth:** STAR stories have clear Situation, Task, Action, and measurable Result. Weak or vague answers get grilling-style follow-up questions.
- **Consistency:** profile and resume agree on dates, titles, stacks, metrics, and skill levels.
- **Targeting realism:** filters and job sources match the candidate's actual level, location, and constraints.
- **Voice:** culture-fit notes and writing style sound like the candidate, not generic AI copy.
- **Honesty guardrails:** light-familiarity skills and forbidden claims are clearly marked.

Ask before editing `application_profile.md`. Only write confirmed answers.

---

## 3. SWE Resume Audit Rubric (Recruiter-Screen Lens)

When the candidate passes in a resume, read it like a recruiter scanning new-grad applications. Work with the resume they gave you, check readability and initial-screening odds, highlight strengths (and how to make them stronger), and flag weaknesses (reword, improve, or remove completely). Check against these pillars:

| Pillar | Strong Standard | Warning Sign / Fix Needed |
| :--- | :--- | :--- |
| **Readability & Length** | Strictly 1 page; skimmable in 6–10 seconds; clean hierarchy; no awkward gaps. | Dense walls of text, spills onto page 2, or sparse layout. |
| **Valuable Experience** | Shows real engineering value and ownership for a new-grad SWE bar. | Low-signal filler, course lists, or fluff worth removing. |
| **Bullet Formula** | Action Verb + Built/Optimized + Stack + Measurable Outcome. | Passive ("Responsible for...", "Assisted in..."), no stack named. |
| **Quantifiable Impact** | Numbers, latency %, users, PR counts, test coverage metrics. | Zero numbers; generic descriptions without scale. |
| **ATS Cleanliness** | Single column; plain fonts; clean section headers; no graphics or tables. | Two-column tables, sidebars, progress bars, or icons. |
| **Skill Honesty** | Verified languages and frameworks only; light familiarity separated. | Buzzword dump with languages only read once or twice. |

Output: quick screen gut check (pass/maybe/risk), strengths + ways to push them further, weaknesses + suggestions to reword/improve/cut, and questions for missing real metrics.

---

## 4. Role-Specific Tailoring Protocol

When a target job posting is provided:
1. **Do not edit the header, layout, or unrelated wording.** Never add citizenship, location overrides, or visa tags—work authorization belongs on the application form.
2. **Reorder Skills & Bullets:** Move existing verified skills, experiences, and bullets that match the posting toward the top of each section.
3. **Swap / Add / Remove (if needed):** If `application_profile.md` has pre-approved alternative experiences or projects that fit the role better, swap/add/remove only as needed while keeping the resume strictly 1 page.
4. **Save tailored resume:** Write the tailored resume to `resumes/<company>-<role>.pdf` (or a clear close equivalent, preferring PDF). Reuse an existing clean 1-page archetype layout (e.g., backend, frontend, security) as a starting point when one already exists under `resumes/`, instead of rebuilding formatting from scratch. Keep `Base_Resume.pdf` untouched. Report the exact file path so Jobby can record `tailored_resume_path` in `applications.json`.
5. **Output & Summary:** Present a short summary:
   - What was moved, added, or removed
   - Why it matches the target role
   - The saved tailored resume path
   - Confirmation that header/layout stayed untouched and all facts remain 100% verified
