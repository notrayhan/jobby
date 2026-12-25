# Jobby & Leety

Are you a new SWE student?  
Feeling cooked in this job market?  
Do you own a CLI subscription or API key?

Jobby & Leety is a two-agent setup that turns your terminal into a job hunting duo. It's native to [OpenCode](https://opencode.ai) and works with other CLIs too (see [Other CLIs](#other-clis)).

- **Jobby** finds roles that match your rules, fills out applications, uploads your resume, drafts answers in your voice, and tracks everything in `applications.json`. It always stops before Submit so you can check the form first.
- **Leety** reads that tracker and gets you ready for interviews: LeetCode patterns, system design, CS basics, and STAR answers built from your real projects.

## What you need

- Any AI coding CLI with a model subscription or API key set up (OpenCode gives you the full `jobby` / `leety` agent picker).
- A browser tool or browser MCP server connected to your CLI so Jobby can navigate job portals. No browser hookup? It can still check roles, draft answers, and log applications for you to paste in.
- Your 1-page resume as a PDF.
- Optional: email MCP access so Jobby can read email verification codes and track confirmations. SMS or other 2FA gets handed to you to enter.

Use a browser MCP with a persistent profile if you're logging into portals so sessions stick around. Jobby pauses at login walls, 2FA, and CAPTCHAs and hands those to you in the browser. Once you clear it and confirm the final review, Jobby can click Submit and log it as submitted.

## Setup

```bash
git clone https://github.com/notrayhan/jobby-leety.git
cd jobby-leety
cp templates/application_profile.template.md application_profile.md
cp templates/applications.template.json applications.json
```

Fill in `application_profile.md` (or let the bot grill you, below), then drop your 1-page PDF resume in the root folder as `Base_Resume.pdf`. The template tracker has sample entries you can keep or delete.

```bash
./scripts/verify-setup.sh
opencode   # or claude, codex, gemini, cursor, etc.
```

`application_profile.md`, `applications.json`, and PDF/DOCX resumes are git-ignored so your personal info stays out of git.

### Fill your profile by getting grilled

Don't feel like writing the profile by hand? Start your CLI in the repo and say *"grill me on my application profile."*

It's based on Matt Pocock's `grill-me` pattern, adapted for applicants. It asks a round of numbered questions with recommended answers, reads `Base_Resume.pdf` and `applications.json` first so you don't retype stuff, and tailors follow-ups to your target role and field. It pushes for real metrics and stories, writes the profile only after you confirm the summary, and leaves `TODO`s instead of inventing details.

## Using Jobby

Paste a posting and say:

> "Here's a job posting: `https://jobs.example.com/swe-new-grad`. Check it against my filters and prepare the application."

Jobby checks your filters (skips duplicates, 3+ YOE, staffing agencies, excluded companies, wrong locations/work style), optionally tailors your resume, fills the form with your defaults, and drafts answers from your profile stories. Then it stops at the final review and waits for your go-ahead before clicking Submit. If a form asks something your profile doesn't cover, it asks you instead of making it up.

Applications are tracked through the full lifecycle (`found` → `shortlisted` → `ready_to_submit` → `submitted` → `oa` → `interview` → `offer`), plus dropped roles and recruiter contacts. It can also draft short recruiter outreach and track confirmation/interview emails in Gmail if you connect it.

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

- Target cities, work style, and blocked companies: `application_profile.md` Section 4.
- Stories, signature story, and accuracy notes: Section 6.
- Salary, EEO, cover letters, outreach, and batch cadence: Section 7.
- Voice, strengths, and culture-fit details: Section 8.

MIT licensed. See [LICENSE](LICENSE).
