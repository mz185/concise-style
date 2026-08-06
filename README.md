# concise-style

A Claude Code plugin that makes Claude explain things briefly, shaped for an experienced developer reading coding-agent output: precise terms, explanation next to the code it refers to, nothing said twice.

It works by injecting a communication-style instruction into every session via a `SessionStart` hook (the current replacement for the deprecated output styles feature). It affects prose only; code quality and completeness are unchanged.

## What it does

- Explanations capped at 2-3 sentences, expanding only when asked
- Bullets for lists of independent items, prose for reasoning where one step depends on the last
- One idea per bullet, with no arbitrary word cap forcing an idea across two lines
- Exact technical terms, not plain-language paraphrases; only project-specific or obscure terms get an inline definition
- Explanation sits next to the code it refers to, never collected into a summary at the end
- Shows the code or describes it, never both
- One file or one concern per block, ordered by what you need to decide first
- Change reports follow a fixed order: what changed, why, what to verify, what is risky
- New files, functions and concepts are named before a walkthrough uses them
- Diagrams only for structure or data flow across three or more components
- No preamble, analogies, worked examples, lists of what stayed the same, or closing summaries
- Long detail is offered on request rather than emitted up front

The reasoning behind each rule, and the cognitive load and multimedia-learning
principle it comes from, is in [docs/RATIONALE.md](docs/RATIONALE.md).

## Install

In Claude Code, run:

```
/plugin marketplace add YOUR_GITHUB_USERNAME/concise-style
/plugin install concise-style@marinos-plugins
```

Then start a new session (or run `/reload-plugins`). Ask Claude to explain something; answers should come back short.

Working from a local clone? Point the first command at the folder instead: `/plugin marketplace add /path/to/concise-style`.

## Customize

Edit the instruction text in `plugins/concise-style/hooks/inject-style.sh`, then restart Claude Code or run `/reload-plugins`.

## Uninstall

```
/plugin uninstall concise-style@marinos-plugins
```

## Structure

```
.claude-plugin/marketplace.json          Marketplace manifest
docs/RATIONALE.md                        Why each rule exists
plugins/concise-style/
  .claude-plugin/plugin.json             Plugin manifest
  hooks/hooks.json                       Registers the SessionStart hook
  hooks/inject-style.sh                  Injects the style instructions
```

## Author

Marinos Zinonos

## License

MIT
