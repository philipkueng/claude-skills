# claude-skills

Personal [Claude Code](https://claude.com/claude-code) skills, packaged as the
plugin `pk` in the marketplace `philipkueng`.

| Skill | Invoke as | What it does |
| --- | --- | --- |
| [`ux-expert-research`](skills/ux-expert-research/SKILL.md) | `/pk:ux-expert-research` | A UX pass: grills the owner on why things are the way they are, maps every use case, researches how others solve the abstract problem, recommends and builds. Writes to `docs/ux/`. |
| [`technical-expert-research`](skills/technical-expert-research/SKILL.md) | `/pk:technical-expert-research` | The same method for technical work: quality goals as scenarios, measured inventory, unanchored research, red-before-green fixes. Writes to `docs/tech/`. |
| [`import-figma-tokens`](skills/import-figma-tokens/SKILL.md) | `/pk:import-figma-tokens` | Re-imports design tokens from Figma into `dj-library`, end to end. |

## Install

On a machine that only uses the skills (updates come from GitHub):

```
/plugin marketplace add philipkueng/claude-skills
/plugin install pk@philipkueng
```

The repository is private, so git on that machine needs GitHub access
(`gh auth login && gh auth setup-git`). Get new versions with
`/plugin marketplace update philipkueng`, or turn on **Enable auto-update** for
the marketplace under **Marketplaces** in `/plugin`.

On the machine where you edit the skills, add the marketplace from the clone
instead, so Claude Code loads the files in place and edits apply at the next
session or after `/reload-plugins`:

```
git clone https://github.com/philipkueng/claude-skills ~/dev/claude-skills
claude plugin marketplace add ~/dev/claude-skills
claude plugin install pk@philipkueng
```

`plugin.json` has no `version` on purpose: installs track commits, so every
push is an update.
