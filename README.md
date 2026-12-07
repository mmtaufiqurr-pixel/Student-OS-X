# STUDENT OS X — Ultra Ultimate Edition (v5.0)

**Autonomous Student Intelligence, Global Opportunity, Academic Mastery & Personal Development Headquarters**

Student OS X is **not** another study planner, reminder bot, or generic chatbot wrapper. It is a lightweight, offline-first, privacy-by-default **personal intelligence headquarters** engineered to run smoothly on constrained hardware (8 GB RAM laptops, Windows 11 Pro / WSL2 / Kali Linux, and AMOLED Android devices) while enforcing strict verification, full Cost-of-Attendance (COA) scholarship analysis, spaced-repetition academic mastery, and 17-domain rolling 72-hour intelligence coverage.

---

## Core Architecture

```mermaid
flowchart TB
    CLI["Rich CLI (studentosx)"] --> CMD["19-Command Router"]
    WEB["AMOLED True-Black Web HQ (FastAPI)"] --> CMD
    LLM["Hardware-Aware LLM Router (Offline / Ollama 3B / Claude / Gemini)"] --> CMD

    CMD --> RANK["100-Pt Opportunity Ranker + COA Trap Detector"]
    CMD --> VER["7-Stage Verification & SHA-256 Change Detection"]
    CMD --> ACAD["SSC 2027 Academic Engine (SM-2 + Mastery Gate + 8h Sleep Guard)"]
    CMD --> RQ["17-Domain 72h Rolling Research Queue (Asia/Dhaka)"]
    CMD --> DEC["9-Step Decision Framework + /audit + /next-action"]

    RANK --> DB[("SQLite 3 WAL — 15 Core Tables + Extensions")]
    VER --> DB
    ACAD --> DB
    RQ --> DB
    DEC --> DB

    DB --> VAULT["SecurityVault (Fernet + PBKDF2 Encrypted Backups & PII Redaction)"]
    DB --> ICS["Opt-In Calendar (.ics Asia/Dhaka) & Honest Integration Status"]
```

---

## Why This Architecture?

| Design Constraint | Engineering Implementation |
| :--- | :--- |
| **8 GB DDR5 RAM / No Dedicated GPU** | Zero heavy runtime overhead (~35 MB RAM). Pure Python + SQLite WAL + zero-build Vanilla JS AMOLED UI. `HardwareAwareLLMRouter` automatically blocks `>=14B` local Ollama models on `<=8 GB` RAM hosts and defaults to `qwen2.5-coder:3b` or selective API routing. |
| **Zero Hallucinated Deadlines** | Watchlist entries default to `REQUIRES VERIFICATION`. `CONFIRMED ELIGIBLE` is programmatically gated on Tier 1–2 source verification of nationality, age, and grade compatibility. |
| **Funding Before Prestige** | Built-in Complete Cost-of-Attendance (`CostOfAttendance`) analyzer computes tuition, dorm, meals, flights, visa, insurance, and stipends — explicitly flagging **Tuition-Only Traps** with high hidden living costs. |
| **Sustainability Over Burnout** | Daily study schedule generator enforces a non-negotiable `>= 8.0h` sleep window in `Asia/Dhaka (UTC+6)` and requires independent explanation + `>= 80%` timed accuracy before marking any chapter mastered. |
| **Privacy-by-Default (Public Repo Safe)** | `.gitignore` blocks `.env`, `data/*.db`, `config/profile.local.yaml`, and `secrets/`. Includes AES/Fernet encrypted local backup/restore (`studentosx backup`) and outbound LLM PII redaction. |
| **Honest Automation** | Never pretends background daemons, Google Calendar, or Gmail are connected unless explicitly configured. Ships ready-to-install WSL2 `cron` and Windows Task Scheduler templates. |

---

## Quick Start (Under 60 Seconds)

```bash
# 1. Clone and enter repository
git clone https://github.com/mmtaufiqurr-pixel/Student-OS-X.git
cd student-os-x

# 2. Create virtual environment & install
python3 -m venv .venv
source .venv/bin/activate        # On Windows PowerShell: .venv\Scripts\Activate.ps1
pip install -e .

# 3. Initialize 15-table SQLite database with grounded baseline
studentosx init --demo

# 4. Run your first HQ dashboard & system audit in terminal
studentosx cmd "/dashboard"
studentosx cmd "/next-action"
studentosx cmd "/audit"

# 5. Launch the AMOLED True-Black Web HQ
studentosx serve --host 127.0.0.1 --port 8787
# Open http://127.0.0.1:8787
```

---

## All 19 System Commands

Available via CLI (`studentosx cmd "<command>"`), REST API (`POST /api/command`), and the Web HQ Command Terminal:

| Command | Function | Command | Function |
| :--- | :--- | :--- | :--- |
| `/dashboard` | Full 4-pillar HQ overview | `/applications` | 12-item application pipeline |
| `/opportunities` | Ranked opportunities (100-pt score) | `/study` | Sustainable daily timetable (>=8h sleep) |
| `/scholarships` | Fully funded scholarship focus + COA | `/exam-analysis` | SSC 2027 baseline vs verified mastery |
| `/admissions` | Grades 11–12 international pathways | `/portfolio` | Verified achievements vs explored-only |
| `/competitions` | Olympiads & hackathons (historical separated) | `/weekly-review` | 12-area Weekly Strategic Review |
| `/research` | Reproducible research projects & logs | `/daily-report` | Daily Intelligence Report (Sections A–J) |
| `/ai-roadmap` | 19-track free-first AI & CS roadmap | `/financial` | Ethical finance & conflict guardrails |
| `/courses` | Depth vs certificate credibility ranking | `/audit` | Missing verifications & system health |
| `/communities` | Verified & scam-checked networks | `/next-action` | Single highest-leverage action right now |
| `/deadlines` | Asia/Dhaka (UTC+6) deadline tracker | | |

---

## 15-Table Relational Persistence (`src/student_os_x/db/schema.sql`)

1. `student_profile` — Identity, timezone, hardware profile, financial conflict flag
2. `academic_performance` (+ `chapter_mastery`) — All 13 SSC subjects, SM-2 spaced repetition, mastery gates
3. `opportunities` — All 36 specification fields, 11 statuses, 7-stage pipeline
4. `scholarships` — Complete Cost-of-Attendance breakdown
5. `applications` — 12-item admissions checklist & authorization flag
6. `deadlines` — Asia/Dhaka UTC+6 deadline tracker
7. `competitions` — Historical vs upcoming separation
8. `courses` — Free-first technical depth vs certificate credibility
9. `research_projects` — Reproducibility & experiment logs
10. `communities` — Moderation & scam-risk verification
11. `achievements` — Strict separation of `VERIFIED_ACHIEVEMENT` vs `EXPLORED_ONLY`
12. `documents` — Metadata & SHA-256 checksums (zero raw secrets)
13. `daily_reports` — Persisted Sections A–J daily reports
14. `weekly_reviews` — Persisted Weekly Strategic Reviews
15. `sources_verification_history` — Tier 1–5 hierarchy + SHA-256 change detection & notification deduplication

Plus intelligence extensions: `research_queue` (17 domains / 72h rolling coverage), `ai_cs_roadmap` (19 tracks), and `audit_log`.

---

## Running Tests

```bash
PYTHONPATH=src python3 -m unittest discover -s tests -v
```

---

## Seven Uncompromisable Rules Enforced in Code

1. Never fabricate scholarships or application deadlines.
2. Never recommend an opportunity without checking actual eligibility.
3. Never confuse a tuition scholarship with a fully funded scholarship.
4. Never sacrifice SSC performance for unnecessary extracurricular activities.
5. Never collect hundreds of certificates instead of developing real skills.
6. Never send repetitive notifications about unchanged information.
7. Never pretend an automation or background research process is running unless genuinely configured.

---

## License

MIT License — see [LICENSE](LICENSE).
