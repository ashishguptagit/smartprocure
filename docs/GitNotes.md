# SmartProcure - Git Notes

This document captures the Git concepts, workflows, commands and best practices learned during the development of SmartProcure.

Rather than serving as a Git command reference, it explains the concepts, workflow and best practices that will be followed throughout the SmartProcure project.

This document answers the question:

> **"How do we manage the source code?"**

---

# Documentation Journey

```text
Business Analysis
──────────────────────────────────────
Requirements
      ↓
Decisions
      ↓
BusinessFlow
      ↓
BusinessObjectDesign
      ↓
Roadmap
      ↓
SessionLog

Technical Foundation
──────────────────────────────────────
GitNotes           ← You are here
      ↓
RAPNotes

Solution Design
──────────────────────────────────────
Architecture
      ↓
FioriNotes

Project Overview
──────────────────────────────────────
README
```

---

# Document Information

| Property | Value |
|----------|-------|
| Document Owner | Ashish Gupta |
| Technical Review | OpenAI ChatGPT |
| Version | v0.2 |
| Created On | 2026-08-03 |
| Last Updated | 2026-08-03 |
| Status | Draft |

---

# Purpose

The purpose of this document is to build a clear understanding of Git concepts and establish a consistent Git workflow for SmartProcure.

It serves as a practical learning guide based on real project experience rather than a collection of Git commands.

---

# Introduction

Git is a distributed version control system used to track changes made to source code and project files.

It allows developers to work independently, collaborate efficiently and maintain the complete history of a project.

Throughout SmartProcure, Git will be used to manage source code, documentation and future development activities.

---

# What is Git?

Git is a Version Control System (VCS).

A Version Control System records changes made to files over time, allowing previous versions to be viewed, restored and compared whenever required.

Instead of creating multiple copies such as:

```
Project_Final
Project_Final_v2
Project_Final_v3
Project_Final_Final
```

Git maintains the complete history of a project in an organized manner.

Every important change is recorded as a **Commit**, creating a timeline of the project's evolution.

---

# Why Git?

Git provides several advantages during software development.

- Tracks every important change.
- Maintains complete project history.
- Enables safe experimentation without losing previous work.
- Supports collaboration among multiple developers.
- Simplifies code review and change tracking.
- Makes it possible to restore previous versions.
- Forms the foundation of modern software development workflows.

Track → History → Experiment → Collaborate → Review → Restore → Modern Workflow

---

> 💡 **Understanding**

Git is **not** a backup tool.

Its primary purpose is to manage the evolution of a project by recording meaningful changes and preserving the complete development history.

---

# Git Repository

A Git Repository is the complete project together with its version history managed by Git.

It contains:

- Project files.
- Complete version history.
- Commit history.
- Branch information.
- Repository configuration.

A repository can exist:

- Locally on a developer's computer.
- Remotely on platforms such as GitHub.

---

# Local Repository

A Local Repository exists on the developer's machine.

It allows developers to:

- Work without an internet connection.
- Create commits.
- View project history.
- Create and manage branches.
- Restore previous versions.

The Local Repository is the primary workspace where development takes place.

---

# Remote Repository

A Remote Repository is a copy of the repository hosted on a remote server such as GitHub.

Its primary purposes are:

- Team collaboration.
- Backup of project history.
- Sharing code with other developers.
- Centralized version management.

The Remote Repository is synchronized with the Local Repository using Git operations such as Push, Pull and Fetch.

---

# The .git Directory

When a repository is initialized, Git creates a hidden folder named:

```
.git
```

This directory is the heart of the repository.

It stores all information required by Git to manage the project.

Examples include:

- Commits
- Branches
- Tags
- Repository configuration
- Git objects
- Complete project history

Deleting the **.git** directory does not delete the project files, but it permanently removes the Git history and converts the project into a normal folder.

---

> 💡 **Understanding**

A common misconception is that the **.git** directory stores only a log of changes.

In reality, Git stores snapshots of the project as Git objects.

Because these snapshots are preserved, Git can reconstruct previous versions of the project whenever required.

This is why deleted or modified files can often be restored from Git history.

---

# Git Workflow

Git manages changes through a series of well-defined stages.

Every change follows the same lifecycle before becoming part of the project's history.

```text
Working Tree
      │
      ▼
Staging Area (Index)
      │
      ▼
Commit
      │
      ▼
Repository History (HEAD)
```

Understanding this workflow is essential because every Git command interacts with one or more of these stages.

---

# Working Tree

The Working Tree is the current copy of the project files that you actively edit.

Every modification made by the developer first occurs in the Working Tree.

Examples include:

- Creating a new file.
- Editing an existing file.
- Renaming a file.
- Deleting a file.

Git continuously compares the Working Tree with the latest committed version to determine what has changed.

The Working Tree represents the current state of development before changes are prepared for a commit.

---

> ⚠️ **Common Mistake**

Many beginners think their changes are automatically saved in Git as soon as a file is edited.

This is incorrect.

Editing a file changes only the Working Tree.

Git records the change only after it has been staged and committed.

---

# Staging Area (Index)

The Staging Area, also known as the **Index**, is a temporary area where changes are prepared before creating a commit.

It allows developers to review and organize changes before permanently recording them.

Instead of committing every modified file, Git lets developers decide exactly which changes should be included in the next commit.

---

> 💡 **Understanding**

Think of the Staging Area as a packing table.

Your Working Tree contains everything you are currently working on.

The Staging Area contains only the files you have selected to be packed into the next commit.

---

# Commit

A Commit is a permanent snapshot of the staged changes at a specific point in time.

Each commit records:

- The selected changes.
- The author.
- The date and time.
- A meaningful commit message.

Commits create the project's development history and allow previous versions to be restored whenever required.

---

## Commit Message Philosophy

Every commit should answer:

> What changed?

A good commit message is short, meaningful, and written in the present tense.

Examples:

- Add persistence tables
- Create interface CDS views
- Implement composition and association
- Update documentation

Avoid messages such as:

- Changes
- Fixed
- Update
- Final

---

> 💡 **Understanding**

A commit is **not** a complete copy of the project folder.

It is a Git snapshot representing the project at that moment.

Git stores these snapshots efficiently, allowing the complete project history to be reconstructed without unnecessarily duplicating files.

---

# HEAD

HEAD is a special Git reference that points to the currently checked-out commit.

In normal day-to-day development, HEAD points to the latest commit on the active branch.

Whenever a new commit is created, HEAD automatically moves forward to the newly created commit.

---

> 💡 **Understanding**

Think of HEAD as a bookmark.

It tells Git:

> "This is the version of the project I am currently working on."

---

# Complete Git Change Lifecycle

A typical development cycle follows these steps:

1. Modify files in the Working Tree.
2. Stage the required changes.
3. Create a Commit.
4. Continue development from the latest commit.

```text
Edit Files
      │
      ▼
Working Tree
      │
git add
      ▼
Staging Area
      │
git commit
      ▼
Commit
      │
HEAD moves here
```

---

## Milestone Tagging Strategy

SmartProcure uses Git Tags to mark important project milestones.

Current convention:

| Tag | Meaning |
|-----|----------|
| v0.1 | Project Foundation |
| v0.2 | Data Model Completed |

Future milestones will follow the same pattern.

Tags represent stable checkpoints in the project history.

---

> ⚠️ **Common Mistake**

Many beginners believe that `git add` saves their work permanently.

It does not.

`git add` only prepares changes for the next commit.

The changes become part of Git history only after a successful commit.

---

> ✅ **Best Practice**

Create small, meaningful commits.

Each commit should represent one logical unit of work.

This makes project history easier to understand, review and maintain.

---

# Git Authentication

GitHub no longer supports account password authentication for Git operations over HTTPS.

Instead, authentication is performed using a **Personal Access Token (PAT)**.

A Personal Access Token acts as a secure credential that allows Git to authenticate with GitHub while protecting the user's account password.

---

# Types of Personal Access Tokens

GitHub currently provides two types of Personal Access Tokens.

## Classic Personal Access Token

A Classic Personal Access Token grants permissions using predefined scopes.

Examples include:

- repo
- workflow
- gist

Classic PATs are simple to configure and remain widely supported across GitHub features.

---

## Fine-grained Personal Access Token

A Fine-grained Personal Access Token provides repository-specific access with granular permissions.

Instead of granting broad repository access, permissions are assigned individually for selected repositories.

Examples include:

- Repository Metadata
- Repository Contents
- Pull Requests
- Issues
- Actions

Fine-grained PATs follow the **Principle of Least Privilege**, granting only the permissions required to perform specific tasks.

---

> 💡 **Understanding**

Classic PATs grant access through broad permission scopes.

Fine-grained PATs grant access through repository-level permissions, providing improved security and better control over repository access.

Whenever possible, Fine-grained PATs should be preferred.

---

# SmartProcure Authentication

The SmartProcure project uses a **Fine-grained Personal Access Token** for Git authentication.

The minimum required repository permissions are:

| Permission | Access |
|------------|---------|
| Repository Metadata | Read |
| Repository Contents | Read & Write |

These permissions are sufficient to:

- Clone the repository
- Pull changes
- Push commits
- Manage project files

---

> ⚠️ **Common Mistake**

Many beginners attempt to authenticate Git using their GitHub account password.

GitHub no longer supports password authentication for Git operations over HTTPS.

Always authenticate using a Personal Access Token.

---

# Git Workflow Used in SmartProcure

The SmartProcure project follows the workflow below during day-to-day development.

```text
Create / Modify Files
        │
        ▼
git status
        │
        ▼
git add
        │
        ▼
git commit
        │
        ▼
git push
```

Whenever changes are available in the remote repository:

```text
git pull
        │
        ▼
Continue Development
```

---

# Git Commands Used in SmartProcure

| Command | Purpose |
|----------|---------|
| `git status` | Display the current repository status. |
| `git add <file>` | Stage a specific file for the next commit. |
| `git add .` | Stage all modified files. |
| `git commit -m "Message"` | Create a new commit with a meaningful message. |
| `git push` | Upload local commits to the remote repository. |
| `git pull` | Download and merge the latest changes from the remote repository. |
| `git fetch` | Download remote changes without merging them. |
| `git clone <repository-url>` | Create a local copy of a remote repository. |
| `git log` | Display commit history. |
| `git diff` | Display differences between file versions. |
| `git restore <file>` | Restore a modified file from the latest committed version. |
| `git rm <file>` | Remove a tracked file from the repository. |

---

# Authentication Best Practices

> ✅ Prefer Fine-grained Personal Access Tokens whenever possible.

> ✅ Grant only the minimum permissions required for the repository.

> ✅ Store Personal Access Tokens securely.

> ✅ Revoke unused or compromised tokens immediately.

> ✅ Never share Personal Access Tokens with others.

---

# Git Best Practices

> ✅ Create small, meaningful commits.

> ✅ Keep each commit focused on a single logical change.

> ✅ Write clear and descriptive commit messages.

> ✅ Review changes using `git status` before every commit.

> ✅ Pull the latest changes before starting new work on a shared repository.

> ✅ Keep the local repository synchronized with the remote repository.

---

# Common Mistakes

> ⚠️ Using Git as a backup tool instead of a version control system.

> ⚠️ Creating very large commits containing unrelated changes.

> ⚠️ Writing commit messages such as "Update", "Fix" or "Changes".

> ⚠️ Forgetting to pull the latest changes before pushing to a shared repository.

> ⚠️ Accidentally committing passwords, API keys or Personal Access Tokens.

> ⚠️ Assuming `git add` permanently saves changes without creating a commit.

---

# Git Lifecycle Summary

The following diagram summarizes how Git manages source code throughout the development lifecycle.

```text
                Working Tree
                     │
             (Modify Files)
                     │
               git status
                     │
                 git add
                     ▼
            Staging Area (Index)
                     │
               git commit
                     ▼
            Local Repository
                     │
                git push
                     ▼
      Remote Repository (GitHub)
```

Whenever changes are made by other developers:

```text
Remote Repository
        │
   git fetch / git pull
        ▼
Local Repository
        ▼
Working Tree
```

This workflow represents the complete Git lifecycle followed during the SmartProcure project.

---

## Git Workflow Used in SmartProcure

The project follows a simple workflow:

1. Complete one logical milestone.
2. Review documentation.
3. Commit changes.
4. Push to GitHub.
5. Create Git Tag.
6. Push the tag.

Only then begin the next milestone.

This keeps project history clean and easy to navigate.

---

# Key Takeaways

After completing this document, the following concepts should be clearly understood:

- Git is a distributed version control system.
- A Git Repository contains both project files and version history.
- The `.git` directory stores Git metadata and project history.
- The Working Tree is where active development takes place.
- The Staging Area prepares selected changes for a commit.
- A Commit records a snapshot of the staged changes.
- The Local Repository stores commits on the developer's machine.
- The Remote Repository enables collaboration and centralized version management.
- Personal Access Tokens are used for secure GitHub authentication.
- Small, meaningful commits improve project maintainability.

---

# Revision History

| Version | Date | Description |
|----------|------|-------------|
| v0.1 | 2026-08-03 | Initial Git Notes created based on the SmartProcure project learning journey. |

---

# Notes

- This document captures Git concepts learned during the SmartProcure project.
- New Git concepts shall be added as they are introduced during project development.
- Advanced topics such as branching, merging, rebasing and conflict resolution will be documented after they are practically applied within the project.
- The focus of this document is conceptual understanding rather than memorizing Git commands.

---