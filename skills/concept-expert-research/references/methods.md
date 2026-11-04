# Methods for concept work

The working tools of the pass, in the order the phases use them. Use what the
situation needs; a focused pass uses a fraction of this.

## Contents

1. Opportunity mapping
2. Conceptual models
3. Generating concepts
4. Concept design and integrity
5. Testing assumptions cheaply
6. Selecting and shaping
7. Traps

## 1. Opportunity mapping

From Teresa Torres' opportunity solution tree: an **outcome** at the root,
**opportunities** (unmet needs, pains, desires, from the actor's point of
view) under it, **solutions** under the opportunity they serve, and
**assumption tests** under the solutions.

- Fill opportunities from the use-case catalogue, the interview and user
  voice. Unserved and poorly served rows are the richest.
- Word an opportunity so several solutions could serve it: "I can't tell
  whether my embed breaks on phones before it's published", never "I want a
  phone preview".
- Break large opportunities into smaller ones until one could be served
  within the appetite.
- Pick the target by size (how many actors), frequency, severity and fit with
  the appetite. Write down the opportunities deliberately left out.
- Compare and contrast: several solutions per target opportunity, never one.

## 2. Conceptual models

From Johnson and Henderson ("Conceptual Models: Begin by Designing What to
Design", 2002; *Conceptual Models*, 2nd ed. 2024) and Norman's design and
mental models.

A **conceptual model** describes what the system is to the people who use it,
before and apart from the interface:

| Part | Question |
| --- | --- |
| Objects | Which things do people create, find, change and talk about? |
| Attributes | What do they know or set about each thing? |
| Operations | What can they do to each thing? |
| Relationships | What contains, references, depends on or derives from what? |
| Lexicon | One word per concept, used everywhere (UI, docs, code, glossary). |
| Task scenarios | How the jobs from the use-case catalogue run in these terms. |

Rules of thumb:

- **As simple as the job allows.** Every object and operation is something a
  person must learn. Cut what doesn't serve a target opportunity.
- **Task-focused.** Objects come from the actor's domain, not from the
  implementation (a "draft", not a "row with status=0").
- **One lexicon.** If two words name one concept or one word names two, fix
  the glossary first.
- The mental model people already hold (phase 1) is the baseline. A new model
  that fights it needs a reason big enough to pay the learning cost.

## 3. Generating concepts

Diverge before converging. Each method tends to produce a different kind of
answer, so use several:

- **Analogous domains.** Take the analogues from the ladder of abstraction and
  ask: what concept does that field use for this? (Print proofs, staging
  environments, flight simulators, dress rehearsals, recipe mise en place…)
- **Shift the actor.** Who does the work: the person, the system, another
  person, nobody? Automate it, delegate it, crowdsource it, remove it.
- **Shift the time.** Prevent it before, support it during, repair it after.
- **Shift the place.** In the tool, in a separate tool, in the pipeline (CI),
  in the review, on paper.
- **The minimal answer.** A convention, a checklist, a default, a single
  message, a doc. Often the honest winner for a small appetite.
- **Adopt, don't build.** The prior-art product or library, used as it is.
- **Change nothing.** State what that costs, so the other concepts must beat
  it.
- **Extreme constraints.** One hour of work; no UI; offline; ten times the
  users; a novice; under deadline pressure. Each forces a different concept.
- **Inversion.** How would we make the problem worse? Invert each answer.
- **Morphological chart.** Split the job into sub-functions (detect, show,
  decide, act, remember…), list three or four options for each, and combine
  across rows. Good combinations become concepts.
- **The owner's idea, stated fairly.** It enters the pool on equal terms.

Distinctness test: if two concepts have the same objects, operations and
operational principle, they are one concept with two layouts. Merge them.

## 4. Concept design and integrity

From Daniel Jackson (*The Essence of Software*, 2021; essenceofsoftware.com;
"Concept-Centric Software Development", arXiv:2304.14975). A **concept** is a
self-contained unit of functionality with a purpose that people recognise.
Describe each with:

| Part | Meaning |
| --- | --- |
| Name | One word from the lexicon (Trash, Draft, Preview, Upvote, Reservation). |
| Purpose | Why it exists, in terms of a need, not a mechanism. One purpose. |
| State | What it remembers (in the actor's terms). |
| Actions | What people (or the system) can do with it. |
| Operational principle | The archetypal story that shows the purpose being met: "if you delete a file, it goes to the trash, and you can restore it until you empty the trash". The typical case, not an edge case. |

Integrity checks on a concept set:

- **Specificity:** each concept has one purpose, and each purpose is served by
  one concept. A concept with two purposes is overloaded (it will serve both
  badly); two concepts with one purpose are redundant (people won't know which
  to use).
- **No purposeless concepts:** something that exists only because the
  implementation needs it shouldn't be visible to people.
- **Familiarity:** reuse a concept people already know from other tools
  whenever it fits, and keep its usual behaviour. Changing a familiar
  concept's behaviour is worse than inventing a new one.
- **Integrity under composition:** when concepts are combined (synchronised:
  an action in one triggers an action in another), no concept's operational
  principle may be broken. If "delete" in one place silently bypasses
  "trash", the trash's principle is broken.
- **Explainable:** the whole concept set fits in two sentences to an outsider
  (Brooks' conceptual integrity). If it doesn't, there is probably a concept
  too many.
- **Confusion is a concept smell.** Where user voice shows people
  misunderstanding a product, look for an overloaded, redundant or
  unfamiliar concept first.

## 5. Testing assumptions cheaply

From Torres, Bland and Osterwalder (*Testing Business Ideas*: assumption
mapping) and Cagan (four product risks).

1. List each leading concept's assumptions by type: **value** (they want it),
   **usability** (they can use it), **feasibility** (we can build it within the
   appetite), **viability** (it works for the owner: cost, maintenance, legal,
   brand), **ethics** (it harms no one, respects data).
2. Place each on two axes: **importance** (if wrong, does the concept fail?)
   and **evidence** (do we have observed facts, or only belief?).
3. Test the important, weakly evidenced ones, cheapest first. Write the
   **pass and fail criteria before running** the test.

Test menu, roughly from cheapest:

| Test | Good for | Notes |
| --- | --- | --- |
| Walk-through of a real past situation | value, usability | Run the concept against "the last time" from the interview, step by step. |
| Concept card read-back | value, explainability | The owner explains the concept back in their words; gaps show. |
| Prior-art reading | value, usability | Issue trackers and reviews of products using the concept. |
| Logic prototype | usability, model | A clickable state machine (one HTML file) through the hard cases. |
| UI prototype variants | usability | Several radically different variants behind one switch. |
| Technical spike | feasibility | The smallest code that proves the risky part, thrown away after. |
| Concierge / wizard of oz | value | Do the job by hand for a real case before automating it. |
| Fake door | value | Offer it and count who tries (only where real users exist). |

Prototypes are throwaway: built quickly, kept out of the main code, named as
prototypes, and recorded with the question they settled.

**Pre-mortem** (Gary Klein): imagine the chosen concept shipped and failed
three months later; list why. Each cause becomes a rabbit hole to patch, a
no-go, a test, or a reason to switch.

## 6. Selecting and shaping

**Pugh matrix** (concept selection from engineering design, as in Ulrich and
Eppinger, *Product Design and Development*): rows are the criteria agreed in
phase 0; the baseline column is today's workaround; each concept scores +, 0
or − against the baseline per criterion. Sum, but read the pattern more than
the total: look for a hybrid that takes one concept's strengths to fix
another's weaknesses, and re-score. Weight criteria only if the owner ranks
them.

**Design rationale** (questions, options, criteria): record the question, the
options considered, the criteria, the choice and why each loser lost. The
next person to touch this will want to know what was ruled out.

**Shaping** (Ryan Singer, *Shape Up*):

- **Appetite:** the time the owner wants to spend, as opposed to an estimate.
  Fixed time, variable scope: when it doesn't fit, cut scope, don't stretch.
- **Elements:** the main parts and how they connect, at a higher level than
  wireframes.
- **Breadboard:** places (screens, commands, states), the affordances in each
  (buttons, fields, flags), and lines for where each affordance leads. ASCII is
  enough.
- **Fat-marker sketch:** a sketch too coarse to argue about pixels.
- **Rabbit holes:** parts too unknown or open-ended to bet on. Patch each:
  decide it now, cut it, or test it.
- **No-gos:** what is explicitly not part of this.
- Shaped work is **rough, solved and bounded**.

**Working backwards** (Amazon PR/FAQ): a one-page announcement written as if
the thing shipped, plus the questions a sceptical reader would ask and the
answers. If it is hard to write convincingly, the concept isn't ready.

**Story map** (Jeff Patton), for the hand-over to planning: the backbone of
activities left to right, the steps under each, and a first horizontal cut
that runs end to end: the walking skeleton.

## 7. Traps

- **Anchoring on the first idea.** It got there first, not because it is best.
  It must win the matrix like the others.
- **Variants posing as alternatives.** Three layouts of one concept are one
  concept.
- **Criteria after the fact.** Criteria written after the concepts bend toward
  the favourite. Agree them in phase 0.
- **Feature soup.** Adding a concept for every use case. Serve the target
  opportunity; park the rest.
- **Solving in the abstract.** Every concept gets a walk-through of a real past
  situation, not an imagined one.
- **Testing what is already known.** Test the important, weakly evidenced
  assumptions only.
- **Over-shaping.** Pixel decisions and architecture belong to building and to
  the technical pass. Shape the concept, leave room.
