# concise-style

A Claude Code plugin that makes Claude explain things briefly, shaped for an experienced developer reading coding-agent output: precise terms, explanation next to the code it refers to, nothing said twice.

A `SessionStart` hook injects the style instruction into every session. It affects prose only; code quality and completeness are unchanged.

## Install

In a terminal:

```
claude plugin install concise-style --marketplace mz185/concise-style
```

Then start a new Claude Code session. Requires Claude Code 2.1.292 or later, and `bash`.

On an older version, run these inside Claude Code instead:

```
/plugin marketplace add mz185/concise-style
/plugin install concise-style@marinos-plugins
```

## Update

Updates are not automatic. Run both, then start a new session:

```
claude plugin marketplace update marinos-plugins
claude plugin update concise-style@marinos-plugins
```

## Uninstall

```
claude plugin uninstall concise-style
claude plugin marketplace remove marinos-plugins
```

## What it does

- Explanations of 2-3 sentences, expanding only when asked; long detail is offered rather than emitted up front
- Bullets for lists of independent items, prose for reasoning where one step depends on the last; one idea per bullet
- One file or one concern per block, ordered by what you need to decide first
- Explanation sits next to the code it refers to, never collected into a summary at the end
- Shows the code or describes it, never both
- Exact technical terms; only project-specific or obscure terms get an inline definition
- New files, functions and concepts are named before a walkthrough uses them
- Change reports follow a fixed order: what changed, why, what to verify, what is risky
- Diagrams only for structure or data flow across three or more components
- No preamble, analogies, worked examples, lists of what stayed the same, or closing summaries

The reasoning behind each rule is in [docs/RATIONALE.md](docs/RATIONALE.md).

## Customize

Install from a clone instead (uninstall the GitHub copy first, if you have one):

```
git clone https://github.com/mz185/concise-style
claude plugin install concise-style --marketplace ./concise-style
```

Claude Code reads the plugin straight from the clone, so edits to the instruction text in `plugins/concise-style/hooks/inject-style.sh` apply from the next session.

## License

MIT. By Marinos Zinonos.
