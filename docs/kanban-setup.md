# Kanban setup (GitHub Projects)

Kanban is your team's shared workspace: simple, visual, one source of truth.

## 1. Create the board
Repository → **Projects** → **New project** → template **Board** → **Create project**.

## 2. Invite teammates
Project → **⋯** (top right) → **Settings** → **Manage access** → add teammates by GitHub handle and change their role from *Write* to **Admin**.
Also add them as collaborators on the repository itself.

## 3. Columns
Edit the *Status* field to end up with:

| Column | Meaning |
| --- | --- |
| 🧩 Backlog | ideas and future tasks |
| ▶️ To Do | ready to start soon |
| 🔧 In Progress | being worked on right now |
| 🧱 Review | waiting for input or feedback (also use the `blocked` label + tag a teammate when stuck) |
| ✅ Done | completed |

Keep lists short. Archive old cards once fully done.

## 4. Milestones (repository, not project)
Repository → **Issues** → **Milestones** → **New milestone** (title, due date, description).
`scripts/setup.sh` creates: Kick-off, M1 Baseline, M2 Draft slides, M3 Error analysis, M4 Final presentation, Retrospective.

## 5. Issues (cards)
In the project: **Add item** → title → **Create new issue** → pick a template. Always set: **assignee**, **milestone**, **labels**.
Tip: Project view → ⚙️ **View** → select fields to show Repository, Assignees, Milestone, Labels.

## 6. Labels
Created from `.github/labels.yml`: `eda`, `modeling`, `evaluation`, `presentation`, `planning`, `must-have`, `nice-to-have`, `blocked`, `decision`.

## 7. Keep it updated
- Move cards as work progresses; update at least **twice a day** and before milestones.
- Stuck? Move to Review, add `blocked`, tag a teammate.
- Use comments for quick notes and file links.
- End every workday with: *what's done, next, blocked?*

## 8. Wrap up before presenting
1. All **must-have** cards in Done.
2. Leftover nice-to-haves → mention as future work.
3. Add the **Retrospective** card: "What challenge did we face? How did we overcome it?"
