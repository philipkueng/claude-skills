# Interviewing the owner: understanding WHY

The goal is a shared understanding of the problem underneath, deep enough to
abstract it. You are not collecting feature requests. A feature request is a
solution someone has already chosen; the interview walks back from it to the
need it was meant to meet.

## Contents

1. Round format
2. Working the question tree
3. Question families
4. Traps
5. When to stop
6. Recording as you go

## 1. Round format

```
❓ **Q1** - **<short title>**: <the question; context from the code if it helps; options if it is a choice>

➡️ <your recommended answer, worded so "yes" accepts it>

---

❓ **Q2** - **<short title>**: …

➡️ …
```

- About 3–6 questions per round. Fewer when the answers will reshape the tree a
  lot.
- Each question stands on its own: quote the code, commit or copy you're asking
  about, so the owner doesn't need to remember it.
- A recommendation is a hypothesis you're putting up for correction. Base it on
  what you read in recon. A confident wrong guess often draws out a better
  answer than an open question does ("No, it's not about clutter, legal asked
  for it").
- For a crisp multiple-choice question, `AskUserQuestion` works well. For "why"
  questions, use plain text rounds, because the free-form answer is the point.

## 2. Working the question tree

Every answer branches into the questions that hang off it. The **frontier** is
every question whose prerequisites are settled. Ask the whole frontier, then
wait. After each round:

1. Mark settled decisions; write rulings and terms down right away (section 6).
2. Recompute the frontier: what did these answers unlock, and what did they
   make irrelevant?
3. Check new claims against the code, and raise contradictions in the next
   round.

Facts are yours to find, decisions are the owner's. If a question needs a fact
(how many users hit this path, what a competitor does, what the code does on
error), look it up, in a subagent if it is slow. Hold back only the questions
downstream of it.

## 3. Question families

Pick what the situation needs; you don't have to use every family.

### Why-ladder (climb from feature to need)

Ask "why does that matter?" until you reach a value, a hard constraint or an
outside fact. That is usually 3–5 steps, and the last rung is the real problem.

> "You want a width dropdown." → why? → "to check mobile." → why does mobile
> matter here? → "most readers are on phones and embeds break there." → what
> happens when one breaks? → "it ships broken and the desk finds out from
> readers." → **Underlying need: catch layout breakage before publication, in
> the conditions most readers have.** A dropdown is one possible answer. A
> real-viewport check, a CI screenshot matrix or a pre-publish checklist are
> others.

Stop climbing when the answer is a value ("our readers deserve…") or outside the
product's control. Going further turns into philosophy.

### Jobs to be done

- *Situation:* "When does this come up? What were you doing just before?"
- *Motivation:* "What were you trying to get done?"
- *Outcome:* "How did you know it worked? What did you do next?"
- *Four forces:* what **pushes** them away from the current way, what **pulls**
  them toward a new one, what **anxieties** hold them back, and which **habits**
  keep them where they are. A solution has to beat anxiety and habit, not just
  offer pull.
- Write the job as: **When** <situation>, **I want to** <motivation>, **so I
  can** <outcome>.

### Last-time questions (real behaviour, not opinions)

- "Tell me about the last time you did X. Walk me through it."
- "What did you do instead, before this existed?" (That is the real competitor.)
- "What was annoying about it, and what did you do about it?"
- Avoid "Would you use…?", "Do you like…?" and "Should it have…?". Answers to
  hypotheticals are polite, optimistic and unreliable.

### Chesterton's fence (why the current design is the way it is)

For each load-bearing decision found in recon:

- "Why does X work this way? Was it a deliberate choice, inherited from a
  constraint, or did it just happen?"
- "If we changed X, what would break, or who would complain?"
- "Is the reason still true today?"

Classify the answer: **keep** (deliberate, reason holds), **open** (deliberate,
reason expired or unknown), **accident** (never really decided). Only *keep*
binds the research.

### Who and how many

- "Who else uses this, or is affected by it? Who sets it up, who uses it daily,
  who sees the output?"
- "Roughly how often, and under what pressure (deadline, live, on a phone)?"
- "Who is the person this must not fail for?"

### Success and stakes

- "If this pass works, what's different in a month? What would you notice?"
- "What's the worst thing that could happen if we get it wrong?"
- "What would make you say this was a waste of time?"

### Scope and non-goals

- "What is this explicitly *not* for?"
- "What's off-limits to change? Is that a ruling or a preference?"
- "If you could only fix one thing, which?"

### Counterfactuals (find the core)

- "If this feature vanished tomorrow, what would you do instead?"
- "If you were building it from zero today, knowing what you know, what would
  you keep?"

## 4. Traps

- **Leading questions.** "Don't you think a toggle would be clearer?" plants the
  answer. Ask about the problem, not your idea.
- **Solutioning early.** When an idea comes up, park it in "Parked ideas" and
  return to the problem.
- **Accepting the first why.** The first answer is usually the stated reason,
  and the real one is a rung or two higher.
- **Asking what the repo knows.** If the answer is in the code, docs or git log,
  read it instead of asking.
- **Interrogation fatigue.** If answers get shorter, cut the next round to the
  two questions with the most downstream weight, and make assumptions explicit
  for the rest.
- **Treating taste as constraint.** "I prefer X" is soft. Record it as soft
  unless the owner rules it hard.

## 5. When to stop

Stop when the frontier is empty: every branch visited, nothing silently assumed.
Then say the problem back: the problem statement plus the ladder of abstraction,
in a few lines, and ask *"Is this the problem?"*. Don't start phase 1 until the
owner confirms or corrects it.

## 6. Recording as you go

- A **ruling** (the owner decides something that bounds solutions) goes to the
  decision records now, quoted, with the date.
- A **term** that gets a precise meaning goes to `GLOSSARY.md` now, if the
  project keeps one: one or two sentences, plus the words to *avoid*, and no
  implementation detail.
- Everything else goes to `00-problem.md` when you write it in 0c.
