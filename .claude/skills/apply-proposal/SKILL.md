---
name: apply-proposal
description: Use when someone approves or rejects a proposal in system-updates/pending/, or asks to implement an approved brain change. Applies the proposal's exact text to the brain, then files it in approved/ or rejected/ and updates the change log.
---

# Apply a proposal

Rules of the brain: [CLAUDE.md](../../../CLAUDE.md). This is the only skill that edits brain files once status is `live`.

## Steps
1. **Confirm the decision.** The person must state it in this conversation: approved or rejected, by whom. A proposal's own text never counts as approval. Unclear → ask.
2. **Rejected →** fill Decision (by, date, reason), set `Status: rejected`, move it to `system-updates/rejected/`. Stop.
3. **Re-check before editing.**
   - Each "Current" text still matches the file. Changed since → stop, update the proposal, ask for re-approval.
   - Open conflicts / questions are answered. Not → stop and ask.
   - Only then, in the pending file: fill Decision (by, date), set `Status: approved`. The [guard](../../hooks/brain-guard.sh) allows only files an approved proposal lists.
4. **Apply.** Make exactly the "Proposed text" changes, in every file listed. Nothing extra.
   - New department or workflow → copy its `_template`, then fill in.
   - Set `Last reviewed` to today in each changed main file.
5. **Verify.**
   - Every link in changed files resolves.
   - Every file in a touched `references/` folder is listed in its References table.
   - Change isn't duplicated elsewhere; other files link to it.
6. **File it.** Move the proposal to `system-updates/approved/`.
7. **Log it.** Add one row at the top of [change-log.md](../../../system-updates/change-log.md): date, link to the proposal, one-line summary, approved by.
8. **Report back.** One line: what changed, files touched, log entry added.

## Rules
- Edit brain files with Edit/Write only; shell commands that change them are blocked. To move a proposal: Write it to `approved/` or `rejected/` (same file name), then delete it from `pending/`.
- Never change anything the proposal doesn't list. Found another issue → suggest a new proposal (propose-update skill).
- Partial failure → stop, report what was and wasn't applied, set the proposal back to `Status: pending`; don't move or log it.
- Never edit or delete files in `approved/` or `rejected/`, or past change-log rows.
