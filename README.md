# ML Project Template (Product-focused ML team)

A ready-to-use GitHub template for a short, team-based ML project (2–5 people, ~5 days) that practices **project management** alongside **modeling**: objective + KPI, Kanban, stand-ups, milestones, a final presentation and a retrospective.

> Subject and teammates not decided yet? Fine. "Choose a topic" is the first card on the board.

## Quick start

1. **Use this template** (or copy these files into a new repo). Make the repo private if you like.
2. **Invite teammates**: repo → Settings → Collaborators. For the Project board: Project → ⋯ → Settings → Manage access (give **Admin**).
3. **Create labels, milestones and starter issues** in one go (needs the [GitHub CLI](https://cli.github.com/) and `gh auth login`):
   ```bash
   ./scripts/setup.sh 2026-12-07        # pass the project's Day 1 date (YYYY-MM-DD)
   ```
   Or do it by hand using `.github/labels.yml` and `docs/kanban-setup.md`.
4. **Create the Kanban board**: follow [`docs/kanban-setup.md`](docs/kanban-setup.md), then add the created issues to it.
5. **Day 1**: pick a topic, write the Objective + KPI card, assign roles, hold the first stand-up.

## Repo layout

```
.github/
  ISSUE_TEMPLATE/      cards for objective, ML tasks, PM tasks, user stories, decisions, reflection
  labels.yml           label set (ML stage, priority, status)
  pull_request_template.md
docs/
  kanban-setup.md      board, columns, milestones, labels step by step
  standup-template.md  10-minute stand-up + notes format
  retrospective-guide.md
  decision-log.md      key decisions and why
  milestone-updates.md async update template
scripts/
  setup.sh             creates labels, milestones, starter issues
notebooks/  data/  src/  presentation/    your work goes here
```

## The purpose

You're not just training a model, you're running a full ML project: define what success means, plan and prioritize together, track progress and unblock early, reflect on what worked.

## Timeline

| Day | Milestone | PM focus | Expected output |
| --- | --- | --- | --- |
| Day 1 | Kick-off | Objective & KPI, Kanban board, roles, first stand-up | Objective card ready |
| Day 2 (noon) | M1: Baseline | Baseline model + metric; discuss blockers in stand-up | Kanban updated + metric noted |
| Day 3 (noon) | M2: Draft slides | Draft slides + stakeholder simulation | Slide draft + feedback |
| Day 3 (16:00) | M3: Error analysis | Error analysis & reflection | Error notes card |
| Day 4–5 | M4: Final presentation | Deliver results + reflection card | Slides + Reflection card |
| Next week (Wed) | Retrospective | Review teamwork and process | Retro notes (60 min) |

## Must-have PM tasks

- [ ] **1. Objective & KPI**: one sentence: what problem, how do we measure success? → "🎯 Project Objective + KPI" card
- [ ] **2. Kanban board** set up and kept current (Backlog → To Do → In Progress → Review → Done)
- [ ] **3. Daily stand-ups** (max 10 min) → [`docs/standup-template.md`](docs/standup-template.md)
- [ ] **4. Milestone updates**: short chat message at baseline, slides, error analysis → [`docs/milestone-updates.md`](docs/milestone-updates.md)
- [ ] **5. Final presentation**: data story **and** decision story
- [ ] **6. Reflection card**: what worked, what didn't, what to discuss in the retro

## Nice-to-have PM tasks (pick at least two)

- [ ] **User stories**: "As a …, I want …, so that …"
- [ ] **DoR / DoD** checklists on key cards
- [ ] **Prioritize**: `must-have` vs `nice-to-have` labels
- [ ] **Stakeholder simulation**: one teammate plays stakeholder at Milestone 2
- [ ] **Decision log** → [`docs/decision-log.md`](docs/decision-log.md)
- [ ] **Turn error analysis into an insight**, e.g. "low performance on small datasets → collect more features"

## Success tips

- Keep the board up to date (at least twice a day: morning and before milestones).
- Stand-ups and retros are tools for learning, not boxes to tick.
- Treat milestones as mini-sprints: plan → execute → review → adjust.
- Don't hide blockers. Surfacing problems early is real PM maturity.

## Team

| Name | GitHub | Role (e.g. acting PM, data, modeling, presentation) |
| --- | --- | --- |
|  |  |  |

**Topic:** _TBD (Day 1 card "Choose a topic")_
**Objective + KPI:** _TBD_
