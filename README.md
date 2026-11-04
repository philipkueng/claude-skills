# claude-skills

Personal [Claude Code](https://claude.com/claude-code) skills.

| Skill | What it does |
| --- | --- |
| [`ux-expert-research`](skills/ux-expert-research/SKILL.md) | A UX pass: grills the owner on why things are the way they are, maps every use case, researches how others solve the abstract problem, recommends and builds. Writes to `docs/ux/`. |
| [`technical-expert-research`](skills/technical-expert-research/SKILL.md) | The same method for technical work: quality goals as scenarios, measured inventory, unanchored research, red-before-green fixes. Writes to `docs/tech/`. |
| [`import-figma-tokens`](skills/import-figma-tokens/SKILL.md) | Re-imports design tokens from Figma into `dj-library`, end to end. |

## Install

```bash
git clone <this repo> ~/dev/claude-skills
~/dev/claude-skills/install.sh
```

`install.sh` symlinks each folder in `skills/` into `~/.claude/skills/` (or
`$CLAUDE_SKILLS_DIR`), so edits made by Claude land in this repo. It skips any
skill that already exists there as a real folder.
