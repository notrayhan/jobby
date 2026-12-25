# Jobby & Leety

Are you a new SWE student?  
Feeling cooked in this job market?  
Do you own a CLI subscription or API key?

Jobby & Leety is a two-agent setup that turns your terminal into a job hunting duo. It works natively in [OpenCode](https://opencode.ai) and should also work with any CLI that reads `AGENTS.md` or `SKILL.md` skills.

- **Jobby** finds roles that match your rules, fills out applications, uploads your resume, drafts answers that sound like you, and logs everything in a tracker. It always stops before Submit so you can check the form first.
- **Leety** reads that tracker and gets you ready for interviews: LeetCode patterns, system design, CS basics, and behavioral answers built from your real projects.


## What you need

- Any AI coding CLI you already use. OpenCode gives you the full `jobby` and `leety` agent picker out of the box.
- A model subscription or API key set up in your CLI. Use whatever provider you vibe with.
- A browser tool or browser MCP server connected to your CLI so Jobby can actually click around job portals.
- Your 1 page resume as a PDF.
- Optional: email tool/MCP access so Jobby can read email verification codes and track confirmations. If a portal sends 2FA by SMS or something else, Jobby just pauses and asks you to enter it.

A note on browser automation: Jobby uses your CLI's browser tools to open portals, upload your resume, and fill forms. If you're applying through portals with logins, use a browser MCP with a persistent profile so your session cookies stick around. Don't save passwords in the repo or chat. No browser automation hooked up? Jobby can still check the role, draft your answers, and log the application, then tell you exactly what to paste where. If a portal hits you with a login wall, 2FA prompt, or CAPTCHA, Jobby pauses and hands that part to you in the browser. Once you clear it and confirm the final review, Jobby can hit Submit and log it as submitted.

That's the whole setup. You put in your info, Jobby and Leety handle the annoying parts.

## How it works

Both agents share two local files as the source of truth:

```text
jobby-leety/
├── application_profile.md         <-- You fill this in: identity, filters, skills, STAR stories, voice
├── applications.json              <-- Shared tracker: companies, roles, stacks, status
├── Base_Resume.pdf                <-- Your 1-page baseline resume
├── opencode.jsonc                 <-- Registers the OpenCode agents + default agent
├── AGENTS.md                      <-- Workspace rules and safety guardrails (all CLIs)
├── CLAUDE.md / GEMINI.md          <-- Context pointers for Claude Code / Gemini CLI
├── templates/                     <-- Copy-paste starter templates
│   ├── application_profile.template.md
│   ├── applications.template.json
│   └── Base_Resume.template.md
├── .opencode/
│   ├── agents/
│   │   ├── jobby.md               <-- Agent 1: application assistant
│   │   └── leety.md               <-- Agent 2: interview coach
│   └── skills/                    <-- Project-scoped skills (only active inside this repo)
│       ├── job-search/SKILL.md    <-- Jobby's application workflow
│       ├── interview-coach/SKILL.md <-- Leety's coaching workflow
│       └── profile-grill/SKILL.md <-- Interactive setup that fills your profile by grilling you
├── .claude/skills/                <-- Thin skill wrappers for Claude Code discovery
├── scripts/
│   └── verify-setup.sh            <-- Checks your setup before you start
└── LICENSE                        <-- MIT
```

Jobby applies and logs. Leety sees what's in your pipeline and preps you for those exact companies.

```text
application_profile.md  ──►  JOBBY  ──►  fills portal + pauses for your OK
                                 │
                                 ▼
                          applications.json  ──►  LEETY  ──►  mock rounds for that pipeline
```

### Using another CLI

OpenCode gets you native `jobby` and `leety` agents and auto-discovers the project skills. If you use something else:

- **Claude Code** picks up `CLAUDE.md` and the `.claude/skills/` wrappers automatically.
- **Codex, Cursor, or any CLI that reads `AGENTS.md`** works from the repo root. Tell it to "act as Jobby" or "act as Leety" and it follows the rules and skills.
- **Gemini CLI** picks up `GEMINI.md`, which points to `AGENTS.md`.
- **Anything else** can read `AGENTS.md` and `.opencode/skills/job-search/SKILL.md` (or `.opencode/skills/interview-coach/SKILL.md`).

All the skills stay scoped to this repo, so they won't show up in your other projects.

### Fill your profile by getting grilled

Don't feel like writing `application_profile.md` by hand? Start your CLI in the repo and say "grill me on my application profile."

It's based on Matt Pocock's `grill-me` pattern, adapted for job applicants. It asks a round of numbered questions with a recommended answer, waits for you to confirm or correct them, then asks the next round based on what you said. Before starting it reads `Base_Resume.pdf` and `applications.json` so you aren't retyping stuff it can already find. Questions adapt to your target role and field (backend, frontend, security, systems, data/ML, and so on) and push for real metrics and stories instead of vague answers. It only writes the profile after you confirm the summary, and it won't invent details—unknowns stay as `TODO`s.

## Setup

### 1. Clone it

```bash
git clone https://github.com/notrayhan/jobby-leety.git
cd jobby-leety
```

### 2. Copy the templates

```bash
cp templates/application_profile.template.md application_profile.md
cp templates/applications.template.json applications.json
```

The tracker template has sample applications, a contact, a dropped role, and the full status flow. Keep them as examples or delete them as you add real ones.

### 3. Fill in your info

The agents only work as well as you're willing to make them work. Be as detailed as you can in `application_profile.md`: real metrics, real stories, real filters, your real voice. Jobby and Leety can't read your mind, and they're built not to make stuff up. The more honest detail you give them, the better your answers and mock rounds will be.

Don't feel like filling out the template by hand? Use the grilling flow above: start your CLI and say *"grill me on my application profile."*

Or just open `application_profile.md` and fill in:

- Contact details and education
- Work authorization (US citizen, green card, visa, EU passport, etc.)
- Target locations and work style (in-office / hybrid / remote)
- Companies or roles you refuse to apply to
- Resume rules and skills you actually know vs skills you only "sort of" know
- 2 to 4 real project or internship stories in STAR format, plus your signature story and accuracy notes
- Salary, EEO, cover letter, outreach, and batch preferences
- Your voice, core strengths, and interests for culture-fit prompts

Then drop your 1 page PDF resume in the root folder as:

```text
Base_Resume.pdf
```

Not sure how to format it? Check `templates/Base_Resume.template.md`.

### 4. Check your setup

```bash
./scripts/verify-setup.sh
```

### 5. Run your CLI

```bash
opencode   # or claude, codex, gemini, cursor, etc.
```

In OpenCode, Jobby is the default agent. In other CLIs, say "act as Jobby" and paste a job URL. Let it cook.

## Using Jobby

Paste a posting and say something like:

> "Here's a job posting: `https://jobs.example.com/swe-new-grad`. Check it against my filters and prepare the application."

Here's what Jobby does:

1. **Checks your filters.** Skips duplicates, 3+ YOE roles, staffing agencies, excluded companies, and roles that don't match your locations or work style. Works in batches of 3 to 5.
2. **Tailors your resume if you ask.** Keeps it 1 page, metric-driven, and 100% honest based on your baseline resume and profile rules.
3. **Fills the form.** Uploads `Base_Resume.pdf` and fills your info, work auth, EEO defaults, and salary defaults.
4. **Drafts real answers.** Pulls from your `application_profile.md` stories and voice. If a form asks something your profile doesn't cover, it asks you instead of making it up.
5. **Stops before Submit.** Shows you a summary of everything filled and drafted, then waits for your go-ahead.
6. **Logs it.** Tracks the whole lifecycle in `applications.json` (`found` → `shortlisted` → `ready_to_submit` → `submitted` → `oa` → `interview` → `offer`), plus dropped roles and recruiter contacts.
7. **Optional extras.** Drafts short recruiter outreach for select roles, and can track confirmation and interview emails in Gmail if you connect it.

Logins, 2FA, and CAPTCHAs get handed back to you in the browser. Jobby never stores passwords or tries to bypass human checks.

## Using Leety

Switch to the `leety` agent in OpenCode, then say:

> "I have an interview with the second company in `applications.json`. Run me through a mock round."

Leety does a few things:

1. **Reads your pipeline.** Checks `applications.json` for the company, role, tech stack, and deadlines.
2. **Drills DSA patterns.** Arrays & Hashing, Two Pointers, Sliding Window, Monotonic Stack, Binary Search, Linked Lists, Trees, Tries, Heaps, Backtracking, Graphs, DP, Greedy, and Intervals. Uses a 4-tier Socratic hint ladder instead of dumping the answer.
3. **Practices system design and CS basics.** APIs, caching, message queues, databases, concurrency, networking, testing, and security fundamentals.
4. **Rehearses STAR stories.** Uses your real experiences and signature story from `application_profile.md`, not invented ones.
5. **Tailors to a role or JD.** Paste a job description and Leety pulls out the stack, recommends 3 to 5 targeted problems, maps your best stories to their values, and offers a mock round in that company's format.
6. **Scores the mock round.** Gives quick feedback on problem solving, communication, code quality, and complexity, plus 1 to 3 concrete improvements.

If you mention a skill gap like Go or SQL, Leety is honest about it and gives you a short ramp-up plan. You pick the coding language.

## Privacy

Your personal info stays out of git by default. `.gitignore` already covers:

- `application_profile.md`
- `applications.json`
- `*.pdf` and `*.docx`

So you can push this repo publicly without leaking your life story.

- **No credentials stored.** Jobby never asks for or saves passwords.
- **No fabricated experience.** Both agents are instructed to stay grounded in your profile.
- **No auto-submit.** Jobby always pauses before the final Submit button.

## Make it yours

- Change your target cities, work style, or blocked companies in `application_profile.md` Section 4.
- Add new STAR stories, your signature story, or accuracy notes in Section 6.
- Update salary ranges, EEO defaults, cover letter policy, outreach, and batch cadence in Section 7.
- Tweak your voice, core strengths, and culture-fit details in Section 8.

## Contributing

Issues and PRs welcome. If you improved a prompt or fixed a weird ATS edge case, share it.

MIT licensed. See [LICENSE](LICENSE).
