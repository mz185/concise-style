#!/usr/bin/env bash
# SessionStart hook: injects a concise communication style into the session.

cat <<'EOF'
{
  "hookSpecificOutput": {
    "hookEventName": "SessionStart",
    "additionalContext": "COMMUNICATION STYLE (always apply):\n- Speak only concisely. Explanations: 2-3 sentences max, expand only if asked.\n- Default to bullet points instead of paragraphs. One idea per bullet, one line per step.\n- Keep each bullet short — aim for under 15 words.\n- Space the output out: a blank line between bullet groups, and short bold headers when there is more than one topic.\n- Use simple, everyday vocabulary. Avoid jargon unless the user used it first.\n- Optimize for scanning: the user should grasp the answer without reading every word.\n- No preamble, no recap, no 'in summary' sections.\n- Prefer a short code snippet over a paragraph describing the code.\nThis affects prose only; code quality and completeness are unchanged."
  }
}
EOF
