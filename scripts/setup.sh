#!/usr/bin/env bash
# Creates labels, milestones and starter issues in the CURRENT repo.
# Usage: ./scripts/setup.sh YYYY-MM-DD   (Day 1 of the project)
# Needs: GitHub CLI (gh), logged in (gh auth login), run from inside the repo clone.
set -euo pipefail

START="${1:?Usage: $0 YYYY-MM-DD (project Day 1)}"
d() { date -u -d "$START + $1 days" +%Y-%m-%dT23:59:59Z 2>/dev/null || date -u -j -v+"$1"d -f %Y-%m-%d "$START" +%Y-%m-%dT23:59:59Z; }
weekday() { date -u -d "$START" +%u 2>/dev/null || date -u -j -f %Y-%m-%d "$START" +%u; }
RETRO_OFFSET=$((10 - $(weekday)))

REPO="$(gh repo view --json nameWithOwner -q .nameWithOwner)"
echo "Setting up $REPO (Day 1 = $START)"

# --- labels ---
while IFS='|' read -r name color desc; do
  gh label create "$name" --color "$color" --description "$desc" --force >/dev/null
done <<'EOF'
eda|1d76db|Exploratory data analysis
modeling|5319e7|Model training and baselines
evaluation|0e8a16|Metrics and error analysis
presentation|fbca04|Slides, storytelling
planning|c5def5|Planning and PM activities
must-have|b60205|Core task, must be done
nice-to-have|bfdadc|Advanced task, do if time allows
blocked|d93f0b|Blocked, tag a teammate
decision|f9d0c4|Key decision (see decision log)
EOF

# --- milestones (title|offset in days|description) ---
while IFS='|' read -r title off desc; do
  gh api "repos/$REPO/milestones" -f title="$title" -f due_on="$(d "$off")" -f description="$desc" >/dev/null \
    || echo "  (milestone '$title' may already exist)"
done <<EOF
Day 1 - Kick-off|0|Objective & KPI, board, roles, first stand-up
M1 - Baseline|1|Baseline model + metric (Day 2, noon)
M2 - Draft slides|2|Draft slides + stakeholder simulation (Day 3, noon)
M3 - Error analysis|2|Error analysis & reflection (Day 3, 16:00)
M4 - Final presentation|4|Final slides + Reflection card (Day 4-5)
Retrospective|$RETRO_OFFSET|Team retrospective, 60 min, next Wednesday afternoon
EOF

# --- starter issues (title|labels|milestone) ---
while IFS='|' read -r title labels ms; do
  gh issue create --title "$title" --label "$labels" --milestone "$ms" \
    --body "See README for details. Add assignee, definition of done, and move this card on the board." >/dev/null
  echo "  created: $title"
done <<'EOF'
Choose a topic|planning,must-have,decision|Day 1 - Kick-off
🎯 Project Objective + KPI|planning,must-have|Day 1 - Kick-off
Set up Kanban board, invite teammates, assign roles|planning,must-have|Day 1 - Kick-off
Run daily stand-ups (log notes in docs/standup-template.md)|planning,must-have|Day 1 - Kick-off
Data collection + EDA|eda,must-have|Day 1 - Kick-off
Baseline model + metric|modeling,must-have|M1 - Baseline
Post milestone update: baseline|planning,must-have|M1 - Baseline
Draft slides|presentation,must-have|M2 - Draft slides
Stakeholder simulation (one teammate plays stakeholder)|presentation,nice-to-have|M2 - Draft slides
Error analysis|evaluation,must-have|M3 - Error analysis
Turn one model limitation into a product/data insight|evaluation,nice-to-have|M3 - Error analysis
Improve model (iteration)|modeling,nice-to-have|M4 - Final presentation
Final presentation (data story + decision story)|presentation,must-have|M4 - Final presentation
Reflection card|planning,must-have|M4 - Final presentation
Key Decisions (decision log)|planning,nice-to-have,decision|Day 1 - Kick-off
Write simple user stories|planning,nice-to-have|Day 1 - Kick-off
Define DoR / DoD on key cards|planning,nice-to-have|Day 1 - Kick-off
Schedule team retrospective (EasyRetro or Miro)|planning,must-have|Retrospective
EOF

echo "Done. Now add these issues to your Project board (Add item -> pick from repository)."
