# Measurements for the inventory

Put the method in every heading ("Dead code (knip + manual trace)"), give each
number its confidence, and keep the commands so the next pass can rerun them.
Use the project's own tooling first; install nothing into the project without
asking (run one-off tools with `npx`, `uvx`, `pipx run` or a scratch copy).

## Contents

1. Size and shape
2. Dead code
3. Duplication
4. Complexity
5. Hotspots and history
6. Architecture
7. Tests
8. Dependencies
9. Secrets
10. Strictness
11. Runtime
12. External contracts
13. How much to trust a number

## 1. Size and shape

- `git ls-files | xargs wc -l` grouped by extension, or `scc` / `cloc` /
  `tokei`. Report files and lines per language.
- Data and generated files in git, `.git` size (`git count-objects -vH`), the
  largest files (`git ls-files -z | xargs -0 du -h | sort -h | tail`), large
  blobs in history (`git rev-list --objects --all` + `git cat-file
  --batch-check`).
- Build artefacts and their size (bundle, APK, image), and what fills them
  (`vite build` with `rollup-plugin-visualizer`, `source-map-explorer`,
  Android `apkanalyzer`).

## 2. Dead code

**List the entry points first**: the manifest or `package.json` `bin` /
`exports` / scripts, routes, tests, CI steps, `scripts/`, cron jobs, and
scripts run by hand that are named in docs or memory. The graph can't see
the hand-run ones, so ask before deleting them.

| Ecosystem | Tools |
| --- | --- |
| JS/TS | `knip` (unused files, exports, dependencies), `ts-prune`, `depcheck` |
| Python | `vulture`, `ruff` (F401 unused imports), an AST reference count |
| Kotlin/Java | IDE "unused declaration", R8 `-printusage`, Android lint `UnusedResources` |
| Go | `staticcheck` (U1000), `deadcode` |
| Rust | compiler warnings, `cargo-udeps` |
| CSS | coverage in DevTools, `purgecss --rejected` |

Trace each candidate by hand before calling it dead: dynamic imports,
reflection, string-built names and config files hide uses. Also look for
stale data on live paths, tracked build output and docs describing behaviour
that no longer exists.

## 3. Duplication

`jscpd` (many languages), PMD CPD, or an 8-line sliding window with literals
and whitespace normalised. More telling than copy-paste: **two ways of doing
one thing** (two HTTP clients, two date libraries, two config readers), which
a grep for the concept finds.

## 4. Complexity

`lizard` (cyclomatic, many languages), ESLint `complexity`, `radon` (Python),
detekt (Kotlin), or indentation density as a language-neutral proxy (Hindle et
al.). Read with judgement: declarative UI nests by nature, and a long flat
`switch` is simpler than its number says. Look for **shallow modules** too:
an interface nearly as complex as its implementation, where understanding one
concept means bouncing between many small files. The **deletion test**: would
deleting the module concentrate complexity (it was hiding it, keep) or just
move it (it was shallow, merge)?

## 5. Hotspots and history

- **Churn × complexity** (Tornhill, *Your Code as a Crime Scene*): change
  counts over 6–12 months (`git log --format= --name-only --since=…`), weighted
  toward recent changes (e.g. a 90-day half-life), times a complexity measure.
  `code-maat` does this and **temporal coupling** (files that change together
  without importing each other).
- **Bus factor / knowledge:** authors per file (`git shortlog -sn -- <path>`).
- **Fix commits:** `git log --grep='fix\|revert\|hotfix' --name-only` shows
  where bugs cluster.
- Say how low the confidence is for a young repo, few authors or large
  squashed commits.

## 6. Architecture

- Layers and **import direction** (`madge --circular`, `dependency-cruiser`,
  `pydeps`, `import-linter`, Gradle module graph); cycles; who imports a vendor
  SDK directly (vendor coupling).
- **Seams:** where can behaviour be swapped for a test? One adapter is a
  hypothetical seam, two (production + test) is a real one.
- Draw it at C4 context and container level; deeper only where a problem is.

## 7. Tests

- A table: Area | Tests | Kind (unit / integration / e2e / contract) | Notes.
  Name what has **none**, and what **can't be tested through its current
  interface**.
- Coverage only as a map of untested areas, never as a goal (`vitest
  --coverage`, `pytest --cov`, JaCoCo).
- Flakiness from CI history (`gh run list --status failure`, reruns) and
  suite time.
- Test strength, where it matters: mutation testing (`stryker`, `mutmut`,
  `pitest`, `cargo-mutants`) on the core rules, or a hand-made mutation on a
  copy.

## 8. Dependencies

- Outdated: `npm outdated`, `pnpm outdated`, `pip list --outdated`, `uv tree
  --outdated`, Gradle versions plugin, Android lint `GradleDependency`,
  `cargo outdated`.
- Advisories on **reachable** paths: `npm audit` / `osv-scanner` / `pip-audit`
  / `govulncheck` (which checks reachability) / GitHub Dependabot alerts. An
  advisory in a dev-only or unreachable path is a different risk from one in
  the runtime path: say which.
- Support windows: endoflife.date for runtimes and frameworks; the release
  policy page of each major library.
- Lockfile present, committed and used in CI (`npm ci`, `--frozen-lockfile`).
- Health of key dependencies: OpenSSF Scorecard, last release, open issue
  trend, bus factor of the maintainers.
- Name gaps: a tool that isn't installed, a registry that needs a login.

## 9. Secrets

- The whole history, not only HEAD: `gitleaks detect`, `trufflehog git
  file://.`, or `git log --all -p -G'<key patterns>'`.
- `git check-ignore -v` for `.env`, keystores, credential files; what CI
  prints in logs.
- Report a found secret by file and commit, **never its value**, and treat it
  as compromised: rotation is the owner's call.

## 10. Strictness

- A clean recompile's warnings (count and kinds), type-check strictness
  (`tsconfig` `strict`, mypy/pyright mode, Kotlin `allWarningsAsErrors`).
- Lint counts by rule; **every suppression** (`eslint-disable`, `# noqa`,
  `@Suppress`, `@ts-ignore`, baseline files) and whether its reason still
  holds.

## 11. Runtime

Measure what the quality scenarios name, on the real runtime, several runs,
report the median and the spread:

- Start time (Android `am start -W`, Lighthouse / WebPageTest, `hyperfine`
  for CLIs), frame drops (logcat "Skipped N frames", Performance panel),
  memory, request latency (p50/p95), build and test time.
- Behaviour under the failure conditions from the key paths: offline, slow
  network, process death, low disk, double trigger.

## 12. External contracts

For every contract with something you don't control (a host page, an API, a
store, a device, a file another tool reads):

- **Measure the other side as it runs today:** fetch the production page or
  bundle and read the code that keeps the contract, probe the API with real
  and edge inputs (`curl`, a small script), capture the traffic. Vary the
  inputs: one probe proves one case.
- Write down the contract as observed (names, message shapes, parameters,
  defaults, ordering, error responses) and where your code keeps it.
- **Re-measure after a change** with a stub on your side that reports what it
  received.
- Note whether anything guards it (contract test, fixture recorded from
  production, CI probe). An unguarded contract will drift.
- Save the captures to `docs/tech/evidence/` with the date and the command.

## 13. How much to trust a number

| Confidence | Means |
| --- | --- |
| high | confirmed in code and traced, or reproduced on the real runtime |
| medium | a strong signal from a tool, not yet traced |
| low | a heuristic (complexity, hotspots in a young repo), a single probe |

A number without a method is an opinion. A number from a tool that wasn't
installed is a gap: name it under Limits.
