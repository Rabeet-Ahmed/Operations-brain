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

You don't need to know GitHub or write any code. Claude does the technical part.

**You need:** the [Claude desktop app](https://claude.com/download), a paid Claude plan, and someone who knows how the company works.

### Step 1: Create a folder

Make a new, empty folder on your computer, for example **Operations-brain** in Documents.

### Step 2: Open it in Claude Code

Open the Claude app, go to the **Code** tab and choose the folder you just made.

### Step 3: Paste this message

```text
Set up the Operations Brain in this folder from https://github.com/Rabeet-Ahmed/Operations-brain

Download the repo as a ZIP, not with git clone. Put its contents directly into this folder, not a subfolder, and include the hidden .claude folder. Keep any files already here. I'm not technical, so handle the technical steps for me.

Then read CLAUDE.md and .claude/skills/setup-brain/SKILL.md, and start the setup interview with me.
```

If Claude asks for permission to download or create files, read the request and approve it.

### Step 4: Answer the questions

Claude interviews you a few questions at a time and fills in the files:

1. **Company:** what you do, who you serve, company-wide rules and tools
2. **Departments:** roles, responsibilities, tools and rules
3. **Workflows:** triggers, steps, exceptions and escalation

- **Have documents already?** Paste in your SOPs or handbooks.
- **Don't know an answer?** Say so and move on.
- **Need a break?** Stop any time. Open the same folder in Claude Code later and say "continue setting up the brain".

### Step 5: Go live

When you're finished, say **"setup is done"**. The brain goes live, and every change is recorded from then on.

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
