# Templates

Skeletons for each file. Fill them in, drop sections that don't apply to this
pass, and keep the headings stable so later passes can find things.

Every file opens with an italic provenance line:

*UX pass, YYYY-MM-DD, focus: <whole app | part>. Phase N of 3. Written from:
<code paths, screenshots, interview rounds, appendices>.*

(Phase 0 says "Phase 0 of 3": it is the groundwork before the three phases.)

---

## `00-problem.md`

```md
# <Focus>: the problem

*UX pass, DATE, focus: …. Phase 0 of 3. Written from: recon of …, interview rounds 1–N.*

## The request
> "<the owner's request, verbatim>"

## The problem
<One paragraph: who struggles, in what situation, with what current workaround,
and what it costs them. No solution words.>

## Ladder of abstraction
| Rung | Statement |
| --- | --- |
| Concrete ask | <what was asked for> |
| Job to be done | When <situation>, I want to <motivation>, so I can <outcome>. |
| Underlying need | <the top of the why-ladder> |
| Abstract problem class | <the general problem this is a case of> |
| Analogous domains | <3–7 fields/products facing the same abstract problem> |

## Who
| Actor | Situation | Frequency / pressure | Must not fail for them because… |

## Forces
- **Push** (away from today): …
- **Pull** (toward something better): …
- **Anxiety** (about changing): …
- **Habit** (keeping it as is): …

## Why it is the way it is
| Decision in the product | Reason (owner / commit / doc) | Status |
| --- | --- | --- |
| <e.g. default height 600px> | <why> | keep · open · accident |

## What "solved" looks like
- <observable signal, not a feature>

## Constraints
- **Hard:** <ruling / legal / platform / brand>, see [decision](…)
- **Soft:** <preference / habit>, can be challenged

## Non-goals
- …

## Risky assumptions
| Assumption | If wrong… | How to check |

## Parked ideas
- <ideas that came up during the interview, for phase 2 to test>

## Open questions
- <anything still unknown; marked *(assumed)* where a guess was used>
```

---

## `01-status-quo.md`

```md
# <Focus>: status quo

*UX pass, DATE, focus: …. Phase 1 of 3. Written from: …*

## 1. The topic
## 2. Constraints any solution must keep
## 3. Surfaces and entry points
| Surface | Reached from | Code |
## 4. Behaviours
## 5. Flows
### F1 · <name>
1. …
- Edge / error: …
- Empty / first run: …
- Hidden: …
- Shown in: `<screenshot path>`
## 6. Use-case catalogue
| # | Actor | Situation | Goal | Source (code / owner / analogue / edge) | Served? |
## 7. Problems, ranked
| # | Problem | Where | Who / how badly | Severity |
### Not problems (checked)
```

---

## `02-research.md`

```md
# <Focus>: research

*UX pass, DATE, focus: …. Phase 2 of 3. Written from: appendices A–C, …*

## Limits
- <blocked sites, paywalls, missing evidence>

## Our own data
- <facts from the product's own data that shape the answers>

## P1 · <problem>
### References
| # | Reference | Type | What it does | Idea worth borrowing |
### What the evidence says
> "<quote>" (<link>) *(opened)*
*Fit:* …
### Patterns
| Pattern | Seen in | Fit |
### Solution directions
1. … 2. … 3. … (including "change nothing" where honest)

## Current vs best known
| Problem | What we do | What the best do | Gap | Verdict |
### Steelman of what's built
- <for each "rethink": what today's design gets right>

## Across the problems
## The three strongest ideas
### Fits today's rulings
### Needs a ruling from the owner
## Proposals (summary of the appendices)
## Not proposed
```

---

## Researcher appendix (`research-<letter>-<theme>.md`)

```md
# Research <letter>: <theme>

*UX pass, DATE. Appendix to 02. Problems: P…*

## Limits
## 1. References
| # | Reference | Type | Opened? | What it does | Take |
## 2. What the evidence says
## 3. Patterns
| Pattern | Seen in | Fit |
## 4. Proposals
### <Proposal name>
- **Solves:** P…
- **Layout / interaction:** …
- **Copy:** "<exact words>"
- **Motion:** <duration, curve> or none
- **Accessibility:** role, label, what a screen reader says, target size, contrast
- **Exact values from shipped code:** <link to file@commit>
- **Risk:** … **Mitigation:** …
## Not proposed
```

---

## `03-recommendations.md`

```md
# <Focus>: recommendations

*UX pass, DATE, focus: …. Phase 3 of 3. Written from: 00–02.*

## Built
| # | Recommendation | Problem / use cases | Rests on | What changed | Verified by | Signal |

## Open, waiting for the owner
| # | Recommendation | Problem | Why it waits | Closest fit inside today's rulings |
<!-- after a ruling: keep the row, strike the old text, add
**Built as U6 (owner, DATE)** or **Declined by the owner (DATE): "their words"** -->

## Rejected by the research, not proposed
## Left as it is
## Verification
- Surfaces looked at (light/dark, narrow/wide): …
- Found and fixed while verifying: …
- Tests: <command> → all green
## State
```
