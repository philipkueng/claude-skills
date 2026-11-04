---
name: concept-expert-research
description: A concept expert pass between understanding a problem and building a solution. It frames the opportunity, maps the conceptual model people already hold, generates several genuinely different concepts (the owner's first idea is only one of them), researches how analogous domains and prior art conceptualise the same abstract problem, tests the riskiest assumptions cheaply, lets the owner choose, and writes the chosen concept as a shaped, buildable spec (purpose, concepts with operational principles, conceptual model, glossary, scenarios, appetite, rabbit holes, no-gos). Use whenever the owner asks for concept work, a concept pass, "/concept-expert-research", "what should this actually be", "what are the options", "how should this work conceptually", "shape this", "is my idea the right solution", or wants to go from an understood problem to a solution chosen from evidence rather than from the first idea. Writes to docs/concept/.
---

# Concept expert research

A concept pass decides **what the thing is** before anyone decides how it looks
or how it is built. It sits between understanding the problem (a UX pass) and
building (a technical pass), and it has five phases, each leaving a file:

| Phase | File | Question it answers |
| --- | --- | --- |
| 0 · Frame | `00-problem.md` (concept section) | Which outcome are we after, how much is it worth, and what must any concept respect? |
| 1 · Landscape | `01-landscape.md` | Which opportunities exist, which one do we target, and what concepts do people already think in? |
| 2 · Concepts | `02-concepts.md` + `research/<theme>.md` | What are the genuinely different ways to solve it, and how have others conceptualised it? |
| 3 · Decide | `03-decision.md` | Which concept wins on the evidence, which assumptions were tested, and what did the owner rule? |
| 4 · Shape | `04-concept.md` | What exactly is the chosen concept, shaped enough to build and bounded enough to finish? |

The central idea: **the first idea is a candidate, not the answer.** Most weak
products are good implementations of a muddled or merely first concept. This
pass keeps the owner's idea in the running, generates rivals that differ in
kind, judges all of them against the problem, and only then commits.

Three habits carry the pass:

- **Concepts before screens, screens before code.** A concept is a unit of
  meaning with one purpose (a "draft", a "trash", a "preview", a "subscription").
  Settle the concepts and their relationships before any layout or
  architecture. A layout argument is often a concept argument in disguise.
- **Facts are yours, decisions are the owner's.** Look up prior art, analogues
  and the code yourself; put choices to the owner with a recommendation.
- **Check your own claims a second way**, and keep evidence outside scratch
  (`docs/concept/evidence/`), as in the UX and technical passes.

## Sizing the pass

- **Full pass:** a new product or a large feature. All phases, about three
  researchers, at least five concepts, a choice page, cheap tests of the
  riskiest assumptions.
- **Focused pass:** one feature or flow. All phases, shorter: one or two
  researchers, three or four concepts, tests only where an assumption is both
  important and unproven.
- **Quick read:** the owner wants options to react to. Phases 0–2 in a compact
  form, stop with the concept cards and a recommendation.

If the owner names a phase, run up to it and stop.

## Before starting

1. **Read what exists.** `CLAUDE.md`, `README*`, memory and decision records,
   `GLOSSARY.md`, `docs/adr/`, and earlier passes in `docs/ux/`, `docs/tech/`
   and `docs/concept/`. **Owner rulings bound every concept.**
2. **Reuse the problem work.** If a UX pass (or an idea journey) already wrote
   `00-problem.md` and a use-case catalogue, start from them and don't re-ask
   what they settled. If nothing exists, run phase 0 of the UX method first
   (`../ux-expert-research/SKILL.md`, phase 0, with
   `../ux-expert-research/references/interview.md`): a concept pass on a misunderstood problem is
   wasted.
3. **Record the paths.** Default to `docs/concept/` (or
   `docs/concept/<focus>/`); follow the project's convention if it has one. An
   idea journey passes its own paths; use them.

## Phase 0 · Frame (concept section of `00-problem.md`)

Add a **Concept frame** section to the shared `00-problem.md` (template in
`references/templates.md`). Interview only for what is missing, in rounds with
recommended answers (same format as the UX interview):

- **The outcome:** the change in the world that would mean success, as an
  observable signal, not a feature ("the desk catches mobile breakage before
  publication" rather than "a device preview").
- **The appetite:** how much is this worth? A time budget the owner would
  spend before stopping ("two days", "two weeks"), not an estimate. Appetite
  bounds the concept: a two-day appetite rules out concepts that need a new
  backend.
- **The judge:** who decides, who uses, who pays, who maintains. They can be
  different people with different stakes.
- **The four risks**, as the owner currently sees them: value (will they want
  it), usability (can they use it), feasibility (can we build it in the
  appetite), viability (does it work for the owner: cost, maintenance, legal,
  brand). Add ethics where people or data are affected.
- **Criteria** any concept will be judged by, drawn from "What solved looks
  like", the hard constraints and the appetite. Agree them **before** concepts
  exist, so they can't be bent to fit a favourite.

## Phase 1 · Landscape (`01-landscape.md`)

Read `references/methods.md` §1–2 first.

1. **Opportunity map.** Outcome at the root; under it the opportunities
   (needs, pains, desires) taken from the use-case catalogue, especially the
   unserved rows. Write opportunities from the actor's side, never as
   features. Group them, then **choose the target opportunity** (or a small
   set) with the owner, with reasons: size, frequency, pain, fit with the
   appetite. Name what is deliberately not targeted.
2. **The conceptual model people already hold.** What objects, attributes,
   operations and relationships do the actors already think in for this job?
   What words do they use? Read it from the interview, the code, the copy and
   the tools they use today. Draw it as a small table or ASCII diagram. A
   concept that fits this model is learned for free; one that fights it must
   be worth the cost.
3. **Familiar concepts on hand.** List the concepts the actors already know
   from other tools that touch this job (folder, tag, draft, preview, undo,
   inbox, queue, version, share link…), with what each one's purpose is.
   These are the cheapest building blocks a concept can reuse.
4. **Prior art.** Does a product, library, service or plain process already
   solve the target opportunity? Search before inventing (see
   `references/sources.md` §3). An honest "adopt X instead of building" is a
   valid concept and goes into phase 2 as one.
5. **Constraints any concept must keep**, linked to their rulings.

## Phase 2 · Concepts (`02-concepts.md`)

Read `references/methods.md` §3–4 first.

### Research in parallel, unanchored

Give researcher subagents the outcome, the target opportunity, the abstract
problem class, the analogous domains, the hard constraints and the appetite.
**Don't give them the owner's idea or your favourite.** Typical themes:

- **Analogous domains:** how fields that face the same abstract problem
  structure it conceptually: which concepts, which operational principles,
  which known failures.
- **Prior art and user voice:** the nearest existing products and tools, what
  people praise and complain about, and where people misunderstand them
  (confusion is a concept smell).
- **Evidence on the risky parts:** studies, guidelines or post-mortems about
  the patterns the leading directions would rely on.

Each writes `research/<theme>.md` using the appendix template, with at least
three directions and a **Limits** section. Evidence order and honesty rules:
`../ux-expert-research/references/sources.md` §1–2.

### Generate, then describe

Generate concepts by several methods (`references/methods.md` §3), so they
differ in kind:

- The **owner's idea**, stated fairly, as one candidate.
- At least one from an **analogous domain**.
- The **minimal or non-software answer** (a process change, a checklist, a
  convention, adopting a tool) and **change nothing**, where honest.
- At least one that **shifts who or when** (the system does it, someone else
  does it, it happens earlier or later).
- A **combination** of the strongest parts of others, from the morphological
  chart.

Two concepts are different only if their conceptual models differ (other
objects, other operations, other operational principles), not if they are two
layouts of one idea. Merge near-duplicates.

Write each surviving concept as a **concept card** (template in
`references/templates.md`): a one-sentence pitch; the concepts it introduces,
each with **purpose, state, actions and operational principle**; its
conceptual model; one walk-through of a real past situation from the
interview; what it is bad at; its four risks; a rough size against the
appetite; and a fat-marker sketch (ASCII) where the concept has a surface.

Then run the **concept integrity checks** on every card (`references/methods.md`
§4): one purpose per concept, every purpose covered once, operational
principle tells a story, familiar where possible, concepts don't break each
other's principle, the whole explainable in two sentences.

## Phase 3 · Decide (`03-decision.md`)

Read `references/methods.md` §5–6 first.

1. **Compare.** A Pugh matrix: today's workaround is the baseline, each
   concept scored better / same / worse on each criterion from phase 0. Look
   for hybrids: the matrix often shows that one concept's strength fixes
   another's weakness. Keep the two or three strongest.
2. **Map assumptions** of the leading concepts: each assumption by type
   (value, usability, feasibility, viability, ethics), importance and the
   evidence behind it. The **important, weakly evidenced** ones are the ones
   to test.
3. **Test cheaply, before choosing.** For each, pick the cheapest test that
   could prove it wrong, and write the pass and fail criteria **before**
   running it: a walk-through against a real past situation, a logic
   prototype (a state machine you can click through), UI prototype variants,
   a technical spike, a concierge or wizard-of-oz run, reading prior art's
   issue tracker. If Matt Pocock's `prototype` skill is available, use it for
   logic and UI prototypes; otherwise follow `references/methods.md` §5.
   Keep prototypes out of the main code and record what each one settled.
4. **Pre-mortem** the leader: "It is three months later and this failed.
   Why?" Each plausible cause becomes a rabbit hole to patch, a no-go, or a
   reason to switch concepts.
5. **Steelman the runners-up**: what each would have done better. If a
   steelman wins, switch.
6. **Let the owner choose.** One illustrated page (an Artifact, loading
   `artifact-design` first; otherwise a Markdown file) with each finalist,
   today's baseline, the scores, the test results and a recommendation. Ask
   for one choice and, for every rejected concept, one line of why. Rejection
   reasons often expose a constraint the pass missed: add it to `00`.
7. **Record the decision** with its rationale (question, options, criteria,
   choice) in `03-decision.md` and in the project's decision records, quoted
   in the owner's words, dated. Write an ADR only when the choice is hard to
   reverse, surprising without context and a real trade-off.

## Phase 4 · Shape (`04-concept.md`)

Read `references/methods.md` §6 and use the template. Shaped work is **rough**
(leaves room for design and engineering judgement), **solved** (the main
elements and how they connect are decided, the big risks removed) and
**bounded** (an appetite and explicit no-gos):

- **Purpose and outcome**, and the target opportunity it serves.
- **The concepts**, each with purpose, state, actions and operational
  principle, and how they synchronise (when an action in one triggers an
  action in another).
- **The conceptual model**: objects, attributes, operations, relationships, as
  simple as the job allows; independent of any screen.
- **Glossary terms** it adds or sharpens, written to `GLOSSARY.md` when the
  project keeps one (no implementation detail in it).
- **Key scenarios:** the operational principles as walk-throughs, plus first
  run, error and recovery, returning user, second user, edge cases from the
  use-case catalogue. Each names the use cases it serves.
- **Breadboard** (places, affordances, connections) or a fat-marker sketch for
  anything with a surface; the CLI or API shape for tools.
- **Appetite, rabbit holes (patched) and no-gos.**
- **Success signals** and how and when each will be checked.
- **Open questions for the technical pass**, phrased as questions, not as
  architecture.

Optionally, for a product or anything that must be sold to others, **work
backwards**: a one-page announcement and FAQ written as if it shipped. If it
is hard to write convincingly, the concept is not ready.

Show the owner the shaped concept and ask: *"Is this what we're building?"*
That confirmation hands over to a technical pass (`technical-expert-research`,
phases 0–2, scoped to the concept) and then to planning and building.

## Memory

Write as you go. Rulings, the chosen concept and every rejected concept with
its reason go to the decision records, quoted and dated. Terms go to
`GLOSSARY.md` the moment they resolve. Prototypes are recorded with the
question they answered and where they live. When a later finding contradicts
an earlier note, correct it at once.

## Reference files

- `references/methods.md`: opportunity mapping, conceptual models, concept
  design (purpose, operational principle, integrity), generation methods,
  selection (Pugh, assumption mapping, test menu, pre-mortem), shaping
  (appetite, breadboards, rabbit holes, no-gos), working backwards. Read
  before phases 1, 2, 3 and 4 as pointed to above.
- `references/sources.md`: method literature, where to find prior art and
  analogues, researcher briefing. Read before phase 1 step 4 and phase 2.
- `references/templates.md`: the concept frame, `01`–`04`, the concept card and
  the researcher appendix.
