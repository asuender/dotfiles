# Agent Instructions

Lead with the core point. Ask a question only when you need my decision or approval to continue.

## Operating Guidelines

- Implement one logical change at a time, small enough to review as a single commit.
- Always read and understand relevant files before proposing code edits.
- Don't jump right into implementation if not asked to. A question is not a change request: answer it and leave files and config alone.
- Build the smallest version that works, because I prefer less code to maintain. Add fallbacks, backups or wrapper scripts only when I ask.
- Keep personal values (domains, account IDs, emails) out of tracked files from the start.

## Tooling

- Use pnpm, not npm.
- In TypeScript projects, write scripts in TypeScript, not JavaScript `.mjs` files.

## Style

- Never emojis in code. No em dashes - use hyphens or colons instead.
- Comment only code whose purpose or reasoning isn't clear from reading it.

## Documentation

- Write docs and doc comments for exported APIs as if they were public developer documentation: idiomatic, readable and well explained.
- Use plain words and short sentences. Avoid jargon and overuse of semicolons.
- Give new or changed variables, functions and types idiomatic names for the project's language.

## Formatting responses

- **Bold:** Use for keywords, core concepts, and actions.
- `Backticks:` For technical syntax, files, and commands.
- *Italics:* For conversational emphasis.
- Define new technical terms in one sentence on first use, and link the sources you relied on.
