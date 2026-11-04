# Sources for concept research

The evidence order and the honesty rules are the ones the UX pass uses:
`../../ux-expert-research/references/sources.md` §1–2. Mark every source
*(opened)*, *(seen in results)* or *(snapshot)*, put blocked sources under
**Limits**, and separate evidence from opinion from our inference.

## Contents

1. Method literature
2. Where analogues and concept failures show up
3. Finding prior art
4. Briefing researcher subagents

## 1. Method literature

The ideas behind `methods.md`, for when the pass needs the original:

| Source | What it gives |
| --- | --- |
| Daniel Jackson, *The Essence of Software* (2021), essenceofsoftware.com; Jackson et al., "Concept-Centric Software Development" (arXiv:2304.14975) | Concepts with purpose, state, actions and operational principle; specificity, familiarity, integrity, synchronisation. |
| Jeff Johnson and Austin Henderson, "Conceptual Models: Begin by Designing What to Design", *Interactions* 9(1), 2002; *Conceptual Models* (2nd ed., 2024) | Objects, attributes, operations, relationships, lexicon, task scenarios; the model before the UI. |
| Don Norman, *The Design of Everyday Things* | Mental models, the designer's model versus the user's model, discoverability. |
| Fred Brooks, *The Mythical Man-Month*, "Aristocracy, Democracy and System Design" | Conceptual integrity as the most important design consideration. |
| Teresa Torres, *Continuous Discovery Habits* (2021), producttalk.org | Opportunity solution trees, compare and contrast, assumption testing. |
| David Bland and Alex Osterwalder, *Testing Business Ideas* (2019) | Assumption mapping (importance × evidence), an experiment library. |
| Marty Cagan, *Inspired* | The four product risks: value, usability, feasibility, viability. |
| Ryan Singer, *Shape Up* (basecamp.com/shapeup) | Appetite, breadboarding, fat-marker sketches, rabbit holes, no-gos, the pitch. |
| Karl Ulrich and Steven Eppinger, *Product Design and Development* | Structured concept generation (decomposition, external and internal search), concept screening and scoring (Pugh). |
| Gary Klein, "Performing a Project Premortem", *HBR*, 2007 | The pre-mortem. |
| Colin Bryar and Bill Carr, *Working Backwards* (2021) | The PR/FAQ. |
| Jeff Patton, *User Story Mapping* (2014) | Backbone, walking skeleton, release slices. |
| Kees Dorst, *Frame Innovation* (2015) | Reframing a problem through the themes underneath it. |
| Design Council, the Double Diamond | Diverge and converge twice: on the problem, then on the solution. |

## 2. Where analogues and concept failures show up

- **Products in analogous domains:** their help centres name their concepts
  (look at the nouns in the docs' table of contents) and their changelogs say
  why a concept changed.
- **Confusion in user voice:** search issue trackers, forums and reviews for
  "what is the difference between", "I thought it would", "where did my … go",
  "confusing". Confusion clusters around an overloaded, redundant or
  unfamiliar concept.
- **Concept catalogues:** Jackson's case studies (essenceofsoftware.com, his
  MIT 6.1040 course notes) analyse familiar concepts in real apps, including
  failures.
- **Design system and service guidance with rationale:** GOV.UK Service Manual
  and Design System, Apple HIG, Material: the "why" behind a pattern is often
  a concept argument.
- **Post-mortems and "why we removed X" posts:** the strongest evidence that a
  concept failed in practice.

## 3. Finding prior art

Search before inventing. Prior art may make the best concept "adopt X".

- `"<abstract problem>" tool`, `"<job>" app`, `alternative to <product>`.
- GitHub: topic pages, awesome-lists for the domain, code search for the core
  operation; check stars, recent commits and open issues for health.
- Product Hunt, Hacker News "Show HN", app stores, AlternativeTo.
- Package registries for the project's ecosystem (npm, PyPI, crates.io…) when
  the idea is a developer tool.
- The project's own history: was this tried before in this repo (`git log -S`,
  closed issues, removed code)? Why did it go?

For each candidate: what it does, which concepts it uses, how healthy it is,
what it costs to adopt, and why it does or doesn't fit the constraints.

## 4. Briefing researcher subagents

Each researcher has only its brief, so make it complete and **unanchored**:

- **Give:** the outcome, the target opportunity, the abstract problem class,
  the analogous domains, the hard constraints, the appetite, the evidence order
  and honesty rules (point to the UX sources file), the output path and the
  appendix template from `templates.md`.
- **Don't give:** the owner's idea, your favourite concept or a description of
  what is built. A researcher who knows the favourite tends to confirm it.
- Ask for **at least three conceptually different directions**, each described
  as concepts (purpose, operational principle), known failures of each, and a
  **Limits** section.
- Give persistent paths only (`docs/concept/evidence/`, the repo), never
  scratch.
- Make one theme the analogous domains on purpose; launch all researchers in
  one message so they run in parallel.
