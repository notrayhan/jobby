---
name: profile-grill
description: Matt-Pocock-style grilling interview tailored for applicants. Fishes out role- and field-specific details, stories, metrics, filters, and voice through design-tree rounds to fill application_profile.md. Use when setting up the workspace, when application_profile.md is missing or incomplete, or when the candidate asks to update their profile via grilling.
---

# Profile Grill: Matt-Pocock-Style Applicant Interview

This is a tailored version of the `grill-me` / `grilling` pattern. Instead of sharpening a technical plan, you grill the candidate to pull out the concrete, role-specific details that make their application profile honest and useful. The better you fish, the better Jobby and Leety can work.

## Before round 1: find facts yourself

Interviewing starts only after you've checked what you can already know:

1. If `application_profile.md` doesn't exist, copy `templates/application_profile.template.md` to `application_profile.md`. Read it and flag blank or placeholder fields.
2. If `applications.json` doesn't exist, copy `templates/applications.template.json` to `applications.json`.
3. Read `Base_Resume.pdf` if it exists and pull out name, contact links, education, dates, roles, projects, stacks, and metrics. If it is missing, ask the candidate to put it in the repo root, or collect the basics by asking.
4. Check `applications.json` for existing target roles, locations, company types, and statuses.
5. Look at linked GitHub/portfolio if the candidate shares them and it helps confirm projects or skills.

Finding facts is your job. Don't ask the candidate something you could look up or infer from their resume; confirm it instead ("Your resume says X — right?"). Never invent missing facts.

## The grilling method

Treat the profile as a **design tree**. Every answer opens branches (role -> stack -> stories -> filters -> voice). Work it in **rounds**:

- The **frontier** is every question whose prerequisites are already settled.
- Ask the whole current frontier in one round. Number each question and give a recommended answer, based on existing files when possible.
- Word each question so "yes" accepts your recommendation.
- Wait for the candidate's answers before the next round. Their answers reshape the tree; recompute the frontier and ask only what's newly unblocked.
- Don't ask a downstream question in the same round as its prerequisite.
- The session ends when the frontier is empty: every branch covered, nothing silently assumed.

Format a round like this:

```text
❓ **Q1** - **<question title>**: <question body, maybe multiple paragraphs or choices>

➡️ <your recommended answer>

---

❓ **Q2** - **<question title>**: <question body>

➡️ <your recommended answer>
```

Keep rounds tight enough to answer in a few minutes (around 4-8 questions). One theme per round is fine as long as the questions are independent.

## Fishing technique: demand specifics

Generic answers produce generic applications. When an answer is vague, drill into it:

- "Improved performance" -> How much? Measured how? Compared to what baseline?
- "Built a web app" -> What stack, what data model, what was the hardest part, who used it?
- "Fixed a bug" -> What was the symptom, how did you isolate it, what did you try that failed, what fixed it?
- "Worked on a team" -> What did *you* own, who did you disagree with, how did you resolve it?
- "Know Python" -> Used where? For what? What's the most complex thing you've written in it?
- "Not sure" / "skip" -> Leave a clear `TODO` or blank instead of inventing anything.

Dig until you have role-relevant details: specific technology, your actual actions, trade-offs, edge cases, and measurable results. Mirror the candidate's own wording for real stories.

## Role & field tailoring

Early in the grill, pin down the candidate's target role/field and seniority. Then branch your questions and probes around that target instead of asking a generic SWE questionnaire:

- **Backend / platform / infra:** APIs, data modeling, queues, caching, concurrency, deployments, reliability, debugging in prod, on-call or monitoring, Linux/CI/CD stories.
- **Frontend / full-stack:** UI state, components, accessibility, performance, API integration, design trade-offs, browser/rendering debugging, product constraints.
- **Security / open source / DevTools:** vulnerability triage, CVE/OSS contributions, patching/backporting, CI supply chain, triage automation, how they collaborate upstream.
- **Embedded / systems:** memory/concurrency constraints, hardware debugging, kernel/firmware recovery, serial/low-level tooling, measurement under load.
- **Data / ML / AI tooling:** data pipelines, model evaluation, experiments, notebooks-to-production, metrics, failure modes, tooling built around LLMs.
- **Mobile:** platform lifecycle, offline/sync, permissions, performance, store constraints, UI patterns.
- **Other fields:** infer the equivalents—what problems do people in this role actually solve, what tools do they use, what proof shows the candidate can do it, and what stories map to their values.

Ask about the target role's stack and expectations too: "For this role, what language/framework would interviewers expect you to know?" Then verify that against the candidate's real skills, marking light-familiarity areas honestly.

## Coverage checklist (design tree branches)

Work these branches in dependency order until everything is settled:

1. **Goal & eligibility:** target role/field, level (new grad/entry), current home city/location (distinct from school city, and whether to omit it from the resume header), target locations/regions, work style (in-office/hybrid/remote), start availability, education timeline, work authorization/sponsorship/secondary regions, export/ITAR status if relevant.
2. **Resume & honesty boundaries:** base resume file, 1-page rules, what stays off resumes (GPA rule, forbidden claims), primary skills, frameworks/databases, tools, light-familiarity skills, unverified skills to never claim, default coding language, role-specific stack gaps.
3. **Story mining (the big one):** 2-4 real STAR stories—flagship internship/project win, hard debugging/systems story, collaboration/mentorship story—plus a signature story, concrete metrics, actions, trade-offs, accuracy/do-not-oversell notes, interview-ready details trimmed from the resume, and swap-option projects.
4. **Search strategy & defaults:** company types, priority signals, hard exclusions, temporary pauses, job sources (preferred boards, companies to watch, sites to skip; blank means default source order), batch size and weekly cadence, EEO defaults, salary ranges by region, notice period, cover-letter policy, recruiter outreach policy, optional email tracking, 2FA handling (email readable vs. handoff).
5. **Voice & culture fit:** natural writing tone, why this field, 3 core strengths to highlight, authentic hobbies/interests for culture-fit prompts, team culture preferences.

## Finishing

- After the frontier is empty, show a short summary of what you captured and how it maps into `application_profile.md`, plus any `TODO`s left open.
- Wait for the candidate to confirm the shared understanding before finalizing the profile.
- Once confirmed, write the answers into `application_profile.md` in the matching sections, preserving their facts and wording without embellishing.
- Run `./scripts/verify-setup.sh` if available and remind them the file is git-ignored because it contains personal data.
- If the candidate wants email tracking and has an email MCP server connected, offer once to run `./scripts/install-maily-cron.sh` to schedule weekday inbox checks (9am and 5pm by default). Do not install the cron job unless they say yes. If they skip it, remind them they can run it later or change the schedule with `JOBBY_MAILY_SCHEDULE`.
