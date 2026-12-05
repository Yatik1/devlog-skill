# devlog

A small engineering log that Claude keeps for you in **Notion**, so you remember what you built, what broke, and what you learned.

It tracks only four things:

| When you… | It goes into |
|---|---|
| pick up or finish a **task** | 📅 **Daily Log**: what you did, plus a 1–5 rating and short feedback from Claude |
| fix a **bug** or **improve code** | 🐛 **Bugs & Fixes**: problem → root cause → fix → lesson |
| **learn** something (you say so, or confirm when Claude asks) | 📚 **Learnings**: notes you can re-learn from, plus an optional quiz |
| start a **project** | 📁 **Projects**: every entry links back to it |

Nothing else. It's deliberately small so you keep using it.

## How it feels

```text
you:    log this bug — refresh endpoint crashed comparing naive and aware datetimes
claude: Logged to 🐛 Bugs & Fixes → "Naive vs aware datetime in /auth/refresh" (link)

you:    I learned how Redis Streams consumer groups work
claude: Saved to 📚 Learnings (link). Quiz now? (5 quick questions)
you:    later
claude: OK, marked Pending.

you:    quiz me on pending
claude: Start with "Redis Streams consumer groups"? …

you:    what did I do this week?
claude: 6 tasks done (avg 3.5/5), 3 bugs (2× async mistakes), 2 learnings…
```

**Quizzes:** Claude always asks before starting one. It asks 5 questions, one at a time. The results go into the learning page: your answer, the correct answer, ✅/❌, and a one-line explanation. The score sets the next revisit date (80%+ → 30 days, 50–79% → 7 days, below 50% → 2 days). Declined or skipped quizzes stay **Pending**.

## Requirements

- Claude Code, the Claude desktop app, or claude.ai
- The **Notion** connector enabled. On claude.ai: Settings → Connectors → Notion. In Claude Code it comes with your claude.ai login; otherwise add the Notion MCP server with `/mcp`.

## Install

### Option A: Claude Code plugin (easiest)

```text
/plugin marketplace add Yatik1/devlog-skill
/plugin install devlog@devlog
```

### Option B: Claude Code skill (clone + link)

```bash
git clone https://github.com/Yatik1/devlog-skill.git
cd devlog-skill
./install.sh          # symlinks into ~/.claude/skills/devlog (git pull to update)
# or ./install.sh --copy
```

### Option C: claude.ai / Claude desktop

```bash
./package.sh          # builds devlog.zip
```

Upload `devlog.zip` in **Settings → Capabilities → Skills**.

## First run

Type `/devlog` or say *"log this task"*. If Claude can't find your hub, it offers to create one:

- a private Notion page called **DevLog**
- the 4 databases above, linked to each other

You can move or rename the page. The skill finds it through a small grey `devlog-hub v1` marker line on the page, so keep that line. It only looks at pages **you** created, so a coworker's DevLog in a shared workspace won't be picked up; if you have more than one, Claude asks which to use.

## Commands (just talk naturally)

| Say | What happens |
|---|---|
| `log this task` / `I'm starting on X` | Daily Log entry (rated when done) |
| `log this bug` / `log this improvement` | Bugs & Fixes entry |
| `I learned X` | Learning page + "Quiz now?" |
| `quiz me on pending` | Works through skipped quizzes |
| `what should I revise?` | Learnings due for review |
| `what did I do this week?` | Summary in chat (no new page) |

While you code, Claude may offer once: *"Log this to devlog?"* Ignore it if you don't want to.

## Repo layout

```text
skills/devlog/SKILL.md              # the skill: rules and flows
skills/devlog/references/setup.md   # how the Notion hub and databases are created
skills/devlog/references/templates.md
.claude-plugin/                     # plugin + marketplace manifests
install.sh / package.sh
```

## Customising

Edit `skills/devlog/SKILL.md`, for example to change the Area list, the rating scale, or the quiz length. Keep property names in sync with `references/setup.md`.

## Privacy

Everything is stored in **your** Notion workspace through your own connector. The skill has no server and sends no telemetry.

Keep in mind:

- Whatever you log (code snippets, error messages, project names) is stored in Notion. If your employer has rules about where work code may live, check them before logging work projects.
- The skill tells Claude never to write secrets (keys, tokens, passwords, `.env` values, connection strings) or personal/customer data into Notion, and to keep work code to short trimmed snippets. Still glance at entries before sharing the page.
- The hub is created as a private page. Moving it into a shared teamspace makes your log visible to that team.

## License

MIT
