# Skill map

Which skill each stage uses, how the passes behave inside a journey, and what
to do when a helper skill is missing.

## Contents

0. Who calls what
1. Grill with docs (fallback for `grilling` + `domain-modeling`)
2. Running the passes inside a journey
3. Test-first building (fallback for `tdd`)
4. Matt Pocock's skills the owner starts

## 0. Who calls what

Check the session's skill list once in stage 0. Plugin skills appear with a
prefix (`help:…`, `mattpocock-skills:…`); call them by the exact listed name.

| Stage | Skill | If missing |
| --- | --- | --- |
| 1 | `grilling` + `domain-modeling` (Matt Pocock; together they are `/grill-with-docs`) | §1 below |
| 2 | `help:ux-expert-research` | read `../../ux-expert-research/SKILL.md` and follow phases 0–2 |
| 3 | `help:concept-expert-research` | read `../../concept-expert-research/SKILL.md` |
| 3 | `prototype` (Matt Pocock) for logic and UI prototypes | concept `methods.md` §5 |
| 4 | `help:technical-expert-research` | read `../../technical-expert-research/SKILL.md` and follow phases 0–2 |
| 4–5 | `codebase-design` (Matt Pocock) for module and seam vocabulary | plain words: small interface, lots behind it, one clear seam |
| 6 | `tdd` (Matt Pocock) | §3 below |
| 6 | `run` or the project's launch skill, to see it working | the project's scripts |
| 7 | `code-review` (Matt Pocock) or the built-in `/code-review` | read the diff yourself against the spec and the rules |

Matt Pocock's skills install with
`claude plugin install mattpocock-skills@claude-plugins-official`. Suggest it
once if they are missing; never install without the owner's yes.

## 1. Grill with docs

The method of Matt Pocock's `grilling` and `domain-modeling`, for when they
aren't installed.

**Grilling.** Interview relentlessly until there is a shared understanding.
Map it as a **design tree**: every decision branches into the ones that hang
off it. Work it in **rounds**; the **frontier** is every question whose
prerequisites are settled. Ask the whole frontier in one round, number each
question, give a recommended answer worded so "yes" accepts it, then wait. A
question that depends on another still open this round waits for the next.
Facts from the environment are yours: send a subagent for slow ones and hold
back only the questions downstream of it. Done when the frontier is empty and
the owner confirms the shared understanding.

**Domain modelling.** Build the shared language while grilling:

- When the owner uses a term that conflicts with `GLOSSARY.md`, say so at
  once: "the glossary defines X as …, you seem to mean …; which is it?"
- When a term is vague or overloaded, propose a precise one ("account": the
  customer or the login?).
- Stress-test terms with concrete invented scenarios at their edges.
- When the owner states how something works, check the code agrees; raise
  contradictions.
- Write a resolved term to `GLOSSARY.md` immediately (create it lazily at the
  repo root, or follow `GLOSSARY-MAP.md` if the repo has several contexts):
  the term, one or two sentences, the words to avoid. No implementation
  detail: it is a glossary, not a spec.
- Offer an ADR in `docs/adr/` only when a decision is hard to reverse,
  surprising without context and the result of a real trade-off.

## 2. Running the passes inside a journey

These override the passes' own defaults:

- **Paths.** Everything for the idea lives in `docs/ideas/<slug>/`: one shared
  `00-problem.md`, then `ux/`, `concept/`, `tech/`, `plan/`, each with its own
  `evidence/` when needed. `GLOSSARY.md` and `docs/adr/` stay where the project
  keeps them; if `/setup-matt-pocock-skills` ran in the repo, its domain-docs
  layout (under `docs/agents/` and the `## Agent skills` section of
  `CLAUDE.md`/`AGENTS.md`) says where.
- **One problem file.** The UX pass writes `00-problem.md`; the concept pass
  adds its **Concept frame** section; the technical pass adds **Quality
  goals**, **Threat model** and **How it runs** sections. Nobody rewrites
  another pass's sections except to correct a fact, and says so.
- **Don't re-ask.** Before any interview round, read `00-problem.md`, the
  glossary and the journey's rulings. Ask only what is open. A pass's own
  "Is this the problem?" confirmation is the journey's gate; don't ask it
  twice.
- **Stop where the journey says.** UX and technical passes run phases 0–2
  (3–4 happen in stages 6–7). The concept pass runs in full.
- **Provenance lines** name the journey: *"UX pass, DATE, idea journey <slug>,
  stage 2. Phase 1 of 3. Written from: …"*.
- **Status quo / inventory of something not built yet.** UX phase 1 maps how
  people cope today (workaround, tools, manual steps, nothing) and its
  use-case catalogue marks each case served or not *by today's workaround*.
  Technical phase 1 measures the target environment (runtime, stack,
  versions, integrations, contracts, conventions) instead of an existing
  codebase, unless the idea changes an existing one.
- **Researchers stay unanchored.** Brief them with the abstract problem, never
  with the owner's idea or the favourite concept.

## 3. Test-first building

The method of Matt Pocock's `tdd`, for when it isn't installed:

- Tests verify **behaviour through public interfaces**, never internals. A
  test that breaks on a refactor that didn't change behaviour is wrong.
- **Only at the seams agreed in G5.** No test at an unconfirmed seam.
- **Vertical, not horizontal:** one test, then the code to pass it, then the
  next test. Never all tests first.
- **Red before green:** watch each test fail for the right reason before
  writing the code.
- Expected values come from the spec or a worked example, never recomputed
  the way the code computes them.
- Refactoring happens after green, in the review step, not inside the loop.
- Mock only at system boundaries (network, clock, file system), not your own
  modules.

## 4. Matt Pocock's skills the owner starts

Some of his skills can only be started by the owner typing them
(`disable-model-invocation`). The journey produces their outputs itself, and
mentions them where they add something:

| Skill | When to suggest it |
| --- | --- |
| `/grill-with-docs` | The owner wants to grill a follow-up idea on its own. |
| `/wayfinder` | After G2, if the effort is too foggy and large for one journey. |
| `/to-spec`, `/to-tickets` | After G5, to publish the spec and slices to an issue tracker. |
| `/implement`, `/implement-spec` | In creation mode, to build slices in fresh sessions or in parallel. |
| `/handoff` | Moving the journey to another directory, harness or colleague. |
| `/retro` | In stage 7. |
