# Sources for UX research

## Contents

1. Evidence order
2. Honesty rules
3. Source catalogue (by kind)
4. Picking sources by domain
5. Briefing researcher subagents
6. Search recipes

## 1. Evidence order

Prefer the strongest evidence that answers the question:

1. **Our own data first**, whenever it shapes the answer: content counts, usage
   logs, analytics, error logs, support tickets, the project's own issues. Lead
   with that fact.
2. **Open-source code of shipped products**, pinned to a commit and linked to the
   file. Take exact values from it: sizes, durations, curves, copy, thresholds,
   defaults. Code is what actually shipped, not what a blog post claims.
3. **Help centres, docs and changelogs of shipped products.** Changelogs and
   "what's new" posts often say *why* a product changed, which is the most useful
   kind of evidence.
4. **User voice:** app-store reviews, GitHub issues and discussions of comparable
   tools, forum threads, Reddit, Hacker News. Use these to find what real people
   struggle with. Treat it as signal about problems, not as votes for solutions.
5. **Guidelines and research bodies:** NN/g, Baymard, platform guidelines,
   GOV.UK, WCAG.
6. **Peer-reviewed studies:** give n, venue and design. Say when a study is
   small, self-reported, lab-only or abstract-only.
7. **Teardowns and case studies:** useful for patterns. Check whether the author
   had data or only opinions.
8. **Galleries:** for form and craft, not for evidence that something works.

## 2. Honesty rules

- Mark every source as *(opened)*, *(seen in results)* or *(snapshot)*. Never
  cite something you didn't read as if you had read it.
- When a site blocks fetching (403, login wall, paywall, blank JavaScript page),
  list it under **Limits** at the top of the file. Don't work around it, and
  don't describe its content from memory as if you'd seen it.
- Name the gaps in the evidence: "No study compares X with Y", "Only vendor
  claims available".
- Separate **evidence** (what was observed or measured) from **opinion** (what
  an author recommends) and from **our inference**.
- Vendor "best of" lists and SEO roundups are weak, so prefer primary sources.
- Date anything that may be stale: products change, and a 2019 screenshot may
  not be the product today.
- A finding that will carry a recommendation, or that contradicts an earlier
  note, gets checked a second way before it is reported; the earlier note gets
  corrected.

## 3. Source catalogue

Most real-product libraries need a login. If they're unreachable, say so under
Limits and use the open ones.

### Real product screens and flows
- **Mobbin:** large library of real iOS, Android and web screens and flows.
  Login required.
- **Page Flows:** recorded user flows (onboarding, checkout, cancel) and emails.
  Screenlane merged into it.
- **Refero:** web and iOS screens and flows, searchable by pattern.
- **UX Archive:** flows organised by task.
- **Pttrns, Collect UI:** mobile patterns and UI by component.
- **Really Good Emails:** email design and lifecycle copy.
- The product itself: install it, use it, screenshot it. A first-hand look beats
  a library.

### Teardowns, case studies, critique
- **growth.design:** illustrated psychology-led case studies.
- **Built for Mars:** deep UX teardowns and experiments, often with data.
- **GoodUX (Appcues):** short annotated examples of good patterns.
- **UserOnboard:** onboarding teardowns.
- **Baymard Institute:** large-scale e-commerce and form usability research
  (partly free).
- **Deceptive Design (deceptive.design):** dark patterns, to know what to avoid.

### Guidelines and design systems
- Platform guidelines: **Apple HIG**, **Material 3**, **Microsoft Fluent**.
- Public design systems with rationale: **GOV.UK Design System** and **Service
  Manual** (the "why" behind each pattern is published), **IBM Carbon**,
  **Shopify Polaris**, **Atlassian Design**, **GitHub Primer**, **Adobe
  Spectrum**.
- Accessibility: **WCAG 2.2**, **WAI-ARIA Authoring Practices (APG)**,
  **Inclusive Components** (Heydon Pickering), **The A11y Project**.
- Writing and content: **GOV.UK style guide**, **Mailchimp Content Style Guide**,
  Material and Apple writing guidance.
- Heuristics and laws: **NN/g** (10 heuristics, articles, studies), **Laws of
  UX** (lawsofux.com).

### Developer tools and CLIs
- **Command Line Interface Guidelines (clig.dev)**, **Heroku CLI style guide**.
- Docs of exemplary dev tools: Vite, Storybook, Playwright, Stripe CLI, GitHub
  CLI, Vercel, Cargo, Deno. Read their error messages, `--help` layout,
  defaults and first-run output.
- GitHub issues and discussions of comparable tools: the best map of dev pain.

### Research and studies
- **Google Scholar**, **ACM Digital Library** (CHI, CSCW, UIST), **arXiv
  cs.HC**, **Semantic Scholar**.
- NN/g and Baymard studies (large samples, method stated).

### Galleries (craft and form)
- **Dribbble**, **Behance**, **Awwwards**, **Are.na**, **Godly**, **Siteinspire**,
  **Land-book**, **Lapa Ninja**, **Minimal Gallery**, **ui.live**.
- Remember that gallery work is often concept work that never shipped, so judge
  it on form, not on whether it works.

### Open-source products to read the code of
Search GitHub (and grep.app or Sourcegraph for exact code) for an open-source
product in the same or an analogous domain. Examples: Mastodon, Discourse,
Element, Signal (social and messaging); Excalidraw, tldraw, Penpot (canvas
tools); Medito, Loop Habit Tracker, AntennaPod (mobile apps); Storybook,
Ghost, Strapi, Payload (preview and CMS); Plausible, PostHog (dashboards).

## 4. Picking sources by domain

Start from the **analogous domains** in `00-problem.md`, not only from the
product's own category. Analogue solutions are often the most valuable finds,
because nobody in the category has thought of them yet.

| If the abstract problem is… | Also look at… |
| --- | --- |
| seeing work in a context you can't deploy to yet | CMS preview modes (Ghost, Sanity, WordPress), Storybook, email previewers (Litmus), Figma device frames, responsive testers (Polypane, Responsively), print proofs |
| habit or practice over time | Loop Habit Tracker, Apple Fitness rings, Duolingo, Strava, Headspace, Calm, Insight Timer, Plum Village |
| finding one thing among many | search UX (Algolia docs), file pickers, command palettes (Linear, Raycast), library apps |
| configuring something complex | GOV.UK question pages, TurboTax-style interviews, VS Code settings, Stripe dashboard |
| trust and reassurance under risk | banking apps (Monzo, N26), checkout (Baymard), medical portals |
| collaboration and handoff | Figma comments, Google Docs suggestions, GitHub PR review, Linear |
| empty, first-run and returning states | onboarding teardowns (UserOnboard, Page Flows), Notion and Linear templates |

## 5. Briefing researcher subagents

Each researcher has only its brief, so make it complete and **unanchored**:

- **Give:** the problem statement, the job, the abstract problem class, the
  analogous domains to search, the hard constraints, the problems in its theme
  (wording from 01), the evidence order and honesty rules (point to this file),
  the output path and the appendix template from `templates.md`.
- **Don't give:** a description of the current implementation or your favourite
  solution. A researcher who knows what's built tends to come back confirming
  it. The comparison with what's built happens in the synthesis.
- Ask for **at least three different solution directions** per problem, exact
  values from code where possible, and a **Limits** section.
- **Give persistent paths only.** Point to `docs/ux/evidence/` and the repo,
  never to a scratch directory that may vanish while the researcher runs.
- Make one theme the analogous domains on purpose.
- Launch the researchers in one message so they run in parallel.

## 6. Search recipes

- Open-source code: `site:github.com <product> <component>`, or grep.app for an
  exact string (`"resizeIframe"`, `"aria-live"`, a copy string).
- Why a product changed: `<product> changelog <feature>`, `<product> "we
  changed" <feature>`, `<product> blog redesign <feature>`.
- Real pain: `site:reddit.com <product> <feature> annoying`, GitHub issues with
  `is:issue <feature> label:ux`, app-store reviews filtered to 1–3 stars.
- Studies: `"<pattern>" usability study n=`, Google Scholar with venue (CHI).
- Patterns: `<pattern> site:ui-patterns.com`, NN/g `<pattern>`, `<pattern>
  design system guideline` (Carbon, Polaris, GOV.UK).
