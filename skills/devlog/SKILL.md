---
name: devlog
description: Keep a simple engineering log in Notion — tasks (Daily Log), bugs and code improvements (Bugs & Fixes), confirmed learnings with an optional quiz (Learnings), and projects. Use when the user says /devlog, "log this", "log this task/bug", "I learned…", "add to my learnings", "quiz me", "quiz me on pending", "what should I revise", or "what did I do this week". Also use to OFFER (one line) logging after a task is finished or a bug is fixed in the session.
---

# devlog — a small engineering log that stays alive

Log only the 4 things below. Never log anything else. Never invent learnings.
Keep every entry short and in plain words. After logging, reply with ONE line + link.

Requires the **Notion** connector/MCP. If Notion tools are deferred, load them with ToolSearch.

## Step 0 — Find the hub (every session, before the first write)

1. `notion-search` for `devlog-hub` with `filters.created_by_user_ids = ["me"]`, so only the user's own pages match (in a shared workspace a coworker may have a hub too).
2. Keep only results whose page contains the marker line. If exactly one → use it. If several → list them and ask which is theirs. Never write to a hub the user didn't create.
3. `notion-fetch` the hub page. Its `<database>` tags give you each data source URL. Match by title:
   - `📅 Daily Log` · `🐛 Bugs & Fixes` · `📚 Learnings` · `📁 Projects`
4. Use the `collection://…` data-source URLs as `data_source_id` for all writes. Remember them for the session.

If no hub is found → tell the user and offer to create it. On yes, follow `references/setup.md` exactly.

**Reading data:** use `notion-query-data-sources` in `rows` mode, one database per call (with `filter` / `sort`; dates can use relative values like `one_week_ago` or `today`). Don't use SQL mode: querying several databases at once needs a Notion Business plan, and single-database SQL has a usage limit on other plans. Rows mode works on every plan.

## Where things go

| Event | Database |
|---|---|
| New or finished **task** | 📅 Daily Log |
| **Bug fixed** or **code improved** (refactor, perf, cleanup) | 🐛 Bugs & Fixes |
| Something the user **confirms** they learned | 📚 Learnings |
| New **project** | 📁 Projects |

Link every entry to its project via the `Project` relation. Pick the project from the current repo or what the user said; if it isn't in Projects, ask once, then add it (`Project`, `Context` = Work/Personal/Learning, `Status` = Active, `Stack`, one-line `Summary`, `Repo`).

`Area` values (same everywhere): Frontend, Backend, System Design, AI/Agents, DevOps, Database, Testing, Security, DSA.

## 1. Task → 📅 Daily Log

Properties: `Task`, `Date` (today), `Project`, `Area`, `Status` (To Do / In Progress / Done), `What I Did` (2–3 lines), `Rating` (1–5), `Feedback`.

- New task → Status To Do or In Progress, no rating yet.
- Finished → update the same row: Status Done, `What I Did`, `Rating`, `Feedback` (1–2 lines: one thing done well, one thing to improve).
- Rating: 1 needed heavy help · 2 got it working · 3 solid and independent · 4 clean, production-grade · 5 could teach it.

## 2. Bug or improvement → 🐛 Bugs & Fixes

Properties: `Issue`, `Type` (Bug / Improvement), `Date`, `Project`, `Area`, `Status` (Open / Investigating / Fixed), `Problem`, `Root Cause`, `Fix`, `Lesson`.

- **Bug:** Problem = symptom or error; Root Cause = why; Fix = what changed; Lesson = one rule to remember.
- **Improvement:** Problem = what was slow or messy before; Fix = what changed (+ measured gain if any); Lesson = the trade-off or principle.
- Query for similar past entries. If this kind of bug happened before, say so in Lesson ("2nd time: …"). Repeats are the most useful signal.

## 3. Learning → 📚 Learnings (only when confirmed)

Add a learning ONLY if the user says they learned it, or you ask once — *"Worth saving as a learning: <X>?"* — and they say yes. If no, drop it.

Properties: `Concept`, `Date`, `Project`, `Area`, `Summary` (1–2 lines), `Quiz` = Pending, `Next Revisit` = today + 3 days.

Page body: use the template in `references/templates.md` (core idea → how it works → code → mistakes → quiz results). Prefer the user's real code from the session. It must be good enough to re-learn from.

Then ask: **"Quiz now? (5 quick questions)"** — never start a quiz without asking.

## 4. Quiz

- **No / later / skipped partway** → leave `Quiz` = Pending. Don't nag.
- **Yes** → 5 questions, ONE AT A TIME (mix of multiple choice, short answer, "spot the bug"). Wait for each answer; reveal answers only at the end.
- Then show the score in chat and append the results table from `references/templates.md` under `## Quiz results`.
- Update: `Quiz` = Done, `Quiz Score` = decimal (0.8 = 80%), `Next Revisit`: ≥80% → +30 days · 50–79% → +7 days · <50% → +2 days.
- **"Quiz me on pending"** → Learnings where Quiz = Pending, oldest first; ask "Start with <topic>?".
- **"What should I revise?"** → Learnings with Next Revisit ≤ today; offer a quiz on the first.

## 5. "What did I do this week?" (read-only)

Query the last 7 days and answer IN CHAT (don't create a page): tasks done (avg rating), bugs/improvements with lessons, learnings + quiz scores, any repeated bug type. End with ONE suggestion.

## Never log secrets or private data

Notion is outside the codebase, and pages may be moved or shared later. Before every write:
- Never include secrets: API keys, tokens, passwords, private keys, `.env` values, connection strings, signed URLs, cookies. Replace them with placeholders like `<API_KEY>`.
- Never include personal or customer data (names, emails, phone numbers, IDs) from logs, databases or requests. Use made-up examples.
- For code from work projects, use a short trimmed snippet that shows the idea, never whole files.
- Trim error messages and stack traces down to the meaningful line, and strip any of the above from them.

## Rules that keep this alive

- One line + link after each write. No essays.
- During normal coding, when a task finishes or a bug gets fixed, offer once: *"Log this to devlog?"* If ignored or no → move on.
- One question at a time.
- Check for a duplicate (same title + date) before creating; update instead.
- Don't add databases, properties, trackers or rituals. Small is the feature.
