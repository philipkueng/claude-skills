# claude-skills

Personal [Claude Code](https://claude.com/claude-code) skills, packaged as the
plugin `help`. It loads from the skills directory, with no marketplace.

| Skill | Invoke as | What it does |
| --- | --- | --- |
| [`ux-expert-research`](skills/ux-expert-research/SKILL.md) | `/help:ux-expert-research` | A UX pass: grills the owner on why things are the way they are, maps every use case, researches how others solve the abstract problem, recommends and builds. Writes to `docs/ux/`. |
| [`technical-expert-research`](skills/technical-expert-research/SKILL.md) | `/help:technical-expert-research` | The same method for technical work: quality goals as scenarios, measured inventory, unanchored research, red-before-green fixes. Writes to `docs/tech/`. |
| [`concept-expert-research`](skills/concept-expert-research/SKILL.md) | `/help:concept-expert-research` | The step between problem and build: frames the outcome and appetite, generates genuinely different concepts (the first idea is one candidate), tests the riskiest assumptions cheaply, lets the owner choose, and shapes the chosen concept into a buildable spec. Writes to `docs/concept/`. |
| [`i-have-an-idea-that`](skills/i-have-an-idea-that/SKILL.md) | `/help:i-have-an-idea-that <idea>` | The whole journey from idea to built solution: grill with docs, UX pass to understand the problem, concept pass to choose the solution, technical pass for feasibility, tracer-bullet plan, test-first creation, verification against the agreed signals. Gates with the owner between stages; resumable. Writes to `docs/ideas/<slug>/`. Uses Matt Pocock's skills when installed (`claude plugin install mattpocock-skills@claude-plugins-official`). |
| [`import-figma-tokens`](skills/import-figma-tokens/SKILL.md) | `/help:import-figma-tokens` | Re-imports design tokens from Figma into `dj-library`, end to end. |

## Install

Clone the repo and link it into your skills directory as `help`:

```bash
git clone https://github.com/philipkueng/claude-skills ~/dev/claude-skills
ln -s ~/dev/claude-skills ~/.claude/skills/help
```

Claude Code loads every folder in `~/.claude/skills/` that has a
`.claude-plugin/plugin.json` as a plugin at session start (`help@skills-dir`
in `claude plugin list`). Edits apply at the next session or after
`/reload-plugins`.

## Keeping machines in sync

Commit and push from `~/dev/claude-skills` after an edit, and `git pull` on the
other machine.
