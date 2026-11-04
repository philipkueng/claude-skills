# Templates

## The journey file (`docs/ideas/<slug>/README.md`)

The resume point and the index. Keep it short: it points to files, it doesn't
repeat them. Update it at the end of every stage and gate.

```md
# Idea: <short name>

> "<the idea, verbatim>"
> (owner, DATE)

**Size:** Spark / Feature / Product · **Lives in:** <repo path> · **Helpers:** <skills found>

## State
- **Stage:** <n · name> · **Next step:** <the one thing to do next>
- **Waiting for the owner:** <question, or nothing>

## Gates
| Gate | Question | Answer (owner, date) |
| G1 | Is this what you mean? | |
| G2 | Is this the problem, and is it worth solving now? | |
| G3 | Is this what we're building? | |
| G4 | Is this how we build it? | |
| G5 | Slices and test seams right? | |
| G6 | Walking skeleton feels right? | |
| G7 | Solved? | |

## In one paragraph
<the problem, then the chosen concept, then how it's built; filled in as the
gates pass>

## Rulings
- DATE: "<owner's words>" (<what it bounds>)

## Files
- [00 problem](00-problem.md) · [glossary](<path>/GLOSSARY.md)
- UX: [01 status quo](ux/01-status-quo.md) · [02 research](ux/02-research.md) · [03](ux/03-recommendations.md)
- Concept: [01](concept/01-landscape.md) · [02](concept/02-concepts.md) · [03](concept/03-decision.md) · [04 concept](concept/04-concept.md)
- Tech: [01 inventory](tech/01-inventory.md) · [02 research](tech/02-research.md) · [03](tech/03-recommendations.md)
- Plan: [spec](plan/spec.md) · [slices](plan/slices.md)

## Log
- DATE · stage <n>: <what happened, one line>
```

---

## `plan/spec.md`

```md
# <Name>: spec

*Idea journey <slug>, DATE, stage 5. Written from: 00, ux/01–02, concept/04, tech/01–02.*

## Problem
<from the user's side, from 00>

## Solution
<from the user's side, from concept/04: the concepts and their operational principles in plain words>

## User stories
1. As a <actor>, I want <capability>, so that <benefit>. (use cases: U…)
2. …
<long and thorough: every use case the concept serves, including first run,
errors, recovery, second user>

## Decisions
| Decision | Why | Ruling / ADR |

## Test seams
| Seam | What it catches | What it misses |

## Quality scenarios this must meet
<from 00, with measures>

## Out of scope
<the no-gos>

## Success signals
| Signal | How checked | When |
```

---

## `plan/slices.md`

```md
# <Name>: slices

*Idea journey <slug>, DATE, stage 5.*

| # | Slice | Blocked by | Use cases | Seams | Demo / verify | State |
| 0 | Prefactor: … | none | | | suite green | |
| 1 | Walking skeleton: <thinnest end-to-end path of the main operational principle> | 0 | U1 | … | … | |
| 2 | … | 1 | … | … | … | |

### S1 · Walking skeleton
- **What a person can do after it:** …
- **Layers it crosses:** …
- **Tests (red first):** …
- **Verify:** <screenshot / capture / command>
```
