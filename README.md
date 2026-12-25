# Jobby & Leety

Are you a new SWE student?  
Feeling cooked in this job market?  
Do you own a CLI subscription or API key?

Jobby & Leety is a two-agent setup that turns your terminal into a job hunting duo. It's native to [OpenCode](https://opencode.ai) and works with other CLIs too (see [Other CLIs](#other-clis)).

- **Jobby** finds roles that match your rules, fills out applications, uploads your resume, drafts answers in your voice, and tracks everything in `applications.json`. It always stops before Submit so you can check the form first.
- **Leety** reads that tracker and gets you ready for interviews: LeetCode patterns, system design, CS basics, and STAR answers built from your real projects.

## What you need

- Any AI coding CLI with a model subscription or API key set up (OpenCode gives you the full `jobby` / `leety` agent picker).
- A browser tool or browser MCP server connected to your CLI, plus web search, so Jobby can find listings and navigate job portals. No browser hookup? It can still check roles, draft answers, and log applications for you to paste in.
- Your 1-page resume as a PDF.
- Optional: email MCP access so Jobby can read email verification codes and track confirmations. SMS or other 2FA gets handed to you to enter.

Use a browser MCP with a persistent profile if you're logging into portals so sessions stick around. Jobby pauses at login walls, 2FA, and CAPTCHAs and hands those to you in the browser. Once you clear it and confirm the final review, Jobby can click Submit and log it as submitted.

## Setup

```bash
git clone https://github.com/notrayhan/jobby-leety.git
cd jobby-leety
opencode   # or claude, codex, gemini, cursor, etc.
```

That's it. Open your CLI in the repo and say *"set me up"* or *"grill me on my application profile."*

The agent copies the templates, creates `application_profile.md` and `applications.json`, and interviews you to fill in your profile. Have your 1-page resume PDF ready in the repo root as `Base_Resume.pdf` (or tell the agent where it is).

The grilling flow is based on Matt Pocock's `grill-me` pattern, adapted for applicants. It asks a round of numbered questions with recommended answers, reads your resume first so you don't retype stuff, and tailors follow-ups to your target role and field. It pushes for real metrics and stories, writes the profile only after you confirm the summary, and leaves `TODO`s instead of inventing details.

`application_profile.md`, `applications.json`, and PDF/DOCX resumes are git-ignored so your personal info stays out of git. If you want to check your setup later, run `./scripts/verify-setup.sh`.

## Using Jobby

Say something like:

> "Find me 5 new-grad SWE roles that match my profile and prep the applications."

Jobby searches live postings that match your profile filters: locations, work style, level, exclusions, and priority signals. It opens each posting to check it is live, skips duplicates, and drops roles that do not fit. Then it picks a batch of 3 to 5, fills the forms with your defaults, and drafts answers from your profile stories. It stops at the final review and waits for your go-ahead before clicking Submit. If a form asks something your profile does not cover, it asks you instead of making it up.

You can still paste a specific job link if you already have one. Applications are tracked through the full lifecycle (`found` → `shortlisted` → `ready_to_submit` → `submitted` → `oa` → `interview` → `offer`), plus dropped roles and recruiter contacts. It can also draft short recruiter outreach and track confirmation and interview emails in Gmail if you connect it.

## Using Leety

Switch to the `leety` agent in OpenCode (or say "act as Leety" in other CLIs) and say:

> "I have an interview with the second company in `applications.json`. Run me through a mock round."

Leety drills high-yield DSA patterns with a 4-tier Socratic hint ladder, covers entry-level system design and CS basics, and rehearses STAR stories from your real experience. Paste a job description and it tailors the prep to that role: stack, 3 to 5 targeted problems, system design prompts, story mapping, and an honest skill-gap plan. Mock rounds get scored on problem solving, communication, code quality, and complexity.

## Other CLIs

- **Claude Code** picks up `CLAUDE.md` and `.claude/skills/`.
- **Codex, Cursor, or any CLI that reads `AGENTS.md`** works from the repo root. Ask it to act as Jobby or Leety.
- **Gemini CLI** picks up `GEMINI.md`.
- **Anything else**: point it at `AGENTS.md` and `.opencode/skills/`.

Skills are project-scoped, so they won't show up in your other repos.

## Make it yours

- Target cities, work style, blocked companies, preferred job sources, and companies to watch: `application_profile.md` Section 4.
- Stories, signature story, and accuracy notes: Section 6.
- Salary, EEO, cover letters, outreach, and batch cadence: Section 7.
- Voice, strengths, and culture-fit details: Section 8.

MIT licensed. See [LICENSE](LICENSE).
