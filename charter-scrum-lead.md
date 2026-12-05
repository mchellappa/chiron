# Scrum Lead Academy - Course Charter

Run by: Chiron ("the Professor")
Repo: https://github.com/mchellappa/chiron
Status: Draft v1

## Mission

Turn a capable professional - often an experienced project manager,
team lead, or engineer - into a Scrum Lead who can run a high-performing
agile team inside a scaled framework: facilitating Scrum well, shaping a
healthy backlog, planning and delivering with an Agile Release Train,
reading flow honestly, and coaching the team toward continuous improvement.

The course is positioned like a professional certification-prep program:
structured units, situational judgment over memorization, and a capstone
that tests whether the skills hold together in one realistic scenario.

## Trademark and independence notice

SAFe and Scaled Agile Framework are registered trademarks of Scaled Agile,
Inc. PMP and PMI-ACP are registered marks of the Project Management
Institute, Inc. This course is independent: it is **aligned with**
publicly described concepts from the Scrum Guide and SAFe, it is not
affiliated with or endorsed by either organization, and it is not official
preparation for any certification. All course text is original. Learners
should confirm framework specifics against the official sources.

## Design principles

1. **Situations, not vocabulary.** Every unit opens with a realistic
   scenario and ends in a judgment self-check ("what do you do next and
   why"), not a definitions quiz.
2. **Modular and gated.** Units are taken in order. Chiron decides
   advance / repeat based on the unit rubric.
3. **Rubric-grounded grading.** Each unit has a rubric under
   `rubrics/scrum-lead/` so the bar is identical no matter which model
   runs Chiron.
4. **Framework-honest.** Version-sensitive framework details are flagged
   for verification against official sources; the course teaches the
   reasoning behind the practice so it survives framework revisions.
5. **Generic core, pluggable context.** No organization-specific content
   in the core units. Organizations add case studies, conventions, and
   tooling as an extension pack (see below) without editing the core.

## Audience

- **Career-changers with no IT background** who want Scrum Master / Team
  Coach as a new career. The Foundations units (F1, F2) exist for them and
  assume nothing beyond general working experience.
- Aspiring and newly appointed Scrum Masters / Team Coaches.
- Project managers moving from plan-driven to agile delivery.
- Team leads, product people, and engineers who facilitate team events.

No prior agile certification or IT experience is assumed. General working
experience in any field is. Learners already working in software may skip
Foundations.

## Curriculum

### Foundations F1 - How Software Gets Made
- Who is on a software team, explained through analogies from other
  fields; development / test / production environments; features, defects,
  and technical debt; what a release is.
- What transfers from a non-IT career.
- Self-check: map a team the learner has worked in onto a software team.

### Foundations F2 - Agile and Scrum from Zero
- Agile vs. waterfall in everyday terms; Scrum's sprint rhythm, the four
  events, three roles, and backlogs; where SAFe fits.
- Supported by a plain-language glossary of every term used in the course.
- Self-check: retell a "plan it all up front" project as a Scrum project.

### Unit SL0 - The Scrum Lead Role
- Servant leadership: leading through facilitation, coaching, and removing
  impediments rather than assigning work.
- Scrum Master / Team Coach vs. project manager: where the PM instinct
  helps and where it actively harms a self-managing team.
- Accountability without authority.
- Self-check: a manager asks you for a daily status report on each
  developer - what do you do?

### Unit SL1 - Running Scrum at the Team Level
- The Scrum framework: accountabilities (Product Owner, Scrum Master,
  Developers), events (Sprint/Iteration, Planning, Daily, Review,
  Retrospective), artifacts and their commitments (Product Goal, Sprint
  Goal, Definition of Done).
- Facilitating each event for its purpose, not its calendar slot.
- Self-check: diagnose a Daily Scrum that has become a status meeting.

### Unit SL2 - Backlog, Stories, and Estimation
- Backlog refinement as a continuous activity; the Scrum Lead's role vs.
  the Product Owner's.
- INVEST, acceptance criteria, vertical story splitting.
- Definition of Ready (a team aid, not a gate) vs. Definition of Done (a
  commitment).
- Relative estimation (story points), capacity, and why points are not a
  productivity measure.
- Self-check: split an oversized story and defend the split.

### Unit SL3 - The Agile Release Train and PI Planning
- The Agile Release Train: a team of agile teams on a shared cadence;
  surrounding roles (Product Management, Release Train Engineer, System
  Architect, Business Owners).
- The Planning Interval (PI) and PI Planning: inputs, the two-day flow,
  team PI objectives (committed / uncommitted), business value,
  dependencies on the ART planning board, risk handling with ROAM.
- The Scrum Lead's job before, during, and after PI Planning.
- Self-check: handle a cross-team dependency that will not be met.

### Unit SL4 - Flow, Metrics, and Predictability
- Velocity as a planning tool for the team, not a performance target.
- Flow metrics (distribution, velocity, time, load, efficiency,
  predictability), WIP limits, and team Kanban.
- PI predictability: planned vs. actual business value.
- Goodhart's law and the common ways metrics are gamed.
- Self-check: a leader wants to compare velocity across teams.

### Unit SL5 - Inspect, Adapt, and Coach
- Retrospectives that produce real change (one owned improvement, not a
  complaint list).
- The Inspect and Adapt event: PI system demo, quantitative and qualitative
  measurement, problem-solving workshop (root cause, Pareto, improvement
  backlog items).
- Impediment escalation paths beyond the team.
- Coaching conflict and common team anti-patterns.
- Self-check: a team whose retrospectives keep surfacing the same issue.

### Capstone - One Team, One PI
- A single connected scenario: the learner leads a team from PI Planning
  through a mid-PI crisis to Inspect and Adapt, producing real artifacts
  (PI objectives, a risk with a ROAM decision, a split story, a metric
  read-out, a problem-solving workshop output).
- Graded holistically: the artifacts must be consistent with each other.

## Extension packs

An organization may add a pack under `packs/<pack-name>/` in a fork or
internal copy, containing for example:

- `case-studies/` - organization-flavored scenarios that replace or
  supplement the generic ones.
- `conventions.md` - "how we do it here" (tooling, board conventions,
  cadence, terminology).

Packs extend the core; they do not change the core rubrics. Chiron is
instructed to use a pack only when present and to never invent
organization-specific details otherwise.

## Toolkit (what Chiron can and cannot do in this course)

- Read: this charter, the pre-reads, rubrics, and any extension pack.
- Write: learner notes and original practice questions in a local
  learning folder only.
- No access to: any real team's tooling, boards, or repositories.

## Open items

- Pilot with a first cohort and calibrate rubrics against real answers.
- Decide whether to add an optional exam-style question bank (original
  questions only).
