---
name: technical-expert-research
description: A technical expert pass on any repo, system or part of one. It grills the owner on WHY the system is built the way it is until the real technical problem and the quality goals are understood, measures the system as it actually runs (not as the docs say), researches how mature projects, official docs and evidence solve the same abstract problem, recommends changes (including where the research says the current design is wrong), then fixes what needs no decision and puts the rest to the owner. Use whenever the owner asks for a technical audit, tech review, code or architecture review, health check of build/CI/dependencies/runtime, "/technical-expert-research", "/tech-audit", "what should we fix technically", "is this built right", "why is this so fragile/slow", "how do others solve this", or wants an implementation rethought from evidence rather than habit. Writes to docs/tech/.
---

# Technical expert research

A technical pass that understands the problem before it touches the code. It
has five phases, each leaving a file that the next one rests on:

| Phase | File | Question it answers |
| --- | --- | --- |
| 0 · Understand | `00-problem.md` | What must this system be good at, for whom, and why is it built the way it is? |
| 1 · Inventory | `01-inventory.md` | What exists, measured, and where are the risks? |
| 2 · Research | `02-research.md` + `research/<area>.md` | How do mature systems solve this *abstract* problem, and what does the evidence say? |
| 3 · Recommendations | `03-recommendations.md` | What changes, ranked by risk removed against effort, and what waits for the owner? |
| 4 · Fix & verify | code, tests, `03` | Is every fix shown red before and green after, and the whole suite green? |

The central idea: **the current implementation is one answer to the problem,
not the problem.** It is easy to audit code against generic best practice and
polish what's there. This pass treats the current design as a hypothesis. It
finds the reasons behind each load-bearing decision, keeps the ones that still
hold, and lets measurement and research show where a different design fits
better, even when it looks nothing like what's built.

Three habits carry the whole pass:

- **Facts are yours, decisions are the owner's.** Never ask the owner what the
  repo, the running system or the web can tell you. When the owner says "I
  don't know", that is a fact to find, not a decision to make for them.
- **Measure the real system.** Docs, comments and memory describe intent. The
  running system (production, the deployed bundle, the device, the CI log) is
  the truth. A contract with something outside the repo is measured there.
- **Check your own claims a second way.** A finding from one probe is a
  hypothesis. Confirm the important ones by a second method (code + runtime,
  two probes with different inputs) before they reach a recommendation, and
  correct earlier notes the moment a later probe contradicts them.

## Sizing the pass

Ask, or infer from the request, which of these it is:

- **Full audit:** the whole repo or system. All phases, about three researcher
  subagents, a choice page for the owner when several decisions wait.
- **Focused pass:** one subsystem, contract, path or pain ("the release
  pipeline", "why is start-up slow", "the iframe contract"). All phases, but
  shorter: one or two interview rounds and one or two researchers.
- **Quick read:** understanding and inventory only (phases 0–1), or one
  question answered from evidence. Stop after the phase asked for and say what
  the next one would add.
- **A hard bug** is not an audit. Build a red-capable feedback loop first (see
  "Fixing" below), and use this pass only if the bug points at a design
  problem.

If the owner names a phase, run up to it and stop. Don't push through to
building uninvited.

## Before starting: learn the ground rules and take a baseline

1. **Conventions and memory.** Read whichever exist: `CLAUDE.md`, `README*`,
   `MEMORY.md` or `memory/` (`decisions/`, `progress.md`, `system/`),
   `docs/adr/`, `GLOSSARY.md`, `CONTRIBUTING*`, earlier passes in `docs/tech/`
   and `docs/ux/`. **Owner rulings are constraints, not findings.** Carry
   forward rows an earlier pass left "waiting for the owner".
2. **How the project runs itself.** Find the build, test, lint and release
   commands (`package.json` scripts, `Makefile`, `scripts/`, CI config), the
   runtime (server, browser, device, emulator, CLI), and any launch skill.
3. **Git history.** `git log` for the area in focus: commit messages hold the
   "why" the code doesn't, and they sharpen interview questions ("the cache was
   added in a1b2c3 with 'fix prod timeouts': is that still the reason?").
4. **Pin what you audit.** Record the commit and version. Every number in the
   pass is tied to it.
5. **Baseline before any change.** Run the full test suite, the type check, the
   linter and a clean build, on the real runtime where there is one. Record:
   pass/fail counts, warnings, lint counts by rule, build time and size. Every
   later number is compared with this. A red baseline is a finding; say so and
   don't fix it silently.
6. **Where things go.** Default to `docs/tech/` (whole system) or
   `docs/tech/<focus>/`. Throwaway scripts go in the session scratchpad, never
   in the repo. **Evidence that later phases or later passes rest on**
   (captures of production, measured contracts, probe outputs) goes in
   `docs/tech/evidence/`, because scratch directories can vanish mid-pass and a
   subagent briefed with a scratch path loses its sources.

## Phase 0 · Understand (`00-problem.md`)

This phase makes the rest worth doing: a shared understanding of what the system
is for, what it must be good at, and why it is built the way it is. **Don't
propose fixes in this phase.** When an idea comes up, park it in "Parked ideas"
and keep digging.

### 0a · Silent reconnaissance

From the ground rules and a first read of the code, draft for yourself:

- what the system is for, who depends on it, and what a failure costs them;
- the **external contracts** it keeps (APIs, file formats, message shapes,
  hosts it embeds in or is embedded by, devices, stores, CI) and whether
  anything checks them;
- every **load-bearing technical decision visible in the code**: a framework
  choice, a default value, a missing layer, a hand-rolled thing where a library
  exists (or the reverse), an odd constant, a disabled check, a removed test;
- your hypotheses about why each exists, and which ones you can't explain.

The unexplained decisions and the gaps between what the code does, what the
docs say and what production does are your best questions and your first
probes.

### 0b · Grill the owner on WHY

Interview the owner in **rounds** until the problem is understood. Read
`references/interview.md` before the first round. The essentials:

- Map questions as a **tree**; each round asks only the **frontier** (questions
  whose prerequisites are settled). About 3–6 per round, numbered, each with
  your **recommended answer** worded so "yes" accepts it.
- **Climb the why-ladder** from the feature to the quality goal to the need,
  and stop at a value, a hard constraint or an outside fact.
- **Chesterton's fence for every load-bearing decision:** deliberate and still
  valid (*keep*), deliberate but the reason expired or is unknown (*open*), or
  never really decided (*accident*). Only *keep* binds the research.
- **Turn vague qualities into scenarios.** "It must be fast / reliable /
  secure" becomes a quality scenario with a measure ("a cold start on a
  mid-range phone shows the first screen in under 2 s"). See
  `references/interview.md` §3.
- **Ask about real past failures**, not hypotheticals: the last incident, the
  last time a release broke, the last time someone was afraid to change a file.
- **Look facts up yourself, even mid-round.** If a question needs a fact (what
  production sends, which version is deployed, how often CI flakes), find it,
  in a subagent if it is slow, and hold back only the questions downstream of
  it.
- Done when the frontier is empty. Then reflect the problem back (0c).

If the owner says "just go, don't ask", write best-guess answers into
`00-problem.md` marked *(assumed, not confirmed)*, and move the consequential
ones to "Open, waiting for the owner" in phase 3.

### 0c · Write `00-problem.md` and confirm it

Use the template in `references/templates.md`. The parts that matter most:

- **The owner's request in their own words**, quoted.
- **The problem statement:** who depends on the system, in what situation, what
  goes wrong or is at risk, and what it costs. No solution words.
- **The ladder of abstraction:** the concrete ask → the job the system does →
  the **abstract technical problem class** → **analogous systems** that face
  the same problem. Example: "a local preview of an embed that must behave like
  production" is a case of "a contract-faithful stand-in for a system you don't
  control", which is what service virtualization, consumer-driven contract
  tests (Pact), API mocks generated from specs, emulators and staging twins
  solve. The analogues name patterns and tools the category itself may lack.
- **Quality goals, in priority order**, each with at least one scenario and a
  measure, and what matters little here (scale, raw performance, portability).
- **Threat model** (Shostack's four questions): what we're working on, what can
  go wrong, what we'll do about it, how we'll know we did enough. Include data
  held, trust boundaries and what a leak or a loss costs. Scale it to the
  system; a dev tool gets a paragraph.
- **How the system actually runs**, measured: the contracts as observed in
  production, not as remembered.
- **Why it is the way it is:** each load-bearing decision, its reason, status
  (*keep / open / accident*), and **reversibility** (cheap to undo, or a one-way
  door such as a schema, a public API, a data format).
- **Constraints:** hard (owner rulings, platform, legal, budget) and soft
  (habit, taste), labelled and linked to the decision record.
- **Risky assumptions** the pass relies on, and how each can be checked. Check
  the cheap ones now instead of carrying them.

Show the owner the problem statement, the ladder and the quality goals (a short
chat summary is fine), and ask: *"Is this the problem?"* A wrong problem
statement makes every later phase wrong.

## Phase 1 · Inventory (`01-inventory.md`)

Measured, with the **method in every heading**, so a reader can rerun it.
Read `references/measurements.md` for recipes by ecosystem.

1. **The system:** one paragraph and an ASCII diagram (C4 context and container
   level is enough): processes, data stores, schedules, external systems,
   trust boundaries.
2. **The stack:** versions in use, the latest available, and support windows
   (end of life), each with its source.
3. **Measurements:** size and shape; dead code (entry points listed first,
   including scripts run by hand); duplication and "two ways of doing one
   thing"; complexity read with judgement; hotspots (churn × complexity) with
   their confidence; architecture (layers, import direction, cycles, vendor
   coupling, shallow modules); tests (what has none, and what can't be tested
   through its current interface); dependencies (outdated, advisories on
   reachable paths, lockfiles); secrets over the whole history; strictness
   (warnings, suppressions and whether they still hold); runtime measurements
   on the real runtime (start time, frame drops, memory, request latency, as
   the quality goals demand).
4. **Contracts with the outside:** each external contract, how it was measured
   (live probe, production bundle, capture), where the code keeps it, and
   **whether anything would notice if either side changed** (a test, a check,
   nothing). Unguarded contracts drift.
5. **Key paths** K1…: the flows that carry the quality goals, as numbered steps
   with `file:line`, then **on failure, on interruption, on retry / double
   trigger, under load, on upgrade from an older version**.
6. **Problems, ranked by risk** (P1…): risk = likelihood × impact *for this
   system* (judged against the quality goals). Table: # | Problem | Class |
   Where / evidence | Who it hurts, how badly | Risk | Effort (S/M/L) |
   Confidence (high: confirmed in code and traced or reproduced; medium: strong
   signal; low: heuristic). Mark what was **reproduced on the real runtime**.
   Word each as a problem, never as a missing fix. Problems found later are
   added here too.
7. **Non-risks (checked; don't reopen):** what was examined and found fine,
   with the reason. This saves the next pass from redoing it.

## Phase 2 · Research (`02-research.md`)

Read `references/sources.md` for the evidence order, the honesty rules and how
to brief researchers.

### Gather in parallel, unanchored

Split the ranked problems into about three areas (fewer for a focused pass),
for example runtime and platform; libraries, data and upgrades; build, CI and
release. Give each to a researcher subagent writing `research/<area>.md`.
**Make one area the analogous systems** from the ladder, so at least one
researcher looks outside the project's own category.

Brief each researcher with the problem, the abstract class, the quality goals,
the hard constraints, the versions in use and its problems (wording from 01).
For a problem about *how* something should be built, **don't describe the
current design or your favourite fix**: a researcher who knows what's built
tends to confirm it. Facts it needs to check (what the code does today) it
reads itself, after the outside research, and reports separately.

Each appendix, per problem: References, What the evidence says, **at least
three genuinely different options** (including "change nothing" or "delete
it") as a table Option | What | Cost | Risk | Reversible?, **when the obvious
fix is wrong**, the test that would have caught the problem, and **Things I
could not confirm**.

**Trial builds** for upgrades and risky changes: build a scratch copy of the
tree with the candidate change and run the tests; record what failed and why.

### Then compare with what's built

Only after the evidence is in:

- **Current vs best known:** Problem | What we do | What mature systems do
  (refs) | Gap | Verdict (**keep** / **adjust** / **rethink**). When the
  research points somewhere else than the current design, say so plainly and
  show why. This is one of the most important things the pass can tell the
  owner.
- **Steelman the current design.** For each "rethink", write what it gets right
  that the alternative would lose (simplicity, fewer dependencies, a constraint
  the research didn't know). If the steelman wins, the verdict is "keep", and
  that is a finding too.
- **Best practices per technology** (Pass B): Technology | Guidance checked
  (links, for the version in use) | Conforms | Deviates (P#). Say plainly where
  a common practice isn't worth it at this size.
- Check the reasons in "Why it is the way it is": *keep* constrains the
  options; *open* and *accident* don't.

Then **Across the problems** (one move that answers several, such as a contract
test that guards three drifts) and **The three strongest ideas**, keeping what
fits today's rulings apart from what needs a new ruling.

## Phase 3 · Recommendations (`03-recommendations.md`)

Ordered by risk removed against effort. Each recommendation (R1… done, O1…
open) names the problem, what it rests on, what changes, and how it is
verified, including the **signal** from the quality scenarios that would show
it worked.

- **Baseline:** the numbers from before any change, at the audited commit.
- **Done:** what needs no decision from the owner and fits inside the rulings.
- **Open, waiting for the owner:** # | Recommendation | Problem | Why it waits
  | Cost | Reversible? | How to verify. Things that wait: upgrades (in steps:
  patches and minors, then the toolchain, then the major), product decisions,
  anything that writes to the owner's data or changes a public contract,
  deleting code that might be run by hand, one-way doors, spending, anything
  only the owner can check.
- **Rejected by the research, not proposed**, and **Left as it is** (with the
  steelman when it won).
- **Guards against drift:** for each external contract and each fixed problem,
  the cheapest check that would catch its return (a unit test, a contract test,
  a CI step, a fitness function), or the reason there is none.
- **Verification** and **Analyzer deltas** (Measure | Before | After).

When several items need a ruling, give the owner one page (an Artifact,
loading `artifact-design` first, or a Markdown file) with each option, its
cost, risk and reversibility, and a recommendation. Ask yes/no per item;
item-by-item answers beat a blanket "do all". When the owner declines, ask
**why** in one line: the reason is often a constraint the pass missed, and it
belongs in `00` and the decision records.

## Phase 4 · Fixing and verifying

- **One problem per change**, as small named refactorings (Extract Function,
  Inline Module, Remove Dead Code). Follow the project's structure and naming.
- **Red before green.** For each fix, write the test that would have caught
  the problem at a seam where the real bug pattern occurs, run it **red on the
  old code**, then apply the fix and watch it go green. If no honest seam
  exists, that is a finding (the design prevents locking the bug down), not a
  reason to write a shallow test.
- **Characterize before refactoring** code without tests: pin current
  behaviour first, then change structure.
- **For guards and validators, mutate**: break the guarded rule on a copy of
  real data and show the guard catches it.
- **Hard bugs:** build a red-capable, deterministic, fast feedback loop before
  forming theories, then 3–5 ranked falsifiable hypotheses, one variable per
  probe, tagged debug logs removed at the end.
- **Data and schema changes:** keep a copy of the current build and data first,
  and add or extend an upgrade test from the old version to the new one.
- **CI changes:** lint the workflow, test input validation against real and bad
  inputs, and say that the next real run is the real test.
- **External contracts:** re-measure against the real system after the change
  (a stub or probe that reports what it saw), not only against unit tests.
- Never loosen an owner ruling or a guard's strictness, never raise platform
  targets or change behaviour users see, and never deploy, release or spend,
  without asking.
- Run the full suite on the real runtime until **all green**; name every
  intermediate failure with its cause (a flake is a flake only with its cause).
  Check the diff against the project's rules (comments, style) before
  finishing. Show the owner the result before calling it done.

## Memory

Write as you go, not in a batch at the end. If the project has no conventions,
ask once and suggest `docs/tech/decisions.md` or the existing `MEMORY.md`.

- **The owner's request and every ruling** → the decision records, quoted in
  their words, dated. Rulings bound every future pass.
- **Findings that change how things are done** → the decision records, marked
  "Decided by: Claude, from research (technical pass)". Write an ADR only when
  the decision is hard to reverse, surprising without context, and the result
  of a real trade-off.
- **Measured contracts** → the project's memory, with the date and the method,
  so the next pass re-measures instead of trusting it.
- **Corrections:** when a later probe contradicts an earlier note, fix the
  note at once and say so; never leave a known-wrong claim standing.
- Open items → `progress.md` or the open items in `MEMORY.md`; gotchas → the
  working notes; changed layers or data → the architecture notes; a line in the
  log for the pass and for the release that ships it.

## Reference files

- `references/interview.md`: round format, technical question families
  (why-ladder, quality scenarios, Chesterton's fence, reversibility, pre-mortem,
  last incident, threat model), traps. Read before phase 0b.
- `references/measurements.md`: inventory recipes and tools by ecosystem, with
  how much to trust each number. Read before phase 1.
- `references/sources.md`: evidence order, honesty rules, source catalogue,
  analogous systems, researcher briefing. Read before phase 2.
- `references/templates.md`: skeletons for `00`–`03` and the appendix. Read
  when writing each file.
- For user-facing flows and screens, hand over to the `ux-expert-research`
  skill; the two passes share the phase-0 method and can share one
  `00-problem.md`.
