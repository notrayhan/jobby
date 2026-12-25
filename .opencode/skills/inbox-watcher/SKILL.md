---
name: inbox-watcher
description: Inbox scanning and application status tracker for Maily. Searches connected email for confirmations, assessment deadlines, interview invites, and rejections, and logs them in applications.json.
---

# Inbox Watcher & Application Tracking Skill

This skill defines the standardized workflow for checking connected email accounts (e.g. Gmail) for job application activity and syncing state into `applications.json`.

---

## 1. Input Sources & Grounding

Always read:
- **`applications.json`**: Current application records, company names, and active status values.
- **`application_profile.md`**: Candidate email address and notification preferences.

---

## 2. Search & Classification Protocol

When scanning the inbox:
1. **Search Recent Email Traffic:**
   - Search for messages from employers logged in `applications.json`.
   - Search for high-signal phrases: `"application received"`, `"assessment"`, `"HackerRank"`, `"CodeSignal"`, `"interview"`, `"next steps"`, `"regret to inform"`.
2. **Classify Status Updates:**
   - **Confirmation:** Update status from `ready_to_submit` to `submitted`.
   - **Online Assessment (OA):** Update status to `oa`. Parse deadline into `notes` and `assessment_deadline`.
   - **Interview Invitation:** Update status to `interview`. Record round details in `notes`.
   - **Rejection:** Update status to `rejected`.
   - **Offer:** Update status to `offer`.
3. **Log State in `applications.json`:**
   - Update matching records, timestamps, and set `last_updated`.
   - Never write passwords, verification codes, or full email bodies to disk.
4. **Action Alerts:**
   - Alert the user or orchestrator only when immediate action is needed (e.g. an assessment due date or interview scheduling request).
