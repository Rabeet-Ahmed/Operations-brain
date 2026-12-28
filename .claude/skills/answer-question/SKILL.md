---
name: answer-question
description: Use for ANY question or request about the company — how something works, who owns it, what a rule/policy/number/term is, what steps to follow, which tool to use, who to escalate to. Answers only from the Operations Brain files, with sources.
---

# Answer a question from the brain

Rules of the brain: [CLAUDE.md](../../../CLAUDE.md). This skill only reads brain files; the one file it may write is open questions.

## Steps

1. **Find the file.** Read [company/overview.md](../../../company/overview.md), then the relevant `department-profile.md` and `workflow.md`. Open a `references/` file only if its References table points to it. Never use files starting with `_`.
2. **Find the lines** that answer the question. Follow links to where a rule is defined. If files disagree, the higher layer wins; flag it.
3. **Answer** from those lines only.

## Answer format

- Be direct, concise, and clear. No fluff.
- **Sources:** file and section.

## Rules

- Answer only the question asked.
- Use only what is written in the brain. Add nothing: no advice, suggestions, examples, general knowledge or assumptions.
- Stay close to the brain's wording.
- Brain answers it, fully or partly → give that answer and stop. Don't mention what's missing; don't offer to log anything.
- Nothing in the brain answers it → say "Not documented in the Company Brain." and offer to log the question in [open questions](../../../system-updates/open-questions.md) for the file's owner. This is the only time to offer.
- Ask a clarifying question only if you can't answer without it.
