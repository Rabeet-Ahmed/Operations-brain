---
name: propose-update
description: Use whenever someone wants to add, change or remove anything in the brain — a rule, policy, number, term, tool, role, workflow, department or reference file — or when an answer found something missing, wrong, outdated or conflicting. Creates a proposal in system-updates/pending/; never edits brain files.
---

# Propose a brain update

Rules of the brain: [CLAUDE.md](../../../CLAUDE.md). This skill only writes to `system-updates/pending/`. Brain status `setup` → skip this skill and edit directly ([rule 7](../../../CLAUDE.md)).

## Steps
1. **Understand the change.** What, why, and who is asking. Ask one short question if unclear.
2. **Check existing proposals.** Already in `pending/` → add to that one. Already in `rejected/` → tell the person why it was rejected; continue only if they still want to.
3. **Find the single home.** Search the brain for where this already lives.
   - Already written somewhere → change it there; other files keep linking.
   - New → pick the lowest layer it applies to (company → department → workflow). Rarely needed detail → that area's `references/`.
   - New department or workflow → see **New department / workflow** below.
4. **Check impact.**
   - Conflicts with a higher layer → flag it in the proposal; don't work around it.
   - List every file touched: the home file, files that should link to it, References tables, the Departments table in the overview, the department's Workflows table.
   - Any copied text found elsewhere → propose replacing it with a link.
5. **Write the proposal.** Copy [_template-proposal.md](../../../system-updates/_template-proposal.md) to `system-updates/pending/YYYY-MM-DD-short-slug.md`. Fill it in, `Status: pending`. List Files affected as paths from the brain root (e.g. `departments/sales/department-profile.md`); the [guard](../../hooks/brain-guard.sh) uses them.
6. **Report back.** One line: what's proposed, the proposal link, and who should approve (the affected file's `Owner`).

## New department / workflow
1. **Check it's new.** No existing department or workflow already covers it. Overlap → propose changing that one instead.
2. **Collect the content.** Go section by section through the matching template; ask the person for each, a few at a time:
   - Department → [department template](../../../departments/_template/department-profile.md)
   - Workflow → [workflow template](../../../departments/_template/workflows/_template/workflow.md)
3. **Link, don't restate.** Tools, roles and rules already defined in the company or department file → link to them.
4. **Proposal entries.**
   - New file: path, `Current: none`, `New:` the full file content.
   - Department → also its row in the overview's Departments table.
   - Workflow → also its row in the department's Workflows table.

## Rules
- Never edit brain files or implement the change, even if asked. Approval comes first.
- Never set a proposal's status to approved; only apply-proposal does that, after the person decides.
- Proposed text is final wording, short, in the file's existing format. No essays.
- One topic per proposal. Split unrelated changes.
- Don't invent facts. Missing info → leave `<placeholder>` and note it under Why.
