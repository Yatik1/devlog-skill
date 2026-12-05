# devlog — first-time setup

Run only when Step 0 finds no hub and the user agrees. Use the Notion MCP tools.

## 1. Create the hub page

`notion-create-pages` with `"creation_mode": "draft"` (private, workspace level), icon 🧠, title **DevLog**, content:

```
<callout icon="🎯" color="blue_bg">
My engineering log: what I worked on, what broke, and what I learned. Kept small on purpose.
</callout>

| I… | Goes into |
|---|---|
| picked up or finished a task | 📅 Daily Log |
| fixed a bug or improved code | 🐛 Bugs & Fixes |
| learned something (confirmed) | 📚 Learnings |
| started a new project | 📁 Projects |

Use it from Claude: "log this task", "log this bug", "I learned X", "quiz me on pending", "what did I do this week?"

<p color="gray">devlog-hub v1 (marker used by the devlog skill to find this page; keep it)</p>
```

## 2. Create the databases (in this order, under the hub page)

Use `notion-create-database` with `parent.page_id` = the hub page. Area options for every `Area` column:

`'Frontend':pink, 'Backend':blue, 'System Design':purple, 'AI/Agents':orange, 'DevOps':gray, 'Database':brown, 'Testing':green, 'Security':red, 'DSA':yellow`

**📁 Projects** (first: the others relate to it)

```sql
CREATE TABLE ("Project" TITLE, "Context" SELECT('Work':blue, 'Personal':green, 'Learning':purple), "Status" STATUS('Planned':gray:to_do, 'Active':blue:in_progress, 'Paused':yellow:in_progress, 'Done':green:complete), "Areas" MULTI_SELECT(<area options>), "Stack" MULTI_SELECT('Python':blue), "Summary" RICH_TEXT, "Repo" URL, "Started" DATE)
```

Take its `collection://` id as `<projects>`.

**📅 Daily Log**

```sql
CREATE TABLE ("Task" TITLE, "Date" DATE, "Project" RELATION('<projects>', DUAL 'Daily Log'), "Area" MULTI_SELECT(<area options>), "Status" STATUS('To Do':gray:to_do, 'In Progress':blue:in_progress, 'Done':green:complete), "What I Did" RICH_TEXT, "Rating" NUMBER COMMENT '1-5', "Feedback" RICH_TEXT)
```

**🐛 Bugs & Fixes**

```sql
CREATE TABLE ("Issue" TITLE, "Type" SELECT('Bug':red, 'Improvement':green), "Date" DATE, "Project" RELATION('<projects>', DUAL 'Bugs'), "Area" MULTI_SELECT(<area options>), "Status" STATUS('Open':gray:to_do, 'Investigating':blue:in_progress, 'Fixed':green:complete), "Problem" RICH_TEXT, "Root Cause" RICH_TEXT, "Fix" RICH_TEXT, "Lesson" RICH_TEXT)
```

**📚 Learnings**

```sql
CREATE TABLE ("Concept" TITLE, "Date" DATE, "Project" RELATION('<projects>', DUAL 'Learned'), "Area" MULTI_SELECT(<area options>), "Summary" RICH_TEXT, "Quiz" SELECT('Pending':orange, 'Done':green), "Quiz Score" NUMBER FORMAT 'percent', "Next Revisit" DATE)
```

Titles must be exactly `📁 Projects`, `📅 Daily Log`, `🐛 Bugs & Fixes`, `📚 Learnings`. Step 0 matches on them.

## 3. Finish

- Optional: add a "Revise next" table view on Learnings (`SORT BY "Next Revisit" ASC`).
- Ask which project they're working on now and add it to Projects.
- Tell the user the hub is a private page and give the link. They can move it anywhere; the marker keeps it findable. If they move it into a shared teamspace, remind them that others can then read their log.
