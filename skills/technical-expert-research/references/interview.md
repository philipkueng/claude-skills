# Interviewing the owner: understanding WHY, technically

The goal is a shared understanding of what the system must be good at and why it
is built the way it is, deep enough to abstract it. You are not collecting fix
requests. "Upgrade X", "add caching", "rewrite in Y" are solutions someone has
already chosen; the interview walks back from them to the need they were meant
to meet.

## Contents

1. Round format
2. Working the question tree
3. Question families
4. Traps
5. When to stop
6. Recording as you go

## 1. Round format

```
❓ **Q1** - **<short title>**: <the question; quote the code, commit, config or measurement it is about; options if it is a choice>

➡️ <your recommended answer, worded so "yes" accepts it>

---

❓ **Q2** - **<short title>**: …

➡️ …
```

- About 3–6 questions per round; fewer when answers will reshape the tree.
- Each question stands on its own: quote the file, line, commit or probe result
  so the owner doesn't need to look it up.
- A recommendation is a hypothesis put up for correction. A confident wrong
  guess often draws out the real reason ("No, the 600px isn't about readers, I
  just copied it from the old tool").
- `AskUserQuestion` suits crisp choices; plain text rounds suit "why"
  questions, where the free-form answer is the point.

## 2. Working the question tree

Every answer branches into the questions that hang off it. The **frontier** is
every question whose prerequisites are settled. Ask the whole frontier, then
wait. After each round:

1. Mark settled decisions; write rulings down right away (section 6).
2. Recompute the frontier: what did these answers unlock or make irrelevant?
3. Check new claims against the code and the running system, and raise
   contradictions in the next round.

**Facts are yours, decisions are the owner's.** "What does production send?",
"Which version is deployed?", "How often does CI fail?", "Does anything import
this?" are facts: measure them. "Should the preview behave like production or
like the docs?" is a decision: ask it. When the owner answers "I don't know" to
a factual question, go and find out, and report what you found next round.

## 3. Question families

### Why-ladder

Ask "why does that matter?" until you reach a value, a hard constraint or an
outside fact, usually 3–5 steps.

> "Upgrade the framework." → why? → "we're two majors behind." → why does
> that matter? → "security fixes stop next spring." → what happens then? →
> "the store rejects builds with known advisories." → **Underlying need: keep
> shipping to the store.** An upgrade is one answer; pinning a patched fork,
> dropping the dependency, or a staged upgrade are others.

### Quality goals as scenarios

Vague qualities can't be tested. Turn each into a scenario with six parts
(the SEI's quality attribute scenario): **source** (who or what), **stimulus**
(what happens), **artifact** (which part), **environment** (under which
conditions), **response** (what the system does), **response measure** (how
much, how fast, how often).

> "It must be reliable." → "When the phone kills the app mid-session
> (stimulus, environment), the session in progress (artifact) is saved
> (response) with at most 1 s of work lost (measure)."

Then ask the owner to **rank** the goals: "if you could only have two of
these, which?" A ranked list is what lets the pass trade one against another.
Use ISO/IEC 25010 (functional suitability, performance efficiency,
compatibility, interaction capability, reliability, security, maintainability,
flexibility, safety) as a checklist of what might matter, not as a form to
fill in.

### Chesterton's fence

For each load-bearing decision found in recon:

- "Why does X work this way? Deliberate, inherited from a constraint, or did
  it just happen?"
- "If we changed X, what would break, or who would complain?"
- "Is the reason still true today?"

Classify: **keep** (deliberate, reason holds), **open** (reason expired or
unknown), **accident** (never decided). Only *keep* binds the research. Check
`git log -S` / `git blame` first, so the question can quote the commit.

### Reversibility

- "If this turns out wrong in a year, how expensive is it to undo?"
- Data formats, schemas, public APIs, URLs, file layouts other tools read and
  anything users have stored are **one-way doors**: they get the most scrutiny
  and wait for the owner. Internal structure is usually a two-way door: decide
  fast and fix later.

### Last incident (real behaviour, not opinions)

- "Tell me about the last time this broke. How did you find out? What did you
  do?"
- "What did you do before this existed?" (the real alternative)
- "Which file are you afraid to touch, and why?"
- "What do you check by hand before a release?" (an untested contract)
- Avoid "Would you want…?" and "Should it support…?": answers to hypotheticals
  are optimistic and unreliable.

### Pre-mortem

"It's six months from now and this system failed badly. What most likely
happened?" Owners name risks in a pre-mortem that they don't mention when asked
"what are the risks?".

### Threat model (Shostack's four questions)

1. What are we working on? (data held, trust boundaries, who can reach it)
2. What can go wrong? (leak, loss, tampering, outage; STRIDE as a prompt)
3. What are we going to do about it?
4. Did we do a good enough job?

Ask what a leak costs and what a loss costs separately: they usually lead to
opposite measures (a lost signing key vs a leaked one).

### Who depends on it

- "Who runs this, who changes it, who consumes its output, who is woken when
  it breaks?"
- "How many people can change this safely today?" (bus factor)
- "What does it talk to that you don't control?" (external contracts)

### Scope, stakes and success

- "What is this explicitly not for?" "What's off-limits to change: a ruling or
  a preference?"
- "If this pass works, what's different in a month? What would you notice?"
- "If you could fix only one thing, which?"

## 4. Traps

- **Leading questions.** "Don't you think a monorepo would help?" plants the
  answer. Ask about the problem.
- **Fixing early.** Park ideas in "Parked ideas" and return to the problem.
- **Accepting the first why.** The stated reason ("for performance") is often a
  rung below the real one.
- **Asking what the repo knows.** Read the code, the log and the CI history
  instead.
- **Asking the owner for facts the system can give you.** Probe it.
- **Trusting memory and docs over the running system.** Notes record intent at
  one moment; production may have moved on.
- **Best practice as constraint.** "Everyone uses X" is evidence about X, not a
  requirement of this system.
- **Interrogation fatigue.** If answers get shorter, cut to the two questions
  with the most downstream weight and state your assumptions for the rest.
- **Taste as constraint.** "I prefer X" is soft unless the owner rules it hard.

## 5. When to stop

Stop when the frontier is empty: every branch visited, nothing silently
assumed, the cheap risky assumptions checked. Then say the problem back: the
problem statement, the ladder and the ranked quality goals, in a few lines, and
ask *"Is this the problem?"*. Don't start phase 1 until the owner confirms or
corrects it.

## 6. Recording as you go

- A **ruling** goes to the decision records now, quoted, dated.
- A **term** that gets a precise meaning goes to `GLOSSARY.md` if the project
  keeps one: one or two sentences, words to avoid, no implementation detail.
- A **measured fact** that answers a question goes into `00-problem.md` and
  the project memory with its method and date.
- Everything else goes to `00-problem.md` when you write it in 0c.
