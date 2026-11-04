# Templates

Skeletons for each file. Drop sections that don't apply; keep headings stable
so later passes can find things. Every file opens with a provenance line:

*Concept pass, YYYY-MM-DD, focus: <…>. Phase N of 4. Written from: <files,
interview rounds, appendices, tests>.*

---

## Concept frame (section added to `00-problem.md`)

```md
## Concept frame

*Concept pass, DATE. Added to the shared problem file.*

### Outcome
<the observable change that means success>

### Appetite
<time the owner would spend before stopping; who set it>

### Who judges
| Role | Who | What they need from it |
| Decides / Uses / Pays / Maintains | … | … |

### Risks as seen at the start
- **Value:** … - **Usability:** … - **Feasibility:** … - **Viability:** … - **Ethics:** …

### Criteria (agreed before concepts)
| # | Criterion | From (solved signal / constraint / appetite) | Weight (if ranked) |
```

---

## `01-landscape.md`

```md
# <Focus>: concept landscape

*Concept pass, DATE, focus: …. Phase 1 of 4. Written from: …*

## Opportunity map
<outcome → opportunities → sub-opportunities, as an indented list or ASCII tree>

## Target opportunity
- **Chosen:** … **Why:** size, frequency, severity, fit with appetite
- **Deliberately not targeted:** …

## The model people already hold
| Object | Attributes | Operations | Related to | Their word for it |

## Familiar concepts on hand
| Concept | Known from | Its purpose | Fits here? |

## Prior art
| # | Product / library / process | Concepts it uses | Health | Adopt cost | Fit |

## Constraints any concept must keep
- <hard constraint>, see [ruling](…)
```

---

## `02-concepts.md`

```md
# <Focus>: concepts

*Concept pass, DATE, focus: …. Phase 2 of 4. Written from: appendices A–C, …*

## Limits
## What the research says
<per theme: the strongest findings, with links and *Fit:*>

## How the concepts were generated
| Method | Concepts it produced |

## Concept cards
<one card per concept, see below>

## Integrity checks
| Concept | One purpose each | Purposes covered once | Familiar | Composes cleanly | Two-sentence test |

## Merged or dropped while generating
- <concept>: merged into <other> / dropped because …
```

### Concept card

```md
### C<n> · <name>: <one-sentence pitch>

- **Origin:** owner's idea / analogue (<domain>) / minimal / shift actor / combination / adopt
- **Concepts it introduces:**
  | Concept | Purpose | State | Actions | Operational principle |
- **Conceptual model:** <objects, operations, relationships, ASCII if helpful>
- **Walk-through:** <the real past situation from the interview, run through this concept>
- **Sketch:** <fat-marker ASCII or CLI/API shape>
- **Serves:** <use cases / opportunities>
- **Bad at:** …
- **Risks:** value … usability … feasibility … viability … ethics …
- **Size against appetite:** fits / tight / doesn't fit
```

---

## `03-decision.md`

```md
# <Focus>: decision

*Concept pass, DATE, focus: …. Phase 3 of 4. Written from: 00–02, tests T1–Tn.*

## Pugh matrix (baseline: today's workaround)
| Criterion | Baseline | C1 | C2 | C3 | Hybrid |
| … | 0 | + | − | 0 | + |
| **Sum (+/−)** | | | | | |
<what the pattern shows; hybrids formed>

## Assumption map (finalists)
| # | Assumption | Concept | Type | Importance | Evidence | Test? |

## Tests
| # | Assumption | Method | Pass if… | Fail if… | Result | Where it lives |

## Pre-mortem
| Why it failed | Response (patch / no-go / test / switch) |

## Steelman of the runners-up
- **C<n>:** what it would have done better; why that wasn't enough

## Decision
- **Question:** …
- **Options:** …
- **Chosen:** C<n> (owner, DATE): "<their words>"
- **Rejected:** C<n> (owner, DATE): "<their one-line reason>"
```

---

## `04-concept.md`

```md
# <Focus>: the concept

*Concept pass, DATE, focus: …. Phase 4 of 4. Written from: 00–03.*

## Purpose and outcome
## Target opportunity
## Concepts
| Concept | Purpose | State | Actions | Operational principle |
### Synchronisations
- When <action in A>, then <action in B>
## Conceptual model
## Glossary terms (added to GLOSSARY.md)
## Key scenarios
### S1 · <operational principle as a walk-through>  (use cases: …)
### S2 · first run   ### S3 · error and recovery   ### S4 · returning   ### S5 · second user
## Breadboard / sketch / CLI shape
## Appetite
## Rabbit holes (patched)
| Rabbit hole | Patch |
## No-gos
## Success signals
| Signal | How checked | When |
## Open questions for the technical pass
## Working backwards (optional)
```

---

## Researcher appendix (`research/<theme>.md`)

```md
# Research <letter>: <theme>

*Concept pass, DATE. Appendix to 02. Target opportunity: …*

## Limits
## 1. References
| # | Reference | Type | Opened? | Concepts it uses | Take |
## 2. What the evidence says
## 3. Directions
### <direction>
- **Concepts:** purpose and operational principle of each
- **Seen in:** …
- **Known failures / confusion:** …
- **Fit with constraints and appetite:** …
## Things I could not confirm
```
