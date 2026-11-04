---
name: i-have-an-idea-that
description: The whole road from a raw idea to a built, verified solution that solves the right problem. It grills the owner with docs (glossary and decisions written as they settle), runs a UX pass to understand the problem deeply, a concept pass to find and choose the best solution among genuinely different ones, a technical pass to make the chosen concept feasible and well built, then plans tracer-bullet slices and builds them test-first, verifying against the signals agreed at the start. Invoke as "/help:i-have-an-idea-that <the idea>", or "/help:i-have-an-idea-that resume <slug>" to continue a journey. Writes to docs/ideas/<slug>/.
argument-hint: <describe the idea> | resume <slug>
disable-model-invocation: true
---

# I have an idea that…

The idea: **$ARGUMENTS**

This skill is a journey, not a pass. It strings the other passes together so
that an idea becomes a solution that is **aligned**: it solves the problem the
owner actually has, in the form that fits it best, built in a way that holds.

| Stage | Mode | Runs | Leaves | Gate (owner) |
| --- | --- | --- | --- | --- |
| 0 · Capture | | recon only | `README.md` (the journey) | where it lives, how big |
| 1 · Grill with docs | understand | grilling + domain modelling | `00-problem.md` draft, `GLOSSARY.md`, rulings | G1 *Is this what you mean?* |
| 2 · Understand the problem | understand | `ux-expert-research` phases 0–2 | `00` final, `ux/01–02` | G2 *Is this the problem, and is it worth solving?* |
| 3 · Concept | decide | `concept-expert-research` | `concept/01–04` | G3 *Is this what we're building?* |
| 4 · Feasibility | decide | `technical-expert-research` phases 0–2 | `00` quality goals, `tech/01–02` | G4 *Is this how we build it?* |
| 5 · Plan | decide | spec and slices | `plan/spec.md`, `plan/slices.md` | G5 *Slices and test seams right?* |
| 6 · Creation mode | create | build slice by slice | code, tests, captures | G6 after the walking skeleton |
| 7 · Close | create | verify against the signals | `ux/03`, `tech/03`, journey closed | G7 *Solved?* |

The central idea: **an idea is a solution someone already chose.** "I have an
idea that X" usually hides a problem that X is meant to solve. The journey
walks back from X to that problem, understands it from several sides, lets X
compete with genuinely different answers, and only then builds. Sometimes X
wins as stated. Often a sharper version wins. Sometimes the honest answer is
something smaller, or nothing to build at all, and that is a good outcome too.

Habits for the whole journey:

- **Understand before choosing, choose before building.** No solution work in
  stages 1–2 (park ideas instead), no architecture in stage 3, no code before
  stage 6 except throwaway prototypes and spikes.
- **Facts are yours, decisions are the owner's.** Look things up (code, docs,
  web) instead of asking. Put every decision to the owner with your
  recommendation, worded so "yes" accepts it.
- **One problem file, one glossary, one decision trail.** Every pass reads and
  extends the same `00-problem.md`, `GLOSSARY.md` and rulings. A later pass
  never re-asks what an earlier one settled.
- **Gates are real.** Each gate is a short summary and a question. Don't roll
  past one without the owner's answer, unless they said "just go" (then mark
  assumptions *(assumed, not confirmed)* and list them at the next gate).
- **The journey file is the memory.** Update `README.md` at the end of every
  stage and gate, so the journey can resume in a fresh session.

## Stage 0 · Capture

1. **Resume?** If the arguments start with `resume`, or name a slug that has a
   `docs/ideas/<slug>/README.md`, read that file, every file it links, and
   continue from its **Next step**. Say in one line where you are picking up.
2. **No idea given?** Ask for it in one line and stop.
3. **Quote the idea verbatim** in the journey file. Derive a short kebab-case
   slug.
4. **Where does it live?** Infer from the working directory and the idea:
   - inside an existing repo the idea changes: docs go to
     `docs/ideas/<slug>/` in that repo;
   - a new thing: propose a new directory (`~/dev/<slug>`, `git init`) and the
     same layout inside it. Creating it waits for the owner's yes;
   - unclear: ask it as the first question of round 1.
5. **Learn the ground rules** of that place (as in the UX and technical
   passes: `CLAUDE.md`, `README*`, memory, `GLOSSARY.md`, `docs/adr/`, earlier
   passes, git history, how it runs and tests itself).
6. **Size the journey** (recommend one, confirm in round 1):
   - **Spark:** small, one session (a flag, a script, a small screen). Stages
     run in their quick-read or focused forms; stage 3 is three concept cards
     in the chat; plan and slices live in the journey file.
   - **Feature:** a real feature in an existing product. Focused passes, one
     or two researchers each, all gates.
   - **Product:** something new or large. Full passes, choice pages,
     multi-session with resume. If it is too foggy to hold even after stage 2,
     say so and suggest Matt Pocock's `/wayfinder` (the owner must run it).
7. **Check which helper skills exist** (`references/skill-map.md`) and note
   them in the journey file.
8. **Write `README.md`** from `references/templates.md`.

## Stage 1 · Grill with docs

Goal: understand **what the owner means and why they want it**, and start the
shared language. This is Matt Pocock's grill-with-docs: if the `grilling` and
`domain-modeling` skills are available, call the Skill tool for both and
follow them; otherwise follow `references/skill-map.md` §1, which carries
their method.

- Interview in **rounds** over a **question tree**: ask the whole frontier
  (questions whose prerequisites are settled), 3–6 per round, numbered, each
  with a recommended answer. Format and question families:
  `../ux-expert-research/references/interview.md`.
- Treat the idea as a **solution hypothesis**. Climb the why-ladder from it to
  the need, ask about the **last real time** the problem bit, and find the
  current workaround (the real competitor).
- **Sharpen words as you go.** Challenge vague or overloaded terms, propose a
  canonical one, write it to `GLOSSARY.md` the moment it resolves (no
  implementation detail in it). Invent concrete scenarios that probe the edges
  of each term.
- **Record rulings at once** in the journey file and the project's decision
  records, quoted and dated. Offer an ADR only for decisions that are hard to
  reverse, surprising without context and a real trade-off.
- **Park every solution idea** (the owner's and yours) in "Parked ideas" in
  `00-problem.md`. They return in stage 3.

Write the first draft of `00-problem.md` (UX template), then **G1**: reflect
back the idea, the need underneath and the ladder of abstraction in a few
lines, and ask *"Is this what you mean?"*

## Stage 2 · Understand the problem

Goal: put the problem under every light before any solution. Call the Skill
tool with `help:ux-expert-research`, args: *"Part of an idea journey: phases
0–2 only, docs in docs/ideas/<slug>/ux/, shared 00-problem.md at
docs/ideas/<slug>/00-problem.md, interview only what stage 1 left open."*
Apply the overrides in `references/skill-map.md` §2, in particular:

- **Status quo for an idea** is how the actors cope today: their workaround,
  the tools they use, the manual steps, or nothing. Observe it where you can.
- The **use-case catalogue** is the backbone of everything after: every actor,
  situation and goal, served or not by today's workaround.
- **Research the problem, not solutions:** what the evidence says about this
  kind of problem, how analogous domains experience it, how big and frequent
  it is. Solution patterns found along the way go to "Parked ideas".

Then add the **lenses** to `00-problem.md`, one line each, so the problem has
been seen from every side: the primary actor; the second actor (reviewer,
colleague, recipient, maintainer); the owner as operator; time (before, during,
after the moment of use; first time versus hundredth); failure (what goes
wrong today and what it costs); scale (one versus many items, users, runs);
access (accessibility, slow or offline, small screens); ethics and data. A
lens that changes the problem statement means the statement was incomplete:
fix it.

**G2:** show the problem statement, the ladder, the top use cases and the
lenses, and ask *"Is this the problem, and is it worth solving now?"* The
answers include **stop** (not worth it, or already solved by something that
exists) and **reframe** (back to stage 1 with the new framing). Record the
answer and why.

## Stage 3 · Concept

Goal: find the best answer, not the first. Call the Skill tool with
`help:concept-expert-research`, args: *"Part of an idea journey: docs in
docs/ideas/<slug>/concept/, problem and use cases already in 00-problem.md
and ux/01–02. The owner's original idea and the parked ideas are candidates,
not the answer."* The owner's idea enters as one concept card among genuinely
different ones; the criteria are agreed before the concepts exist; the riskiest
assumptions are tested cheaply (Matt Pocock's `prototype` skill when
available); the owner chooses on a choice page.

**G3** is the concept pass's own last question: *"Is this what we're
building?"* on the shaped concept (`concept/04-concept.md`).

## Stage 4 · Feasibility

Goal: make sure the chosen concept can be built well within the appetite.
Call the Skill tool with `help:technical-expert-research`, args: *"Part of an
idea journey: focused pass, phases 0–2 only, scoped to the shaped concept in
docs/ideas/<slug>/concept/04-concept.md; docs in docs/ideas/<slug>/tech/; add
quality goals and the threat model to the shared 00-problem.md."* Overrides in
`references/skill-map.md` §2:

- **Inventory for something new** is the target environment: where it will
  run, what it integrates with, the stack and conventions it must follow,
  versions and support windows, the contracts it will have to keep, measured
  where they already exist.
- Answer the concept's **open questions for the technical pass**, with spikes
  for anything risky (throwaway, recorded).
- Decide the **architecture at the level the slices need**: modules, seams,
  data shapes, contracts. Use Matt Pocock's `codebase-design` vocabulary when
  available (deep modules, seams, adapters).

If feasibility breaks the concept (it doesn't fit the appetite, a contract
can't be kept), **go back to G3** with what was found, rather than bending
the concept quietly. **G4:** quality goals, architecture sketch, risks and
the spikes' results; ask *"Is this how we build it?"*

## Stage 5 · Plan

Goal: turn the decisions into work that can be built and checked in small
steps. Without an interview, synthesise from everything above (templates in
`references/templates.md`):

- **`plan/spec.md`:** problem and solution from the user's side, a long
  numbered list of user stories (each traced to use cases), the decisions
  taken (with links), the **test seams** (prefer existing ones, as few and as
  high as possible), out of scope (the no-gos), and the success signals.
- **`plan/slices.md`:** **tracer-bullet slices**, each a narrow but complete
  path through every layer, demoable on its own, small enough for one fresh
  context, with its **blocking edges**. Slice 1 is the **walking skeleton**:
  the thinnest end-to-end path through the concept's main operational
  principle. Prefactoring comes first ("make the change easy, then make the
  easy change"). Each slice names the use cases, quality scenarios and seams
  it covers.

**G5:** show the slices as a numbered list with blockers and the seams, and
ask for corrections. If the project uses an issue tracker and Matt Pocock's
skills are installed, tell the owner they can run `/to-tickets` on
`plan/slices.md` to publish them; that skill can only be started by the
owner.

## Stage 6 · Creation mode

Goal: build what was decided, test-first, and see it working. Work slice by
slice in dependency order:

1. **Red, then green**, one behaviour at a time, at the agreed seams only.
   Use Matt Pocock's `tdd` skill when available; otherwise
   `references/skill-map.md` §3. Tests check behaviour through public
   interfaces and take expected values from the spec, not from the code.
2. **Follow the project's structure**, its theme or tokens, its glossary
   words, and its rules (comments, style, commits). Check the diff against
   them before finishing a slice.
3. **Verify like the passes do:** the UX pass's phase 4 for anything people see
   (a screenshot or terminal capture per new surface, looked at in light and
   dark, narrow and wide where the product has them; a copy audit) and the
   technical pass's phase 4 for everything else (red before green, contracts
   re-measured against the real system, full suite green with every failure's
   cause named).
4. **Update the journey file** after each slice: done, verified by, found and
   fixed while verifying, next.

**G6 after the walking skeleton:** show it running and ask whether it feels
right before building the rest. This is the cheapest moment to change course;
a change of concept goes back to G3, a change of plan to G5.

Ask before anything outward-facing or hard to undo: deploying, publishing,
pushing, writing to the owner's data, spending, adding services. Commit only
when the owner asks.

## Stage 7 · Close

1. **Check the signals** from "What solved looks like" and the concept's
   success signals: which are met now (with evidence), which need time or real
   use (say when and how to check; offer a scheduled check-back).
2. **Write the ledgers:** `ux/03-recommendations.md` and
   `tech/03-recommendations.md` in their passes' formats: what was built and
   how it was verified, what waits for the owner, what the research rejected,
   what was left as it is.
3. **Review** the whole change with a code-review skill (Matt Pocock's
   `code-review` or the built-in `/code-review`) and fix what it confirms.
4. **Retro the journey:** where did the understanding, the concept or the plan
   turn out wrong, and what would have caught it sooner? Suggest Matt
   Pocock's `/retro` if installed. If the journey exposed a flaw in this skill,
   say so plainly.
5. **G7:** show the result against the problem statement and ask *"Is this
   solved?"* Close the journey file (state, links, what's open) and add it to
   the project's memory and log.

## Context and sessions

A Feature or Product journey is longer than one context window holds well.

- Send research, recon and spikes to **subagents** (the passes already do).
- Prefer to keep stages 1–5 in **one context**: the plan should rest on the
  reasoning, not a summary of it. Creation mode can run in fresh sessions per
  slice, from `plan/slices.md`.
- At a gate, if the context is heavy, suggest `/compact` with an instruction
  naming the next stage, or a fresh session with `/help:i-have-an-idea-that resume
  <slug>`. Never break off mid-stage.

## Reference files

- `references/skill-map.md`: which skills each stage calls, the overrides for
  running the passes inside a journey, and fallbacks for Matt Pocock's skills
  when they are not installed (grilling, domain modelling, TDD). Read in stage
  0 and when a stage calls a skill.
- `references/templates.md`: the journey file, the spec and the slices. Read in
  stages 0 and 5.
- The passes: `../ux-expert-research/`, `../concept-expert-research/`,
  `../technical-expert-research/`.
