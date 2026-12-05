# SpliceOps agent skills

Agent skills published by [SpliceOps](https://www.spliceops.ai). Each one gives an AI agent what it needs to help a person with a SpliceOps question, using only what the SpliceOps site says.

| Skill | What it does |
|---|---|
| [`evaluate-spliceops`](skills/evaluate-spliceops/SKILL.md) | Helps an agent judge whether SpliceOps fits a company: what it offers, which route suits which situation, who it is not for, how an engagement starts and what to ask before booking. |

The skills only read and explain. None of them books a call, submits a form or contacts anyone. The person does that themselves.

## Install

With the [skills CLI](https://github.com/vercel-labs/skills), for Claude Code, Cursor, Codex and other agents:

```bash
npx skills add SpliceLabs/spliceops-skills
```

As a Claude Code plugin:

```bash
claude plugin marketplace add SpliceLabs/spliceops-skills
claude plugin install spliceops-skills@spliceops-skills
```

Or point your agent at the published copy. It doesn't need to install anything:

- Index: https://www.spliceops.ai/.well-known/agent-skills/index.json
- Skill: https://www.spliceops.ai/.well-known/agent-skills/evaluate-spliceops/SKILL.md

## Where the skills come from

The site is the source of truth. A scheduled workflow (`.github/workflows/sync-skills.yml`) copies each skill from `https://www.spliceops.ai/.well-known/agent-skills/` once a day. It checks every file against the sha256 digest in the site's index and stops if any file doesn't match. Pull requests that change a skill here would be overwritten by the next sync, so please open an issue instead.

## Contact

Questions about SpliceOps: https://www.spliceops.ai/contact

## Licence

MIT. See [LICENSE](LICENSE).
