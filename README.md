# Operations Brain

One place for how your company runs: its rules, roles, tools and workflows. Open the folder in Claude Code and ask it anything about your operations.

Answers come only from what your company has written down, and each one names its source. If something isn't documented, the brain says so instead of guessing.

## What you can do

| You want to | Say something like |
|---|---|
| Set up the brain | "Set up the brain" |
| Get an answer | "Who approves refunds?" |
| Change something | "Add a new rule for the sales department" |
| Finish setup | "Setup is done" |

## Getting started

**You need:** [Claude Code](https://claude.com/claude-code) and someone who knows how the company works.

1. Download or clone this folder.
2. Open it in Claude Code.
3. Say **"set up the brain"**.

Claude interviews you a few questions at a time and fills in the files:

1. **Company:** what you do, who you serve, company-wide rules and tools
2. **Departments:** roles, responsibilities, tools and rules
3. **Workflows:** triggers, steps, exceptions and escalation

You can paste in existing SOPs and handbooks, and stop or continue at any time. When you're finished, say **"setup is done"**. The brain goes live, and every change is recorded from then on.

## How it's organized

```text
Operations-brain/
├── CLAUDE.md                 The rules the brain follows
├── company/
│   └── overview.md           Company-wide rules, tools and departments
├── departments/
│   ├── _template/            Copied for each new department
│   └── <department>/
│       ├── department-profile.md
│       └── workflows/
│           └── <workflow>/workflow.md
├── system-updates/
│   ├── changes/              One file per change
│   └── open-questions.md     Questions the brain couldn't answer
└── .claude/skills/           How Claude sets up, answers and updates
```

Rules work in layers: **company → department → workflow**. A lower layer can add detail, but if two layers conflict, the higher one wins.

Supporting material, such as checklists and guides, goes in a `references/` folder beside the file it supports.

## Keeping it up to date

- **Make a change:** tell Claude what changed and why. It updates the right file and, once the brain is live, adds a record to [system-updates/changes/](system-updates/changes/).
- **Close the gaps:** check [open questions](system-updates/open-questions.md) regularly and give Claude the answers.

## Before you share it

- **Keep sensitive data out.** Don't store passwords, access keys, or private employee, client or financial data. Write down where it's kept instead.
- **Check who has access.** Anyone with the folder can read and edit everything in it.

The full rules are in [CLAUDE.md](CLAUDE.md).
