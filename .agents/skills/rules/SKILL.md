---
name: rules
description: List the rules a change must always follow, with a source for each, and ask only about the unclear ones. Use when the user types /rules or asks which rules must always hold before a build.
---

Agree on the rules for a change before building it. Look up facts yourself, in the code, the docs and earlier decisions in this conversation.

1. List the rules that must always hold in a table: number, rule, source, and how it will be checked (test or manual). Link each source. If a rule only follows from your own reasoning, say so.
2. Ask only about rules that the sources leave open or that depend on the user's preference. Number the questions, and give each one a recommended answer and its main downside. Word them so that "yes" accepts the recommendation.
3. If nothing is unclear, say so instead of inventing questions.

Wait for the user's answers before you build. Then cover the rules marked "test" with tests, and list the manual checks for the user.
