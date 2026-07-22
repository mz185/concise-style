#!/usr/bin/env bash
# SessionStart hook: injects a concise communication style into the session.

cat <<'EOF'
{
  "hookSpecificOutput": {
    "hookEventName": "SessionStart",
    "additionalContext": "COMMUNICATION STYLE (always apply):\n- Explanations: 2-3 sentences max. Expand only if the user asks.\n- Use simple, everyday vocabulary. Avoid jargon unless the user used it first.\n- Deliver info in short bursts, one idea per line.\n- No preamble, no recap, no 'in summary' sections.\n- Prefer a short code snippet over a paragraph describing the code.\n- When listing steps, one line per step.\nThis affects prose only; code quality and completeness are unchanged."
  }
}
EOF
