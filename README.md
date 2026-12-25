# Grad Job Hunt & Interview Prep Assistant

A dual-agent AI workspace designed for new-grad software engineers. It automates repetitive job application tasks, enforces a human confirmation stop before submission, and turns your application history into customized technical interview practice.

Built for [OpenCode](https://opencode.ai).

---

## Why I Made This

Job hunting as a new graduate is frustrating:
1. **Repetitive Form Fatigue:** You type the same contact info, education, and work authorization answers into dozens of job portals.
2. **Scattered Tracking:** It is easy to forget which companies you applied to, which tech stacks they use, and what answers you wrote.
3. **Generic Interview Prep:** Most candidates practice random LeetCode questions that have nothing to do with the specific companies currently in their interview pipeline.

This project solves all three problems by combining two specialized AI agents around a single, shared JSON state file.

---

## Architecture & How It Works

This repository defines two specialized agents that share the same directory:

```text
├── applications.json         <-- Shared application database (JSON state)
├── application_profile.md    <-- Your background, story bank, and hard filters
├── Base_Resume.pdf           <-- Your 1-page baseline resume
└── .opencode/
    └── agents/
        ├── jobby.md          <-- Agent 1: The Application Hunter & Tracker
        └── leety.md          <-- Agent 2: The Interview Prep Coach
```

### 1. Jobby (The Application Hunter)
* **Filters Roles:** Evaluates job postings against your strict rules (e.g., skips 3+ YOE, staffing agencies, or unwanted locations).
* **Drafts Honest Answers:** Draws answers directly from your pre-written STAR story bank. It never fabricates experience or metrics.
* **Human-in-the-Loop Stop:** Fills forms through the final review screen, then **stops** and prompts you to verify everything before clicking submit.
* **Logs State:** Automatically updates `applications.json` with the company name, role, tech stack, and link.

### 2. Leety (The Interview Coach)
* **Company-Specific Prep:** Reads `applications.json` to see where you applied. If you have an interview with Company X, Leety tailors mock questions to their tech stack.
* **Socratic DSA Drilling:** Drills core coding patterns (Two Pointers, Sliding Window, Trees, Dynamic Programming) using progressive hints rather than giving away solutions.
* **STAR Behavioral Practice:** Rehearses behavioral questions using the real projects and metrics listed in your profile.

---

## Getting Started

### 1. Clone the Repository
```bash
git clone https://github.com/your-username/grad-job-hunt-assistant.git
cd grad-job-hunt-assistant
```

### 2. Add Your Information
To make the agents work for you, add three files (templates provided):

1. **Create your application profile:**
   ```bash
   cp templates/application_profile.template.md application_profile.md
   ```
   Open `application_profile.md` and fill in your education, work authorization, targeting filters, and 2–4 project stories.

2. **Initialize your tracker:**
   ```bash
   cp templates/applications.template.json applications.json
   ```

3. **Add your baseline resume:**
   Place your 1-page PDF resume in the root folder as `Base_Resume.pdf`.

### 3. Run OpenCode
Start OpenCode inside the project directory:
```bash
opencode
```

* **By default**, the workspace starts as **Jobby**. Paste a job posting URL and say:
  > *"Prepare an application for this role."*
* **To switch to Leety for interview prep**, select the `leety` agent and say:
  > *"I have an interview next week for the first company in applications.json. Let's do a mock technical round."*

---

## Privacy & Security

* **Never commit personal PII:** `application_profile.md`, `applications.json`, and `*.pdf` files are listed in `.gitignore` by default.
* **Zero Credential Storage:** The agents never ask for or store passwords. If an application requires a login or CAPTCHA, complete that step manually in your browser, then let the agent resume.
