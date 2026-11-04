---
name: ux-expert-research
description: A UX expert pass on any app, tool or repo, or on one part of it. It grills the owner on WHY things are the way they are until the underlying problem is understood and abstracted, maps the status quo and every use case (served and unserved), researches how shipped products, guidelines, studies and galleries solve the same abstract problem, recommends changes (including where research says the current solution is wrong), then builds what the owner rules in. Use whenever the owner asks for UX research, a UX pass, a UX review, "/ux-research", "/ux-expert-research", "what problem does this app solve", "list all use cases", "how do other apps solve this", or wants a feature, screen, flow, CLI or dev tool rethought from evidence rather than taste. Writes to docs/ux/.
---

# UX expert research

A UX pass that understands the problem before it touches a solution. It has
five phases, each leaving a file that the next one rests on:

| Phase | File | Question it answers |
| --- | --- | --- |
| 0 · Understand | `00-problem.md` | What is the problem underneath, and why is it solved the way it is? |
| 1 · Status quo | `01-status-quo.md` | What exists today, for whom, and how well does it serve every use case? |
| 2 · Research | `02-research.md` + appendices | How does the world solve this *abstract* problem, and what does evidence say? |
| 3 · Recommendations | `03-recommendations.md` | What should change, ranked, and what waits for the owner? |
| 4 · Build & verify | code, tests, screenshots, `03` | Is what the owner ruled in built, tested and looked at? |

The central idea: **the current implementation is one answer to the problem, not
the problem.** It is easy to anchor on the current solution and polish it. This
pass treats the current solution as a hypothesis. It finds the reasons behind it,
keeps the ones that still hold, and lets the research show where better answers
exist, even when they look nothing like what's built.

Two habits keep the findings trustworthy:

- **Check your own claims a second way.** A finding from one probe, one
  screenshot or one reading of the code is a hypothesis. Confirm the ones a
  recommendation will rest on by a second method (the code and the running
  product, two probes with different inputs, the live site and its source)
  before they reach the owner. When a later probe contradicts an earlier note,
  correct the note at once and say so.
- **Keep evidence outside scratch.** Captures, measurements and probe outputs
  that later phases or later passes rest on go in `docs/ux/evidence/` (dated,
  with the command or source that produced them). Scratch directories can
  vanish mid-pass, and a subagent briefed with a scratch path loses its
  sources. Throwaway scripts stay in scratch.

## Sizing the pass

Ask, or infer from the request, which of these it is:

- **Full pass:** the whole app or a large part. All phases, about three
  researcher subagents, an illustrated choice page for the owner.
- **Focused pass:** one screen, flow or feature. All phases, but shorter: one or
  two interview rounds and one or two researchers.
- **Quick read:** the owner wants the understanding and the use-case map only
  (phases 0–1), or wants to explore one idea. Stop after the phase they asked
  for and say what the next phase would add.

If the owner names a phase ("just list the use cases"), run up to that phase
and stop. Don't push through to building uninvited.

## Before starting: learn the project's ground rules

Finding facts is your job, never the owner's. Before asking a single question,
read what the project already knows. A question the repo could have answered
wastes the owner's patience and teaches them nothing.

1. **Conventions and memory.** Look for and read whichever exist: `CLAUDE.md`,
   `README*`, `MEMORY.md` or a `memory/` directory (`README.md`,
   `progress.md`, `features/`, `decisions/`, `log.md`), `docs/adr/`,
   `GLOSSARY.md` / `GLOSSARY-MAP.md`, design-language or style docs, earlier
   passes in `docs/ux/`, and evidence in `docs/research/`. Search the decision
   records for the part in focus: **owner rulings bound every proposal.**
2. **The product itself.** Find the UI code, the copy/strings, routes or CLI
   help text, and any existing smoke, e2e or screenshot tooling with its output
   folder. Note how the project runs, tests and screenshots itself (look for
   `package.json` scripts, `Makefile`, `scripts/`, CI config). If a `run` skill
   or similar launch instructions exist, use them to see the product live.
3. **Git history.** Read `git log` for the area in focus. Commit messages often
   hold the "why" that the code doesn't, and they make your interview questions
   sharper ("the caption was removed in e0c77d8, was that about clutter or
   about attribution?").
4. **Earlier passes.** Build on them; don't repeat them. If a previous pass
   left rows "waiting for the owner", carry them forward.

Record the paths you'll write to. Default to `docs/ux/` (whole app) or
`docs/ux/<focus>/` (one part), with evidence in `docs/ux/evidence/`. If the
project already keeps UX docs elsewhere, follow it.

## Phase 0 · Understand (`00-problem.md`)

This is the phase that makes the rest worth doing. Its job is to reach a shared
understanding of the problem, deep enough that you could explain it to an
outsider and abstract enough that you can find analogues outside the product's
own category. **Don't propose solutions in this phase.** When an idea comes up
(yours or the owner's), park it in a "Parked ideas" list and keep digging.

### 0a · Silent reconnaissance

From the ground rules above, draft (for yourself, not yet for the owner):

- what the product (or part) seems to be for, and for whom;
- a first list of use cases, read from the code, copy, docs and history;
- every **design decision visible in the code** that looks deliberate,
  surprising or load-bearing (a default value, a missing feature, an odd
  constraint, a removed element);
- your hypotheses about why each exists, and which ones you can't explain.

The unexplained decisions and the gaps between what the code does and what the
docs say are your best questions.

### 0b · Grill the owner on WHY

Interview the owner in **rounds** until the problem is understood. Read
`references/interview.md` before the first round: it has the round format, the
question families, and the traps to avoid. The essentials:

- Map the questions as a **tree**. Some answers unlock others. Each round asks
  only the **frontier**: the questions whose prerequisites are already settled.
  A question that depends on an answer still open this round waits for the next
  round.
- **Number each question and give your recommended answer**, worded so that
  "yes" accepts it. Recommendations keep the owner from carrying the whole load
  and show your current understanding, so they can correct it.
- Keep a round to about 3–6 questions, so it can be answered in one sitting.
- **Ask why, then why again.** Climb from the feature to the job to the
  underlying need, and stop when you hit a value, a hard constraint or an
  outside fact. Ask about **real past situations** ("the last time you…"), not
  hypotheticals ("would you use…"). People are reliable about what they did and
  unreliable about what they would do.
- **For every existing design decision, find out whether it is a reason or an
  accident** (Chesterton's fence): deliberate and still valid, deliberate but
  the reason has expired, inherited from a constraint, or never really decided.
  Only the first kind binds the research.
- **Challenge fuzzy words.** When the owner uses a vague or overloaded term,
  propose a precise one. When their words contradict the code or the glossary,
  say so: "the README says the preset clamps the frame, but you described it as
  a device preview. Which is it?"
- Look up facts yourself, even in the middle of a round. If a question needs a
  fact from the codebase or the web, find it (in a subagent if it is slow) and
  only hold back the questions that depend on it.
- The interview is done when the frontier is empty: every branch visited,
  nothing silently assumed. Then reflect the problem back (0c) and get a
  confirmation before going on.

If the owner says "just go, don't ask", respect it. Write your best-guess
answers into `00-problem.md` marked *(assumed, not confirmed)*, and move the
most consequential ones to "Open, waiting for the owner" in phase 3.

### 0c · Write `00-problem.md` and confirm it

Use the template in `references/templates.md`. The parts that matter most:

- **The owner's request in their own words**, quoted.
- **The problem statement:** who struggles, in what situation, with what
  current workaround, and what it costs them. One paragraph, no solution words.
- **The ladder of abstraction:** the concrete ask, then the job to be done,
  then the **abstract problem class**, then **analogous domains** that face the
  same abstract problem. For example: "preview my embed inside a Handelsblatt
  article" is a case of "see your work in a context you can't deploy to yet".
  That problem is shared by CMS preview modes, Storybook, email-client
  previewers, Figma device frames, responsive testers and print proofs. The
  analogues are where the non-obvious solutions come from.
- **Why it is the way it is:** each load-bearing decision, its reason, and its
  status (*keep: reason holds* / *open: reason expired or unknown* /
  *accident*).
- **What "solved" looks like:** observable signals, not features.
- **Constraints:** hard ones (owner rulings, legal, platform, brand) and soft
  ones (taste, habit), labelled. Link each to the decision record it comes from.
- **Risky assumptions** the pass relies on, and how each could be checked.

Show the owner the problem statement and the ladder (a short summary in the
chat is fine) and ask: *"Is this the problem?"* A wrong problem statement
makes every later phase wrong, so this confirmation is worth a round trip.

Record new owner rulings right away (see **Memory** below), in their words.

## Phase 1 · Status quo (`01-status-quo.md`)

Written from the code, the copy, the screenshots (refresh them first if
they're stale), the glossary, `00-problem.md` and the owner's answers. Each file
opens with an italic line, *"UX pass, DATE, focus: …. Phase 1 of 3. Written
from: …"*.

1. **The topic.** What the product (or part) is for and the need underneath,
   in two short paragraphs drawn from `00`.
2. **Constraints any solution must keep.** Only the hard constraints, each
   linked to its decision. These are not findings.
3. **Screens / surfaces and entry points** (whole-app pass): a table, Surface |
   Reached from | Code. For a CLI or dev tool the surfaces are commands, flags,
   output, errors, config and docs.
4. **Behaviours**, in the product's own words (use the glossary terms).
5. **Flows** F1, F2…: numbered steps, then edge and error cases, empty and
   first-run states, returning states, and what is hidden where. Name the
   screenshot or terminal capture that shows each.
6. **Use-case catalogue.** This is the full list: every use case, not only the
   ones the product serves. A table: # | Actor | Situation ("when…") | Goal ("I
   want…, so that…") | Source | **Served?** (Well / Partly / Poorly / Not
   served, with the reason). Fill it from four sources and mark which one each
   row comes from:
   - **code:** what the product already does;
   - **owner:** what the interview revealed;
   - **analogue:** use cases that products from the analogous domains serve
     (do a quick scan now; phase 2 goes deep);
   - **edge:** use cases implied by the context: first run, error recovery,
     accessibility, offline/slow, a second user, sharing, automation/CI,
     handing over to a colleague.
   Group by actor or by job when it gets long. The unserved rows are often the
   most valuable output of the whole pass.
7. **Problems, ranked** (P1… or S1… for a focused pass): what is wrong, where
   (which flow or use case), who it hurts and how badly, and severity (High /
   Medium / Low / Open question). Word each as a problem, never as a missing
   solution: "can't tell which embed sent the resize message" rather than
   "needs a debug panel". End with **Not problems (checked)**: what was looked
   at and found fine.

## Phase 2 · Research (`02-research.md`)

Read `references/sources.md` for the source catalogue, the evidence order and
the honesty rules.

### Gather in parallel, unanchored

Split the ranked problems into about three themes (fewer for a focused pass)
and give each to a researcher subagent. Each one writes an appendix
(`research-a-<theme>.md`, `research-b-<theme>.md`, …) with: 1. References,
2. What the evidence says, 3. Patterns, 4. Proposals.

**Brief researchers with the abstract problem, not with our solution.** Give
them the problem statement, the abstract problem class, the analogous domains,
the hard constraints and the problems to research. Don't describe the current
implementation in the brief: a researcher who knows what's built tends to come
back confirming it. Make one theme the **analogous domains** explicitly, so at
least one researcher looks outside the product's category.

### Then compare with what's built

Only after the evidence is in, set it against the current implementation:

- **Current vs best known:** a table, Problem | What we do | What the best
  solutions do (with refs) | Gap | Verdict (**keep** / **adjust** /
  **rethink**). When the research points to a different solution than the one
  built, say so plainly and show why. This is one of the most important things
  the pass can tell the owner.
- **Steelman the current solution.** For each "rethink", write what the current
  design gets right that the alternative would lose. If the steelman wins, the
  verdict is "keep", and that is a finding too.
- Check the **"Why it is the way it is"** reasons from `00`. A reason marked
  *keep* constrains the alternatives. A reason marked *open* or *accident* does
  not.

### The synthesis file

For each problem:

- **References:** a table, # | Reference | Type (shipped product / open source /
  guideline / study / teardown / gallery / user voice) | What it does | Idea
  worth borrowing. Or bullets ending in *Take:*.
- **What the evidence says:** quotes with links, each followed by *Fit:* for
  this product.
- **Patterns:** a table, Pattern | Seen in | Fit (**Fits best** / **Fits** /
  **Partly clashes** / **Clashes**, with why). Judge fit against the hard
  constraints from phase 1 and the project's design language, not against taste.
- **Solution directions:** at least three genuinely different answers
  (including "change nothing" or "remove it" where honest), before choosing.
  Different means a different idea, not three variants of one layout.

Then **Across the problems** (what carries across; one design move that answers
several) and **The three strongest ideas**. Keep what fits today's rulings
separate from what needs a new ruling from the owner.

**Proposals** (in the appendices, summed up in 02) are concrete: layout,
interaction, copy (the exact words), motion (duration and curve, or none),
accessibility (role, label, what a screen reader says, target size, contrast),
and **Risk** with its mitigation. End with **Not proposed**, and why.

## Phase 3 · Recommendations (`03-recommendations.md`)

Ordered by impact against effort. Each recommendation (R1… / U1…) names:

- the **problem** it solves (from 01) and the use cases it serves;
- what it **rests on** (from 02);
- **what changes:** surfaces, copy, code paths;
- **how it is verified**, or will be, and the **signal** that would show it
  worked (from "What solved looks like" in 00).

Sections:

- **Built** (or Implemented): what fits inside the owner's current rulings and
  what the owner asked to apply.
- **Open, waiting for the owner:** # | Recommendation | Problem | Why it waits |
  Closest fit inside today's rulings. When the owner rules, keep the row and
  mark it: "**Built as U6 (owner, DATE)**" or "**Declined by the owner (DATE):
  "their words"**", with the old text struck through.
- **Rejected by the research, not proposed.**
- **Left as it is**, with the reason (including steelman wins).
- **Verification / State.**

### Letting the owner choose

When several ideas need a ruling, publish one illustrated page (an Artifact,
loading the `artifact-design` skill first; otherwise an HTML or Markdown file)
that shows each idea as it would look in the product, side by side with today,
with a recommended option and the problem it solves. Ask for yes/no per idea.
When the owner declines, ask **why** in one line: the reason is often a
constraint the pass missed, and it belongs in `00` and in the decision records.
Record the answers in their words, then build the chosen ones as a second round.

## Phase 4 · Building and verifying

Follow the project's own structure. Put pure rules and logic where the project
keeps testable logic, put views where it keeps views, and take colours, type and
spacing only from its theme or design tokens. Words come from the glossary.

- Add a unit test for each new rule, and a smoke/e2e step with a screenshot (or
  terminal capture) for each new surface or flow, using the project's existing
  tooling.
- For a data or storage change: keep a copy of the current build or data
  first, and extend or add an upgrade test from the old version to the new one.
- Run the project's full test command until it is all green. **Look at every
  new screenshot**, in light and dark (and narrow and wide) where the product
  has them. Write in 03 which surfaces were looked at and what was **found and
  fixed while verifying**.
- **Copy audit:** grep the changed strings for words that clash with the
  product's tone, as its design language defines it. For a calm or
  contemplative product that means controlling or striving words ("should",
  "keep it up", "almost there", "well done"). For a dev tool it means vague
  errors ("something went wrong") and blame ("you must").
- Show the owner the result before calling it done.

## Memory

Write to the project's memory conventions as you go, not in a batch at the end.
If the project has none, ask once where decisions should live and suggest
`docs/ux/decisions.md` or the existing `MEMORY.md`.

- **The owner's request and every ruling** → the decision records
  (`memory/decisions/`, `docs/adr/`, or the decision log in `MEMORY.md`),
  quoted in their words with the date. Rulings are always recorded, because they
  bound future passes.
- **Terms** resolved in the interview → `GLOSSARY.md` when the project keeps
  one, the moment they resolve: tight definitions, the words to avoid, no
  implementation detail.
- **Work in progress and what waits for the owner** → `memory/progress.md` or
  the open items in `MEMORY.md`.
- **A part verified end to end** → its feature file (`memory/features/`),
  linking the pass.
- **Corrections:** when a later probe contradicts an earlier note in memory or
  in `00`–`03`, fix it at once; never leave a known-wrong claim standing.
- Add the pass to the memory index if it adds a decision, and a line to the
  log when it ships.

## Reference files

- `references/interview.md`: round format, question families (why-ladder, jobs
  to be done, last-time, Chesterton's fence, success, scope), traps. Read before
  phase 0b.
- `references/sources.md`: source catalogue by kind and domain, evidence order,
  honesty rules, how to brief researchers. Read before phase 2, and skim it in
  phase 1 for the analogue scan.
- `references/templates.md`: skeletons for `00`–`03` and the researcher
  appendix. Read when writing each file.
- When the problem is understood but the solution is open (a new feature or
  product rather than a fix to what's built), hand over to the
  `concept-expert-research` skill after phase 2; it shares `00-problem.md`.
