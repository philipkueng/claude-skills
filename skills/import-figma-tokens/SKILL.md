---
name: import-figma-tokens
description: >-
  Walk through re-importing / re-syncing design tokens from Figma into the
  dj-library design system, end to end. Use when the user says any of: "import
  new tokens from figma to the design system", "re-sync design tokens", "new
  tokens from figma", "token re-sync", "the designer exported new design.tokens.json", or
  asks to regenerate the DS token CSS after a Figma export. This is a repo-specific,
  human-in-the-loop procedure for /Users/philipkueng/dev/dj-library — it creates a
  worktree, regenerates + verifies CSS, reworks token usages, bumps the version,
  publishes a diff page, and cleans up after merge.
---

# Import new tokens from Figma → the design system

A guided, checkpointed workflow for re-syncing DIV design tokens from a fresh Figma
export into `@handelsblattmediagroup/dj-library-components`. Run it interactively —
several steps **pause for the user** (importing files, reviewing the diff, choosing
a version, merging). Do not blow past those gates.

Repo: `/Users/philipkueng/dev/dj-library` (a monorepo: `components/`, `skeleton/`,
`templates/`). The design system lives in `components/`.

## Mental model (read once)

- **Source of truth:** `components/src/style/design.tokens.json` — the Figma
  variables exported with the free **Tokens Brücke** plugin (W3C DTCG format,
  DTCG option on). Everything downstream regenerates from it. It already carries
  the names of the HMG variables DIV aliases, so there is **no second export**.
- **Loader:** `tools/design-tokens.ts` is the only code that knows the file
  format; it fails loudly if the export shape changed.
- **Generated (never hand-edit):** `components/src/style/generated/*.css`
  (`primitives`, `primitive-hmg`, `semantic`, `components`, `schemes`,
  `tailwind-theme`, `typography-utilities`, `spacing`).
- **The pipeline command:** `npm run sync-tokens` = `generate-tokens` → change
  report → `verify-tokens` (strict). HMG is not an npm dependency: the Figma
  export is the only token source and `HMG_VERSION` the only HMG pin.
- **Safety net:** `verify-tokens` fails the build on drift, unresolved `var()`,
  aliases to variables missing from the export, missing HMG refs, and — crucially — any
  `--div-des-*` referenced in **shipped component source** that no longer exists.
  It does **not** scan `skeleton/` or `templates/_rechner`, so grep those yourself.
- Full pipeline reference: `components/docs/TOKENS.md` (see its "Verifier failure
  modes" table). Token layers: `--div-*` primitives (inlined at build) →
  `--div-des-*` semantic/component (used via Tailwind utilities) → `--hmg-des-*`
  (resolved at runtime inside `<GraphicTemplate>`).

## Non-negotiable conventions

- **Commit prefix:** every commit here is `(design system) <type>: <msg>`
  (e.g. `(design system) chore: re-sync design tokens from Figma`). The user will
  reject commits without the `(design system)` scope.
- **No `Co-Authored-By: Claude` trailer** in this repo.
- **Never push/publish/tag.** The user does that explicitly. Commit locally only;
  `npm version` must use `--no-git-tag-version`.
- **Never create empty commits.** If a step produces no changes (common for
  step 5/7), say so and skip the commit.
- **`design.tokens.json` prettier gotcha:** editing it via Edit/Write may trip a
  prettier hook that reformats the whole file into a huge spurious diff. The user
  pastes the raw export directly, so leave it alone; if it ever needs
  programmatic edits, use a Bash script, not Edit/Write.
- **`templates/_rechner` reimplements DS components** on raw `--div-des-*` tokens
  and **breaks silently on token renames** — always include it in the rework grep.

---

## The procedure

### Step 1 — Create the `new-tokens` worktree

1. Check for leftovers: `git worktree list` and `git branch --list new-tokens`.
   A stale `new-tokens` worktree/branch from a previous run is common (the last
   one was already merged into `main`).
2. If leftovers exist, **surface them and confirm with the user** before deleting
   (don't silently clobber). To remove a stale one:
   ```
   git worktree unlock  .claude/worktrees/new-tokens   # if locked
   git worktree remove --force .claude/worktrees/new-tokens
   git worktree prune
   git branch -D new-tokens                              # safe iff merged/ancestor of main — verify first
   ```
3. **Ask the user for the base branch** (default: `main` — the previous re-sync
   branched off main and merged cleanly; `worktree.baseRef` is unset → the
   harness `EnterWorktree` defaults to `fresh` = `origin/main`, and local `main`
   normally == `origin/main`).
4. Create it with the **EnterWorktree** tool (`name: "new-tokens"`). It creates
   `.claude/worktrees/new-tokens` and switches the session into it. The harness
   may name the branch `worktree-new-tokens` — **rename it to `new-tokens`**:
   `git -C <wt> branch -m worktree-new-tokens new-tokens`. Verify HEAD == main.
5. **Prereqs** (a fresh worktree has no `node_modules`):
   - Fast path (token pipeline only needs `tsx`):
     symlink from the main checkout —
     `ln -s /Users/philipkueng/dev/dj-library/components/node_modules <wt>/components/node_modules`
   - Robust fallback: `cd <wt>/components && npm install`
6. Open it for the user if asked: `code /Users/philipkueng/dev/dj-library/.claude/worktrees/new-tokens`

### Step 2 — Wait for the user to import the export (GATE)

Tell the user to run **Tokens Brücke** on the DIV Design System file (DTCG option
on) and save the result as `components/src/style/design.tokens.json` in the
worktree (overwrite), then **stop** until they confirm.

Warn: don't let an on-save formatter reformat `design.tokens.json`.

### Step 3 — Generate the new CSS

From `<wt>/components`: `npm run sync-tokens`.

- Read the output. `verify-tokens` must end with `✓ Tokens are consistent`.
- A loader error (`design.tokens.json: …`) means the export shape changed or the
  wrong plugin/option was used — re-export before touching the tools.
- Other failures → consult the failure-modes table in `docs/TOKENS.md`.

### Step 4 — Commit the re-sync

Stage the source + regenerated CSS:

```
git add components/src/style/design.tokens.json components/src/style/generated/*.css
git commit -m "(design system) chore: re-sync design tokens from Figma"
```

### Step 5 — Rework token usages across the whole project

Build the old→new map from the generated-CSS diff, then apply it repo-wide.

1. `git diff HEAD~1 -- components/src/style/generated/` (or against the last
   release tag, e.g. `v7.0.1`). Removed `--div-des-*` / `@utility` lines are the
   candidates for renames and removals; a removed line whose value reappears
   under a new name is a likely rename, so confirm each one. Classify every change:
   - **Added** token → nothing to do (net-new; often a new component's tokens).
   - **Value changed, same name** → no source edit needed; `var()` picks it up.
     (Smoke-test if a component consumes it.) List it in the CHANGELOG under
     "Changed" — consumers see it.
   - **Renamed / removed** token → this is the real rework.
2. For each renamed/removed token name, grep the **whole monorepo** (verify-tokens
   only covers `components/src`):
   ```
   grep -rn --include='*.svelte' --include='*.css' --include='*.ts' --include='*.js' \
     '<old-token-name>' components skeleton templates | grep -v node_modules
   ```
   Replace with the new name where the mapping is a clean 1:1.
3. Re-run `npm run sync-tokens` after edits — verify-tokens must stay green.

**If nothing was renamed or removed, there is no rework** — the diff is purely
additive / value-only. Say so; do not invent changes.

### Step 6 — Flag uncertain transitions (do this WHILE reworking)

Whenever a transition is **not** an obvious mechanical 1:1, stop and flag it for
the user rather than guessing. History shows these are real (see `CHANGELOG.md`
beta.4/beta.5): typography and foreground/surface-color restructures often map by
_design intent_, not by name — those must be confirmed with the designer, not
search-replaced. Also flag: a new component's token set with no component in code
(net-new work, out of scope), and value changes to tokens nothing consumes yet.

### Step 7 — Commit the rework

Only if step 5 produced edits:
`git commit -m "(design system) refactor: migrate token usages to <version> names"`
(or a `chore:` message describing the rework). **Skip entirely if no changes.**

### Step 8 — Tell the user it's ready to review (GATE)

Summarize: commits, the real changes, and every step-6 flag. Point them at the
diff (`git -C <wt> diff main..new-tokens`, or VS Code Source Control vs `main`).
Pause for their go-ahead before docs/version.

### Step 9 — Update documentation

- **`components/docs/CHANGELOG.md`** (always): add a `## [<new-version>]` section
  under `## [Unreleased]`, using the existing `### Added / Changed / Removed /
Internal` structure. Note HMG version (unchanged vs upgraded), whether shipped
  components needed migration, and each flagged item. Match the prose style of the
  prior entries.
- **`README.md` / `docs/TOKENS.md`**: only if the change alters something they
  document (e.g. primitive var counts in README, a new utility family, a changed
  scale). Purely component-internal additions usually need no change here.
- **`docs/MIGRATION.md`**: only for a major with breaking token renames/removals.

### Step 10 — Bump the version (GATE: ask first)

**Ask the user which version** (offer the natural next prerelease, e.g.
`X.Y.Z-beta.N+1`, and "promote to stable" as an option). Then:

```
cd <wt>/components && npm version <chosen> --no-git-tag-version   # updates package.json + package-lock.json
git add components/package.json components/package-lock.json components/docs/CHANGELOG.md
git commit -m "(design system) docs: bump to <chosen> and document token re-sync"
```

(Docs + bump group into one commit, matching prior runs.)

### Step 11 — Publish a diff page

Build a **curated** review page as an Artifact (load the `artifact-design` skill
first). Show what actually changed — the real generated-CSS diff (rendered with
+/- gutters), the flags, the version bump, commits, files touched. **Do not** dump
the raw `design.tokens.json` diff (it's huge and mostly reordering; note the count
and how to view it instead). Theme-aware, self-contained, responsive. Give the
user the URL. Ground the visual identity in the DS itself (brand orange `#EF7C00`,
dark ground `#151515`) rather than a generic template.

### Step 12 — Push & open the PR (GATE)

Pushing **is** allowed here — the "never push on my own" rule is about _unprompted_
pushes; by running this workflow the user is asking for it. After they approve the
diff (step 8) and docs/version land:

- A stale `origin/new-tokens` from a prior run is usually an **ancestor of main**
  (already merged), so a plain `git push -u origin new-tokens` **fast-forwards** —
  never force-push without checking. Confirm with
  `git merge-base --is-ancestor <origin-sha> new-tokens`. A plain push can only
  fast-forward or be safely rejected; it never rewrites remote history.
- Give the user the compare URL:
  `https://github.com/handelsblattmediagroup/dj-library/compare/main...new-tokens?expand=1`
- **The user creates the PR and merges** (GitHub usually auto-deletes the remote
  branch on merge). Wait for their "merged" before publishing.

### Step 13 — Publish the package (after merge)

Publish the **already-bumped** version — do NOT run `npm version` again (that skips
the version you just merged and leaves a gap).

1. Pull main: `git -C <repo> fetch origin main:main` (main usually isn't checked
   out — this updates the ref without disturbing the user's active branch).
2. Publish from a dir whose tree == merged main AND has full dev-deps for the
   `prepack` build. The main checkout is often **dirty on a feature branch — don't
   switch it**. The **new-tokens worktree works**: its tree == the merge commit's
   tree, and node_modules is symlinked from the main checkout (= full dev-deps).
   Confirm first: `git rev-parse new-tokens^{tree}` == `git rev-parse main^{tree}`.
3. Ensure GitHub Packages auth (`//npm.pkg.github.com/:_authToken` in `~/.npmrc`;
   the publish target itself comes from `publishConfig.registry` in package.json).
4. Publish with the RIGHT dist-tag (from `<wt>/components`):
   - **Prerelease** (`X.Y.Z-beta.N`): `npm publish --tag beta` — CRITICAL, so
     `latest` stays on the stable line (v6). Consumers opt in via `@beta`.
   - **Stable** (`X.Y.Z`): `npm publish` (defaults to `--tag latest`).

   `prepack` runs the full gate first (svelte-package → verify-tokens → lint →
   build:style → generate-icons → publint); a broken package can't upload and the
   registry rejects a duplicate version, so publish is self-protecting. The
   `dist/` / `.svelte-kit/` it generates in the worktree are gitignored. (The two
   `No bin file found at dist/lint-primitives.js` warnings are harmless — prepack
   builds that bin before packing.)

### Step 14 — Clean up the worktree (after publish)

Everything is merged + published, so the branch is fully contained in `main` and
nothing is lost. Exit the worktree session first if still inside it (`ExitWorktree`
`action:"keep"`), then from the main checkout:

```
git worktree remove --force /Users/philipkueng/dev/dj-library/.claude/worktrees/new-tokens
git branch -D new-tokens          # safe once: git merge-base --is-ancestor new-tokens main
git worktree prune
```

`--force` because the worktree holds gitignored build artifacts + the node_modules
symlink; `-D` is fine once you've confirmed it's an ancestor of main. The remote
branch is usually already gone from the PR merge (`git ls-remote origin new-tokens`
returns empty). `ExitWorktree action:"remove"` also works but refuses when the
branch has commits not on the original branch (the merged ones) unless
`discard_changes:true`, so the explicit git commands above are clearer.

---

## Quick checklist

1. Worktree `new-tokens` off `main` (delete stale first, confirm) → rename branch → node_modules → open
2. **GATE** user imports `design.tokens.json` (Tokens Brücke)
3. `npm run sync-tokens`
4. Commit `(design system) chore: re-sync design tokens from Figma`
5. Diff generated CSS → rework renamed/removed tokens across components + skeleton + templates/\_rechner
6. Flag non-1:1 transitions to the user
7. Commit the rework (skip if none)
8. **GATE** report + user reviews diff
9. CHANGELOG (+ README/TOKENS/MIGRATION if warranted)
10. **GATE** ask version → `npm version <v> --no-git-tag-version` → commit `(design system) docs: bump to <v>…`
11. Publish curated diff-page Artifact
12. **GATE** push branch → give compare URL → user opens PR + merges
13. After merge: pull main → `npm publish --tag beta` (publish the already-bumped version; `--tag beta` keeps `latest` on v6; a stable release → plain `npm publish`)
14. Clean up: remove worktree + local branch (remote usually auto-deleted on merge)
