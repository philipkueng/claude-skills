# Sources for technical research

## Contents

1. Evidence order
2. Honesty rules
3. Source catalogue
4. Analogous systems by abstract problem
5. Briefing researcher subagents
6. Search recipes

## 1. Evidence order

Prefer the strongest evidence that answers the question:

1. **The system itself, running:** production behaviour, the deployed bundle,
   the device, logs, CI history, incident notes, the project's issues. Lead
   with that fact whenever it shapes the answer.
2. **Source code** of the libraries, platform and mature projects, pinned to
   the version in use and linked to the file and line (AOSP, AndroidX, the
   framework's repo, the published package's actual `dist/`). Code is what
   ships; docs are what someone meant.
3. **Official docs for the version in use**, release notes, changelogs,
   migration guides, deprecation notices. Changelogs often say *why* a
   behaviour changed.
4. **Issue trackers and discussions** of the libraries involved: the best map
   of known failure modes and of fixes that didn't work.
5. **Standards and specs:** RFCs, W3C/WHATWG (HTML, fetch, postMessage), ECMA,
   platform specs, OWASP ASVS and cheat sheets, ISO/IEC 25010.
6. **Engineering writing with data:** postmortems, engineering blogs that
   measured something, conference talks with numbers.
7. **Studies:** give n, venue and method; say when a result is small, lab-only
   or self-reported.
8. **Opinion pieces and roundups:** weakest; use them only to find primary
   sources.

## 2. Honesty rules

- Mark every source *(opened)*, *(seen in results)* or *(snapshot)*. Never cite
  something you didn't read as if you had.
- **Link check:** fetch every URL cited and report the count ("41 of 43
  returned 200"); name the ones that failed. Don't work around a block; replace
  a blocked secondary source with a primary one.
- **Version-tag** behaviour that depends on a version ("[React 19+]",
  "[Android 13+]", "[Node ≥ 22]", "[targetSdk ≥ 35]"), and check guidance
  against the version in use, not the latest.
- Mark claims **reproduced** on the real runtime; for everything else, say
  whether it rests on source read or on docs.
- Separate **evidence** (observed, measured), **opinion** (what an author
  recommends) and **our inference**.
- Every appendix ends with **Things I could not confirm**.
- A finding that contradicts an earlier note gets checked a second way, and
  the earlier note gets corrected.

## 3. Source catalogue

### Methods and thinking tools
- **SEI quality attribute scenarios, utility tree, ATAM** (Bass, Clements,
  Kazman, *Software Architecture in Practice*): scenarios with measures; risks,
  non-risks, sensitivity points and trade-off points.
- **ISO/IEC 25010:2023** product quality model, as a checklist.
- **arc42** (sections 1 quality goals, 10 quality scenarios, 11 risks) and the
  **C4 model** for diagrams.
- **ADRs** (Michael Nygard's format; adr.github.io).
- **Threat modeling:** Shostack's Four Question Framework; STRIDE; OWASP
  Threat Modeling Cheat Sheet.
- **Fitness functions** (Ford, Parsons, Kua, *Building Evolutionary
  Architectures*): automated checks that keep a quality from drifting.
- **Hotspots and temporal coupling** (Adam Tornhill, *Your Code as a Crime
  Scene* / *Software Design X-Rays*; code-maat).
- **Legacy change** (Michael Feathers, *Working Effectively with Legacy
  Code*): characterization tests, seams.
- **Refactoring catalogue** (Martin Fowler, refactoring.com) for naming each
  change.
- **Deep modules** (John Ousterhout, *A Philosophy of Software Design*); Matt
  Pocock's `codebase-design` / `improve-codebase-architecture` skills (deletion
  test, seams, "one adapter is a hypothetical seam").
- **Diagnosis** (Matt Pocock's `diagnosing-bugs`): red-capable feedback loop
  first, ranked falsifiable hypotheses.
- **Choose boring technology** (Dan McKinley, innovation tokens) when an option
  adds a new tool.
- **Reliability:** Google SRE books (SLOs, error budgets, production
  readiness), DORA metrics for delivery.
- **Pre-mortem** (Gary Klein).

### Security and supply chain
- OWASP ASVS, OWASP Cheat Sheet Series, OWASP Top 10 (web, API, mobile).
- OSV.dev, GitHub Advisory Database, NVD; OpenSSF Scorecard; SLSA; Sigstore.
- Platform security docs (Android security best practices, MDN web security,
  CSP, `postMessage` origin checks).

### Versions and support
- endoflife.date; each framework's release and support policy; Node.js
  release schedule; Android API level distribution and Play target-SDK rules.

### Platform and library truth
- MDN, web.dev, WHATWG specs; Android Developers + AOSP source (cs.android.com);
  the library's GitHub repo at the tag in use; the published package contents
  (`npm pack`, unpkg, the AAR/JAR).
- Search code across projects: grep.app, Sourcegraph, GitHub code search.

### Mature open-source projects to read
Pick ones in the same or an analogous domain and read how they solve the
problem, pinned to a commit: e.g. Vite, Vitest, Storybook, Playwright (dev
tools); Ghost, Discourse, Mastodon (web apps); Signal, Element, AntennaPod,
Thunderbird for Android (mobile); Home Assistant (integrations); Grafana
(dashboards); Pym.js, Datawrapper's embed code (iframe embeds).

## 4. Analogous systems by abstract problem

Start from the abstract class in `00-problem.md`, not only the product's own
category.

| If the abstract problem is… | Also look at… |
| --- | --- |
| a faithful stand-in for a system you don't control | service virtualization (WireMock, Mountebank), consumer-driven contract tests (Pact), spec-generated mocks (Prism, MSW), emulators (Firebase, LocalStack), staging twins, recorded fixtures (VCR, Polly.js) |
| keeping a contract from drifting | contract tests, schema registries, snapshot/golden tests, fitness functions in CI, canary probes |
| content that must stay exact | checksums, golden files, signed artefacts, reproducible builds |
| work that must survive interruption | journaling, write-ahead logs, Android `WorkManager`, idempotent jobs, sagas |
| upgrades over users' existing data | database migration tools (Room, Flyway, Alembic), upgrade tests from old builds, feature flags |
| a release that must not ship broken | release trains, staged rollouts, signed builds, release checklists turned into CI gates |
| one maintainer plus an agent | boring technology, few dependencies, docs-as-code, ADRs, tight test loops |
| messages across frames, processes or devices | postMessage protocols (Pym.js, iframe-resizer), IPC schemas, protobuf/JSON Schema |
| slow feedback when developing | hot reload, dev servers, preview environments, test impact analysis |

## 5. Briefing researcher subagents

Each researcher has only its brief, so make it complete:

- **Give:** the problem statement, the abstract class, the ranked quality
  goals with scenarios, the hard constraints, the versions in use, its
  problems (wording from 01), the evidence order and honesty rules (point to
  this file), the output path and the appendix template from `templates.md`.
- **Give persistent paths only.** Point to `docs/tech/evidence/` and the repo,
  never to a scratch directory that may vanish while it runs.
- **Don't give** (for design questions): a description of the current design
  or your favourite fix. It reads the code itself *after* the outside
  research, and reports "what the code does today" as a separate, checked
  section.
- Ask for **at least three genuinely different options** per problem (one of
  them "change nothing" or "delete it" where honest), exact values from source
  where possible, the test that would have caught the problem, **when the
  obvious fix is wrong**, and a **Limits / Things I could not confirm** section.
- Make one area the analogous systems on purpose.
- Launch the researchers in one message so they run in parallel, and tell
  them which files they may write (their appendix only).

## 6. Search recipes

- Library truth: `site:github.com <lib> <symbol>`, grep.app for an exact
  string, the repo's `CHANGELOG.md` at the version in use.
- Why it changed: `<lib> changelog <feature>`, `<lib> "breaking change"
  <feature>`, the PR that introduced it (`git log -S` in the library repo).
- Known failures: `is:issue <lib> <symptom>`, sorted by reactions; closed
  issues with "won't fix" explain limits.
- Version support: `endoflife.date/<product>`.
- Advisories: `osv.dev/list?q=<package>`.
- Patterns from mature projects: grep.app for the API in question across
  repos, then read two or three real call sites.
