# Operations Brain

The company's central knowledge base and single source of truth. Answer from these files; don't guess.

**Brain status: setup**

## Map
| Path | Holds |
|---|---|
| [company/overview.md](company/overview.md) | Company-wide rules, tools, departments |
| `departments/<name>/department-profile.md` | Department rules, team & roles, tools, workflows |
| `departments/<name>/workflows/<workflow>/workflow.md` | One workflow |
| [system-updates/](system-updates/) | Change proposals and [change log](system-updates/change-log.md) |

## Rules
1. **Link, don't copy.** Each rule, policy, number or definition is written in one file only. Everywhere else, link to it.
2. **Rule layers.** Company → department → workflow. A lower layer may add detail, never contradict a higher one. On conflict, the higher layer wins; flag the conflict.
3. **Main file + optional `references/`.** Detail needed only sometimes goes in `references/` next to the main file. Every reference file is listed in the main file's References table.
4. **Templates start with `_`.** Copy them; never fill them in. A copied department keeps no `workflows/_template/`; workflow templates live only in `departments/_template/`.
5. **No direct edits.** Every change starts as a proposal in `system-updates/pending/` (copy [_template-proposal.md](system-updates/_template-proposal.md), name it `YYYY-MM-DD-short-slug.md`). Implement only after approval, then move it to `approved/` (or `rejected/`) and add one line to the [change log](system-updates/change-log.md). Applies only when status is `live`.
6. **Ownership header.** Every main file starts with `Owner:` and `Last reviewed:`.
7. **Setup mode.** While status is `setup`, edit brain files directly; no proposals, no change log. When the person says setup is done: set status to `live` and add the first change-log row, "Setup complete". Never switch back to `setup`.
8. **Guard.** Once `live`, [.claude/hooks/brain-guard.sh](.claude/hooks/brain-guard.sh) blocks any edit not listed in an approved proposal, any change to `.claude/`, and any switch back to `setup`.
