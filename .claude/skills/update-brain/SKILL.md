---
name: update-brain
description: Use whenever someone wants to add, change or remove anything in the brain — a rule, policy, number, term, tool, role, workflow, department or reference file — or answers an open question. Makes the change directly, then records it in system-updates/changes/.
---

# Update the brain

Rules of the brain: [CLAUDE.md](../../../CLAUDE.md). Brain status `setup` → use the setup-brain skill instead.

## Steps
1. **Understand the change.** What, and why. Ask one short question if unclear.
2. **Find the single home.** Search the brain for where this already lives.
   - Already written → change it there; other files keep linking.
   - New → narrowest layer that covers everywhere it applies (company → department → workflow). Rarely needed detail → that area's `references/`.
   - New department or workflow → copy its `_template`, fill it section by section with the person, add its row to the overview's Departments table or the department's Workflows table.
3. **Check conflicts.** Contradicts a higher layer → stop and tell the person; don't work around it.
4. **Make the change.** Keep the file's format. Set `Last reviewed` to today in each changed main file.
5. **Check.** Links resolve; every `references/` file is listed in its References table; no fact written in two places.
6. **Record it.** Copy [_template-change.md](../../../system-updates/changes/_template-change.md) to `system-updates/changes/YYYY-MM-DD-short-slug.md`. Fill date, what changed, why. Short.
7. **Open question answered?** Remove its row from [open questions](../../../system-updates/open-questions.md).

## Rules
- Write only what the person says or confirms. Missing info → ask, or leave `<placeholder>`.
- Never edit past change files.
- Never fill in files starting with `_`.
