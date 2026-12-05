# Chiron

Chiron is an AI teaching agent. It runs structured courses as a Socratic
tutor: learners work through short pre-reads, bring their self-check
answers to Chiron, and Chiron grades them against per-unit rubrics before
letting them advance.

## Courses

| Course | Agent | Charter | Learner page |
|---|---|---|---|
| FDE Dojo - train engineers as Forward Deployed Engineers for Agentic SDLC pipelines | `agent/chiron-fde-dojo.md` | `charter.md` | `index.html` |
| Scrum Lead Academy - lead agile teams in a SAFe-aligned setting | `agent/chiron-scrum-lead.md` | `charter-scrum-lead.md` | `scrum-lead.html` |

Enable GitHub Pages on this repo to serve the learner pages.

## Install

Each course installs into its own folder, with its own `AGENTS.md` and its
grading rubrics:

```
.\scripts\install-chiron.ps1 -Course fde-dojo      # -> ~\fde-dojo
.\scripts\install-chiron.ps1 -Course scrum-lead    # -> ~\scrum-lead
./scripts/install-chiron.sh --course scrum-lead    # macOS/Linux
```

Default course is `fde-dojo`. Run your agent runtime (e.g. `opencode`)
from inside a course folder to take that course.

## Status

Draft v1. Both courses have full pre-reads and rubrics. No cohort has run
yet.
