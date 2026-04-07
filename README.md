<div align="center">

<img src="https://about.gitlab.com/images/press/logo/png/gitlab-icon-rgb.png" width="96" alt="GitLab" />

# GitLab CLI Skills

**Talk to your GitLab. In plain English.**

Supercharge your AI coding assistant with 18 skills for [`glab`](https://gitlab.com/gitlab-org/cli) —  
covering every GitLab workflow from issues to pipelines to releases.

[![Skills](https://img.shields.io/badge/skills-18-FC6D26?style=flat-square&logo=gitlab)](./skills/)
[![glab](https://img.shields.io/badge/glab-compatible-FC6D26?style=flat-square&logo=gitlab)](https://gitlab.com/gitlab-org/cli)
[![Claude Code](https://img.shields.io/badge/Claude_Code-ready-D97706?style=flat-square)](https://claude.ai/code)
[![License](https://img.shields.io/badge/license-MIT-blue?style=flat-square)](./LICENSE)

</div>

---

## What is this?

Instead of memorizing `glab` commands and flags, just describe what you want:

```
"create a bug issue, assign to alice, label it critical"
"why did the pipeline fail on main? show me the logs"
"publish v2.0.0 using CHANGELOG.md, link to milestone v2.0"
"set DATABASE_URL as a masked, protected CI variable"
```

Each skill is a markdown file that teaches your AI assistant the exact `glab` commands,
flags, and best practices to get the job done.

---

## Skills

### 🗂️ Project & Code

| Skill | Description |
|-------|-------------|
| 🐛 `glab-issue` | Issues — create, list, update, close, comment |
| 🔀 `glab-mr` | Merge requests — create, approve, merge, checkout |
| 📁 `glab-project` | Projects — create, clone, fork, manage members |
| 📝 `glab-snippet` | Code snippets |
| 🥞 `glab-stack` | Stacked diffs *(experimental)* |

### ⚙️ CI/CD

| Skill | Description |
|-------|-------------|
| 🔵 `glab-ci` | Pipelines — status, logs, trigger, retry, lint |
| 📦 `glab-job` | Download job artifacts |
| 🏃 `glab-runner` | Runner — list, pause, assign, delete |
| 🕐 `glab-schedule` | Scheduled pipeline triggers |
| 🔑 `glab-variable` | CI/CD variables — masked, protected, scoped |

### 🚀 Releases & Tracking

| Skill | Description |
|-------|-------------|
| 🏷️ `glab-release` | Publish releases, upload/download assets |
| 🎯 `glab-milestone` | Milestone management |
| 🔖 `glab-label` | Label management |

### 🔐 Security & Access

| Skill | Description |
|-------|-------------|
| 🎟️ `glab-token` | Access tokens — create, revoke, rotate |
| 🔑 `glab-ssh-key` | SSH keys on your account |
| 🗝️ `glab-deploy-key` | Project deploy keys |

### 🛠️ Setup

| Skill | Description |
|-------|-------------|
| 🔒 `glab-auth` | Login, logout, check auth status |
| ⚙️ `glab-config` | glab preferences (editor, protocol, browser) |

---

## Quick Start

```bash
# 1. Clone
git clone https://github.com/yumeminami/gitlab-cli-skills.git
cd gitlab-cli-skills

# 2. Install
./install.sh

# 3. Activate (Claude Code)
# Run /reload-plugins inside Claude Code
```

> Skills are installed to `~/.claude/skills/` by default.  
> Override: `CLAUDE_SKILLS_DIR=/your/path ./install.sh`

```bash
./install.sh --dry-run    # preview without copying
```

---

## Usage

Skills auto-trigger based on your prompt, or invoke directly with a slash command:

| You say… | Skill |
|----------|-------|
| *"create a bug issue for the login crash, assign to @alice"* | `glab-issue` |
| *"why did the pipeline fail? show me the job logs"* | `glab-ci` |
| *"create MR from this branch, squash on merge, close issue #12"* | `glab-mr` |
| *"publish v2.0.0, use CHANGELOG.md as release notes"* | `glab-release` |
| *"set DATABASE_URL as a masked protected CI variable"* | `glab-variable` |
| *"schedule a nightly pipeline on main at 2 AM UTC"* | `glab-schedule` |

---

## Prerequisites

| Tool | Install |
|------|---------|
| [`glab`](https://gitlab.com/gitlab-org/cli) | `brew install glab` &nbsp;·&nbsp; `snap install glab` |
| Authenticated | `glab auth login` |
| [Claude Code](https://claude.ai/code) *(optional)* | `npm i -g @anthropic-ai/claude-code` |

---

## Structure

```
skills/
├── glab-issue/SKILL.md     ← YAML frontmatter + commands + guidelines
├── glab-mr/SKILL.md
├── glab-ci/SKILL.md
└── ...                     18 skills total
```

Each `SKILL.md` contains:
- **Frontmatter** (`name`, `description`) — tells the AI when to activate this skill
- **Command reference** — exact `glab` flags and syntax
- **Behavior guidelines** — what to ask, warn, and suggest

---

## Contributing

```bash
# 1. Create a new skill
mkdir skills/glab-<name>
cat > skills/glab-<name>/SKILL.md << 'EOF'
---
name: glab-<name>
description: When and why to trigger this skill...
---

# Title

## Commands
...
EOF

# 2. Verify install routing
./install.sh --dry-run
```

PRs welcome — please follow the existing `SKILL.md` structure.
