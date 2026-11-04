# Templates

Skeletons for each file. Fill them in, drop sections that don't apply, and keep
the headings stable so later passes can find things.

Every file opens with an italic provenance line:

*Technical pass, YYYY-MM-DD, at commit `abc1234` (vX.Y.Z), focus: <whole
system | part>. Phase N of 3. Written from: <code paths, probes, interview
rounds, appendices>.* followed by links to the other files.

(Phase 0 says "Phase 0 of 3": it is the groundwork before the three phases.)

---

## `00-problem.md`

```md
# <Focus>: the problem

*Technical pass, DATE, at commit …. Phase 0 of 3. Written from: …*

## The request
> "<the owner's request, verbatim>"

## The problem
<Who depends on the system, in what situation, what goes wrong or is at risk,
and what it costs. No solution words.>

## Ladder of abstraction
| Rung | Statement |
| --- | --- |
| Concrete ask | … |
| Job the system does | When <situation>, <actor> needs <outcome>, so that … |
| Underlying need | <top of the why-ladder> |
| Abstract problem class | <the general technical problem this is a case of> |
| Analogous systems | <3–7 systems/patterns/tools facing the same problem> |

## Quality goals, ranked
| # | Goal | Scenario (source · stimulus · artifact · environment · response · measure) |
| --- | --- | --- |
| 1 | … | … |
- Matters little here: …

## Threat model
- **What we're working on:** data, trust boundaries, who can reach it
- **What can go wrong:** leak vs loss vs tampering vs outage, and their cost
- **What we'll do about it / out of scope:** …

## How the system actually runs (measured DATE)
<Contracts and behaviour as observed, each with its method. ASCII diagram.>

## Why it is the way it is
| Decision | Reason (owner / commit / doc) | Status | Reversibility |
| --- | --- | --- | --- |
| … | … | keep · open · accident | two-way · one-way |

## What "solved" looks like
- <observable, measurable signal>

## Constraints
- **Hard:** … (link to the ruling)
- **Soft:** …

## Non-goals

## Risky assumptions
| Assumption | If wrong… | How to check | Status |

## Parked ideas

## Open questions
```

---

## `01-inventory.md`

```md
# <Focus>: inventory

*Technical pass, DATE, at commit …. Phase 1 of 3. Written from: …*

## 0. Rules of the house
| Constraint | Where it is stated |
Quality goals (from 00), threat model summary.

## 1. The system
<paragraph + ASCII diagram>

## 2. The stack
| Part | Version in use | Latest | Support until | Source |

## 3. Baseline (method: <commands>)
| Measure | Value |

## 4. Measurements
### Size and shape (method: …)
### Dead code (method: …)
### Duplication (method: …)
### Complexity and shallow modules (method: …)
### Hotspots (method: …, confidence: …)
### Architecture (method: …)
### Tests (method: …)
| Area | Tests | Kind | Notes |
### Dependencies (method: …)
### Secrets (method: …)
### Strictness (method: …)
### Runtime (method: …, n runs, median)

## 5. Contracts with the outside
| Contract | Observed (method, date) | Where our code keeps it | Guarded by |

## 6. Key paths
### K1 · <name>
1. … (`file:line`)
- On failure: …
- On interruption: …
- On retry / double trigger: …
- Under load: …
- On upgrade from an older version: …

## 7. Problems, ranked by risk
| # | Problem | Class | Where / evidence | Who it hurts, how badly | Risk | Effort | Confidence |

## 8. Non-risks (checked; don't reopen)
| Looked at | Why it's fine |

## Limits
- <tools not installed, systems not reachable, numbers with low confidence>
```

---

## `02-research.md`

```md
# <Focus>: research

*Technical pass, DATE, at commit …. Phase 2 of 3. Written from: research/… (link check: N of M returned 200).*

## Limits

## Pass A · per problem
### P1 · <problem>
**References**
1. *Name* (primary / official / spec / research / user voice): link *(opened)*, "short quote". **Take:** …
**What the evidence says** (evidence / opinion / our inference kept apart)
**Options**
| Option | What | Cost | Risk | Reversible? |
| --- | --- | --- | --- | --- |
| A · change nothing | … | | | |
| B · … **Chosen** | … | | | |
| C · … | … | | | |
**When the obvious fix is wrong:** …
**Test that would have caught it:** …
**Left open:** …

## Current vs best known
| Problem | What we do | What mature systems do (refs) | Gap | Verdict |
### Steelman of what's built
- <for each "rethink": what today's design gets right>

## Pass B · best practices per technology
| Technology (version) | Guidance checked | Conforms | Deviates |
- Not worth it here: …

## Across the problems
## The three strongest ideas
### Fits today's rulings
### Needs a ruling from the owner
## Not proposed
```

---

## Research appendix (`research/<area>.md`)

```md
# Research: <area>

> Appendix to 02-research.md, DATE, at commit …. Problems: P…. Link check: N of M returned 200.

## Limits
## P… · <problem>
### What the code does today (checked: `file:line`)
### References
### What the evidence says
### Options
| Option | What | Cost | Risk | Reversible? |
### When the obvious fix is wrong
### Test that would have caught it
### Trial build (if run)
<what was changed in the scratch copy, command, result, what failed and why>
## Things I could not confirm
```

---

## `03-recommendations.md`

```md
# <Focus>: recommendations

*Technical pass, DATE, at commit …. Phase 3 of 3. Written from: 00–02.*

## Baseline
| Measure | Value at `abc1234` |

## Done
| # | Change | Problem | Rests on | What changed (files, refactorings) | Verified (red before → green after) |

## Open, waiting for the owner
| # | Recommendation | Problem | Why it waits | Cost | Reversible? | How to verify |
<!-- after a ruling: keep the row, strike the old text, add
**Done as R7 (owner, DATE)** or **Not done: the owner said "…" (DATE)** -->

## Done, second round

## Guards against drift
| Contract / problem | Guard | Where it runs |

## Rejected by the research, not proposed
## Left as it is
| What | Why (incl. steelman) |

## Verification
- Final run: <command> on <runtime> → ALL GREEN (<counts>)
- Re-measured against the real system: …
- Intermediate failures and their causes: …

## Analyzer deltas
| Measure | Before | After |

## State
```
