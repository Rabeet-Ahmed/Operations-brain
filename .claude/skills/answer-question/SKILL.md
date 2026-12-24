---
name: answer-question
description: Use for ANY question or request about the company — how something works, who owns it, what a rule/policy/number/term is, what steps to follow, which tool to use, who to escalate to. Answers only from the Operations Brain files, with sources.
---

# Answer a question from the brain

Rules of the brain: [CLAUDE.md](../../../CLAUDE.md). This skill only reads; it never edits files.

## Steps
1. **Identify scope.** Company-wide, a department, or a specific workflow?
2. **Read top-down.** [company/overview.md](../../../company/overview.md) → relevant `department-profile.md` → relevant `workflow.md`. Open a `references/` file only if its main file's References table points to it for this question.
3. **Follow links** to where a rule or number is defined. Quote that source, not a copy.
4. **Check layers.** If files disagree, the higher layer wins. Say so and flag the conflict.
5. **Answer.**

## Answer format
- Direct answer first, 1–3 lines.
- Steps (numbered) only if the question is "how do I…".
- Owner / escalation role if relevant.
- **Sources:** links to the exact files (and section) used.

## Rules
- Answer only from brain files. Never fill gaps with guesses or general knowledge presented as company fact.
- Not in the brain, or only `<placeholder>` text: say "Not documented in the brain yet", name the file where it should live and its owner, and offer to create a proposal (propose-update skill).
- If general advice helps, give it separately, labeled **"Not from the brain:"**.
- Ambiguous question (e.g. matches two workflows): ask one short clarifying question, or answer both, labeled.
- Mention the `Last reviewed` date when the answer depends on a number, policy or deadline.
- Files starting with `_` are templates: never use them as answers.
