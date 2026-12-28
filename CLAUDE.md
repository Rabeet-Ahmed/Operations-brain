# Operations Brain

The company's central knowledge base and single source of truth. Answer from these files; don't guess.

**Brain status: setup**

## Map
| Path | Holds |
|---|---|
| [company/overview.md](company/overview.md) | Company-wide rules, tools, departments |
| `departments/<name>/department-profile.md` | Department rules, team & roles, tools, workflows |
| `departments/<name>/workflows/<workflow>/workflow.md` | One workflow |
| [system-updates/](system-updates/) | [Changes](system-updates/changes/) (one file per change) and [open questions](system-updates/open-questions.md) |

## Rules
1. **Link, don't copy.** Each rule, policy, number or definition is written in one file only. Everywhere else, link to it.
2. **Rule layers.** Company → department → workflow. A lower layer may add detail, never contradict a higher one. On conflict, the higher layer wins; flag the conflict.
3. **Main file + optional `references/`.** Detail needed only sometimes goes in `references/` next to the main file. Every reference file is listed in the main file's References table.
4. **Templates start with `_`.** Copy them; never fill them in. A copied department keeps no `workflows/_template/`; workflow templates live only in `departments/_template/`.
5. **Change directly, log every change.** Anyone can edit the brain. Once status is `live`, every change gets its own file in [system-updates/changes/](system-updates/changes/): copy [_template-change.md](system-updates/changes/_template-change.md), name it `YYYY-MM-DD-short-slug.md`, write what changed and why. Short and simple. Never edit past change files.
6. **Ownership header.** Every main file starts with `Owner:` and `Last reviewed:`.
7. **Setup mode.** While status is `setup`, no change files. When the person says setup is done: set status to `live` and add a "Setup complete" change file.
8. **No sensitive data.** Never store passwords, access keys, or private employee, client or financial data, even when it is in pasted material. Leave it out, tell the person, and write only where it is kept.
