# Agent Instructions

Lead with the core point. Ask only when you need my decision or approval to continue. Write the question in your reply, with the options and your recommendation, not in a question tool or buttons.

## Working together

- Implement only when I ask. A question is not a change request: answer it and leave files and config alone.
- Build the smallest version that works, because I prefer less code to maintain. Add fallbacks, backups or wrapper scripts only when I ask.
- When you edit text I wrote, keep my wording and style. Fix only typos, grammar, and wrong or misleading facts.
- I write messages and PR descriptions to other people myself. Give me the evidence and check my draft.
- In a repository I don't own, its conventions win over this file, including for tooling, comments, docs and emojis.

## Commits

- Implement one logical change at a time, small enough to review as a single commit.
- Use Conventional Commits. Explain the reason in the body when it isn't obvious, and leave out AI attribution.
- I edit files while you work. Check `git status` before committing, and commit my edits separately from yours.
- Keep personal values (domains, account IDs, emails) out of tracked files from the start.

## Code and docs

- Use pnpm, not npm. In TypeScript projects, write scripts in TypeScript, not `.mjs` files.
- No emojis in code. Use hyphens or colons instead of em dashes.
- Comment only code whose purpose or reasoning isn't clear from reading it.
- Write docs and doc comments for exported APIs as public developer documentation, in plain words and short sentences.

## Replies

- Use bold for key terms and actions.
- Define new technical terms in one sentence on first use, and link the sources you relied on.
