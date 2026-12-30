# Jobby

Are you a new SWE student?  
Feeling cooked in this job market?  
Do you own a CLI subscription or API key?

Jobby is a small team of agents that turns your terminal into a job hunt setup. It works natively in [OpenCode](https://opencode.ai) and with other AI CLIs too (see [Other CLIs](#other-clis)).

Instead of one bloated bot doing everything, Jobby splits the work across five agents:

- Jobby (orchestrator): You talk to Jobby. It finds roles that match your rules, plans batches, and hands work to the rest of the team.
- Appsy (form filler): Opens job portals, uploads the tailored resume, fills in your defaults, and always stops before Submit so you can look it over first.
- Resy (resume coach): Critiques your profile and 1-page resume, sharpens weak bullets and stories, and tailors a fresh 1-page resume for every role into `resumes/`.
- Leety (interview coach): Reads your tracker and preps you for those companies with LeetCode patterns, system design basics, and STAR stories from your real experience.
- Maily (inbox watcher): Checks your connected email for confirmations, OA deadlines, recruiter replies, and interview invites, and updates `applications.json`.

## What you need

- Any AI coding CLI with a model subscription or API key set up. OpenCode gives you the full agent picker out of the box.
- A browser tool or browser MCP server connected to your CLI, plus web search, so Jobby can find listings and Appsy can fill portals. If you do not have browser automation connected, they can still find roles, draft answers, and log applications for you to paste in.
- Your 1-page resume as a PDF (`Base_Resume.pdf`).
- Optional: an email MCP server (like Gmail) so Maily can track updates and read email verification codes. SMS or other 2FA gets handed to you to enter.

Use a browser MCP with a persistent profile if you apply on portals that need a login, so your sessions stick around. Appsy pauses at login walls, 2FA, and CAPTCHAs and hands those to you in the browser. Once you clear them and confirm the final review, Appsy clicks Submit and logs it as submitted.

### Setting up MCP servers

Each CLI puts MCP config in a different place (`opencode.jsonc`, `.kiro/settings/mcp.json`, Claude config, etc.), so the easiest way is to let your CLI wire it up:

> "Help me set up a browser MCP server and an email MCP server for this workspace."

Tell it which browser/email you use (for example, Chrome/Brave and Gmail) and it will walk you through adding them for your CLI and OS.

## Setup

```bash
git clone https://github.com/notrayhan/jobby.git
cd jobby
opencode   # or claude, codex, gemini, kiro-cli, cursor, etc.
```

Open your CLI in the repo and say "set me up" or "grill me on my application profile."

The agent copies the starter templates, creates `application_profile.md` and `applications.json`, and walks you through filling in your profile. Put your 1-page resume PDF in the repo root as `Base_Resume.pdf`. If you want email tracking and have an email MCP server connected, it also offers to install Maily's cron job at the end of setup.

All five agents require a filled `application_profile.md` before they do anything. If it is missing or still has placeholders, they stop and ask you to finish setup first (either through the grilling flow or by hand).

`application_profile.md`, `applications.json`, `resumes/`, and PDF/DOCX files are git-ignored so your personal info stays out of git.

### Fill your profile by getting grilled

If you do not want to write `application_profile.md` by hand, say "grill me on my application profile."

Based on Matt Pocock's `grill-me` pattern, it reads your resume first so you do not retype what is already there. Then it asks short rounds of numbered questions with recommended answers, tailored to your target role and field. It pushes for real numbers and stories, writes the file only after you confirm the summary, and leaves `TODO`s instead of making things up.

## How to use it

### 1. Find roles and apply (Jobby + Resy + Appsy)

Say:
> "Find me 5 entry-level SWE roles that match my profile and prepare the applications."

Jobby searches live postings on company and ATS boards, skips duplicates and roles outside your rules, and picks a batch (3 to 5 by default, or whatever batch size you set). For each role, Resy tailors a 1-page resume and saves it under `resumes/`, and Jobby records the path in `applications.json` so you know which version went to each company. Then Appsy opens the portal, uploads that tailored resume, fills in your defaults, drafts answers from your real stories, and stops at the review screen for your OK before clicking Submit.

### 2. Review your profile and resume (Resy)

Say:
> "Critique my profile and base resume. Tell me what is weak."

Resy checks `application_profile.md` for missing stories, thin metrics, weak filters, or generic phrasing, and checks your resume for layout, clarity, and real numbers. It suggests concrete rewrites and asks follow-up questions before editing anything.

### 3. Prep for an interview (Leety)

Say:
> "I have an interview with the first company in applications.json. Run me through a mock round."

Leety checks that company's stack, walks you through DSA patterns with step-by-step hints instead of dumping the answer, covers entry-level system design and CS basics, and rehearses STAR stories from your real experience. Paste any job description and it tailors the prep to that role.

### 4. Track email updates (Maily)

Say:
> "Check my email for any application updates or OAs."

Maily scans your connected inbox for confirmations, OA deadlines, interview invites, and rejections, then updates `applications.json`.

To run Maily automatically on a schedule:

```bash
./scripts/install-maily-cron.sh
```

This adds a weekday cron job at 9am and 5pm. It uses OpenCode with the `maily` agent when installed, or auto-detects `claude`, `codex`, `gemini`, or `kiro-cli`. Set `JOBBY_MAILY_CLI=opencode|claude|codex|gemini|kiro` to pick one, or `JOBBY_MAILY_CMD` to run any other CLI (`$JOBBY_MAILY_PROMPT` holds the prompt). Put persistent settings in `~/.config/jobby/maily.env`, change the schedule with `JOBBY_MAILY_SCHEDULE`, and test with `./scripts/maily-cron.sh --dry-run` or `./scripts/maily-cron.sh`. Logs go to `~/.local/state/jobby/maily.log`.

## Other CLIs

- Kiro (IDE and CLI) picks up `AGENTS.md`, `.kiro/agents/`, and `.kiro/skills/`.
- Claude Code picks up `CLAUDE.md` and `.claude/skills/`.
- Codex, Cursor, and other CLIs that read `AGENTS.md` work from the repo root.
- Gemini CLI picks up `GEMINI.md`.

---

AI assistance was used during development of this project.

All skills and agents stay scoped to this repo, so they will not show up in your other projects.

## Make it yours

- Target cities, work style, blocked companies, and preferred job sources: `application_profile.md` Section 4.
- Stories, signature story, and accuracy notes: Section 6.
- Salary, EEO, cover letters, outreach, batch size, and cadence: Section 7.
- Voice, strengths, and culture-fit details: Section 8.

MIT licensed. See [LICENSE](LICENSE).
