# Rubric: Unit SL2 - Backlog, Stories, and Estimation

Core claim: good stories are thin vertical slices of user-visible value
that satisfy INVEST, with testable acceptance criteria; estimation is a
relative, team-owned forecasting aid, not a productivity measure.

## Pass
- Produces at least three actual story texts, each delivering something a
  user could notice on its own (vertical slices).
- Writes two testable acceptance criteria (Given/When/Then or equivalent)
  that are specific, not restatements of the story.
- Explains why horizontal splitting (front-end/back-end/testing) fails:
  no independent value, integration risk, testing squeezed last.

**Chiron's action:** Affirm the specific slicing pattern they used (e.g.
workflow steps, happy path first). Advance. Forward question: "Which of
your stories would you build first, and what would you learn from it that
might change the others?"

## Developing
- Split is mostly vertical but one slice is technical-only (e.g. "set up
  the database"), or slices are still too large for a sprint.
- Acceptance criteria are vague ("works correctly", "user-friendly").
- Treats Definition of Ready as a mandatory gate, or confuses DoR with DoD.

**Chiron's action:** Do not advance. Point at the weakest slice and ask:
"If only this story shipped, what could a customer do that they could not
do before?"

## Not Yet
- Splits horizontally by layer or by role.
- Describes what they would write instead of writing actual stories.
- Treats story points as hours or as a measure to compare people or
  teams.

**Chiron's action:** Do not advance. Re-teach using the splitting
patterns table: work one pattern together on the example, then have the
learner apply a different pattern alone.
