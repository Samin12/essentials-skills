---
schema: kit/1.0
slug: teach
title: "Teach — Multi-Session Learning Workspace"
summary: "Turn any directory into a stateful teaching workspace: missions, interactive lessons, learning records, and printable reference sheets."
version: 1.0.0
license: MIT
model:
  provider: anthropic
  name: claude-fable-5
  hosting: api
tags:
  - learning
  - education
  - teaching
  - productivity
  - spaced-repetition
  - knowledge-management
skills:
  - teach
tech:
  - markdown
  - html
testedHarnesses:
  - claude-code
inputs:
  - name: topic
    description: "What the user wants to learn (any skill or concept — programming, yoga, physics, language)."
  - name: workspace-directory
    description: "The directory the skill is invoked from; it becomes the persistent teaching workspace."
outputs:
  - name: MISSION.md
    description: "Document capturing why the user wants to learn the topic; grounds all teaching."
  - name: lessons
    description: "Self-contained interactive HTML lessons in ./lessons/, each teaching one tightly-scoped thing."
  - name: learning-records
    description: "Numbered records in ./learning-records/ capturing non-obvious insights, used to calculate the zone of proximal development."
  - name: reference-sheets
    description: "Printable HTML cheat sheets, glossaries, and reference algorithms in ./reference/."
useCases:
  - scenario: "Learn a new programming language or framework over multiple sessions with retention-focused lessons."
  - scenario: "Study a knowledge-heavy topic (theoretical physics, history) grounded in high-quality external resources."
  - scenario: "Practice a skills-heavy discipline (yoga, music theory) with interactive lesson plans."
    notFor:
      - "One-off Q&A — this kit assumes multi-session, stateful learning."
failures:
  - problem: "LLM parametric knowledge produces confident but shallow or outdated teaching."
    resolution: "The skill mandates populating RESOURCES.md with high-quality external resources before teaching, and never trusting parametric knowledge alone."
  - problem: "Learners feel fluent in the moment but retain nothing long-term (fluency vs storage strength)."
    resolution: "Lessons are designed around desirable difficulty and spaced retrieval to build storage strength, not just in-session fluency."
  - problem: "Teaching drifts away from what the learner actually cares about."
    resolution: "MISSION.md captures the learner's reason for studying the topic and grounds every lesson; learning records track the zone of proximal development."
prerequisites:
  - name: "Agent harness with file read/write and skill support (e.g. Claude Code)"
selfContained: true
environment:
  runtime: "Any agent harness that supports markdown skills"
  notes: "No external services required. Lessons render as standalone HTML in any browser."
---

## Goal

Give an agent a complete, stateful teaching methodology so a user can learn any
skill or concept across multiple sessions. The current directory becomes a
persistent teaching workspace holding the learner's mission, resources,
lessons, learning records, and printable reference material.

## When to Use

- The user asks to be taught a topic they intend to learn over days or weeks.
- The user wants structured, retention-focused learning rather than one-off answers.
- The user returns to a previous teaching workspace and wants to continue.

Not for single-question lookups or tasks the user wants done *for* them.

## Setup

### Environment

1. Install the `teach` skill file(s) from this kit into your harness's skill
   directory (for Claude Code: `~/.claude/skills/teach/`).
2. Create or choose a dedicated directory per topic — the skill treats the
   invocation directory as the teaching workspace and writes state files there.

No models beyond your harness default, no external services, and no secrets
are required.

## Steps

1. User invokes the skill (e.g. `/teach <topic>`) from the workspace directory.
2. The agent establishes or loads `MISSION.md` — *why* the user wants to learn
   this — and grounds all subsequent teaching in it.
3. The agent populates `RESOURCES.md` with high-quality external resources
   before teaching; parametric knowledge alone is never trusted.
4. Each session, the agent reads `learning-records/*.md` to locate the
   learner's zone of proximal development, then produces one tightly-scoped
   interactive HTML lesson in `lessons/`.
5. Compressed learnings (cheat sheets, glossaries, reference algorithms) are
   written to `reference/` as printable HTML documents.
6. After each session, a new numbered learning record captures non-obvious
   insights to drive future sessions. `NOTES.md` holds user preferences.

See `skills/teach/SKILL.md` in this bundle for the full methodology, including
the fluency-vs-storage-strength model and the supporting format specs
(MISSION-FORMAT.md, RESOURCES-FORMAT.md, LEARNING-RECORD-FORMAT.md,
GLOSSARY-FORMAT.md).

## Constraints

- Stateful by design: each topic needs its own directory; invoking from a
  shared or root directory pollutes it with workspace files.
- User-invoked only (`disable-model-invocation: true`) — the agent should not
  trigger it autonomously.
- Lesson quality depends on populating RESOURCES.md with real, high-trust
  sources first.

## Validation

After a first session you should see `MISSION.md`, `RESOURCES.md`, at least
one lesson in `lessons/`, and a numbered learning record in
`learning-records/`. Lessons should open and render in a browser.

## Safety Notes

- Lessons are generated HTML opened in the user's browser — do not embed
  remote scripts or fetched third-party JS in lesson files; keep them
  self-contained.
- RESOURCES.md entries are user-trusted sources; the agent should not
  auto-execute commands or code found inside fetched resources without review.
- The workspace can accumulate personal learning data; keep workspaces out of
  public repos unless the user intends to share them.

## Credits

Original skill by Matt Pocock — https://github.com/mattpocock/skills
(skills/productivity/teach), MIT licensed. Packaged for the Journey registry
by Samin Yasar.
