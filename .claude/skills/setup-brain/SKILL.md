---
name: setup-brain
description: Use when someone wants to set up, fill in, start or continue setting up the brain, or says setup is done / go live. Interviews the person and fills the company, department and workflow files directly while the brain is in setup mode, then switches it to live.
---

# Set up the brain

Rules of the brain: [CLAUDE.md](../../../CLAUDE.md). Runs only while `Brain status: setup`. Status `live` → stop; use the update-brain skill.

## Steps
1. **Check progress.** Scan brain files for `<placeholder>` text. Show what's done and what's left, then resume from the first unfinished step. Nothing filled → start at step 2.
2. **Company.** Fill [company/overview.md](../../../company/overview.md) section by section.
3. **Departments.** Ask what departments the company has. For each:
   - Copy [departments/_template/](../../../departments/_template/) to `departments/<name>/` (lowercase, hyphens).
   - Add its row to the overview's Departments table, replacing the placeholder row.
   - Fill its `department-profile.md` section by section.
4. **Workflows.** Per department: list its main workflows (name + trigger) first, then fill each one from the [workflow template](../../../departments/_template/workflows/_template/workflow.md) and add it to the department's Workflows table.
5. **Review.**
   - Every link resolves; every `references/` file is listed in its References table.
   - Every escalation role exists in a Team & roles table.
   - No fact written in two places.
   - List files still holding `<placeholder>` text.
6. **Go live**, only when the person says setup is done:
   - Show the remaining placeholders and what going live means: every change gets recorded as a file in system-updates/changes/. Ask to confirm.
   - Then follow [rule 7](../../../CLAUDE.md): set `Brain status: live`, add a "Setup complete" change file in [system-updates/changes/](../../../system-updates/changes/) from [_template-change.md](../../../system-updates/changes/_template-change.md).

## How to interview
- Start from zero. Never suggest or assume company facts (departments, roles, tools, workflows); ask. Example answers only if the person asks for them.
- Ask a few questions at a time, one section at a time. Write each section as soon as it's answered.
- Answer vague, incomplete or conflicting with something already written → ask a short follow-up before writing it. Don't fill the gap yourself.
- Accept pasted material (SOPs, handbooks, docs): extract what fits, show where it goes, write after a yes.
- After filling each company, department or workflow file, ask if there's a checklist, template, SOP or guide for it. Yes → save it in that area's `references/` and list it in the References table. No → move on.
- Use roles, not people's names, for Owner and escalation.
- Set `Owner` and `Last reviewed` (today) on every file you fill.

## Rules
- Write only what the person says or confirms. Don't know → leave the `<placeholder>`; move on.
- Put each fact in one file, at the narrowest layer that covers everywhere it applies (company → department → workflow). Everywhere else, link to it.
- Detail needed only sometimes → that area's `references/`, listed in its References table.
- Keep the files' format: short lines, tables, no essays.
- Never fill in files starting with `_`.
