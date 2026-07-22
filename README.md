# concise-style

A Claude Code plugin that makes Claude explain things briefly: short bursts of info, simple vocabulary, no preamble.

It works by injecting a communication-style instruction into every session via a `SessionStart` hook (the current replacement for the deprecated output styles feature). It affects prose only; code quality and completeness are unchanged.

## What it does

- Explanations capped at 2-3 sentences, expanding only when asked
- Simple, everyday vocabulary; no jargon unless you use it first
- One idea per line, one line per step
- No preamble, recaps, or "in summary" sections
- Prefers a short code snippet over a paragraph describing code

## Install

In Claude Code, run:

```
/plugin marketplace add YOUR_GITHUB_USERNAME/concise-style
/plugin install concise-style@marinos-plugins
```

Then start a new session (or run `/reload-plugins`). Ask Claude to explain something — answers should come back short.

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
plugins/concise-style/
  .claude-plugin/plugin.json             Plugin manifest
  hooks/hooks.json                       Registers the SessionStart hook
  hooks/inject-style.sh                  Injects the style instructions
```

## Author

Marinos Zinonos

## License

MIT
