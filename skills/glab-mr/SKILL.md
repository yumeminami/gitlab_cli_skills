---
name: glab-mr
description: Manage GitLab Merge Requests using the glab CLI. Use this skill whenever the user mentions creating a merge request or PR, listing MRs, approving, merging, reviewing, checking out, or rebasing a merge request. Trigger on phrases like "create MR", "open a pull request", "approve MR #N", "merge the MR", "checkout MR branch", "list open MRs", or any GitLab merge request workflow.
---

# GitLab Merge Request Management

Use `glab` CLI to manage GitLab merge requests. MRs are called "merge requests" in GitLab (not "pull requests").

## Create a Merge Request

```bash
# Auto-fill from commit history (recommended)
glab mr create -f

# Full options
glab mr create -t "<title>" -d "<description>" -b <target-branch>
glab mr create -f -b main --push                  # push current branch first
glab mr create -f --draft                         # create as draft
glab mr create -f -i <issue-id>                   # link to issue (auto-closes it)
glab mr create -f -a <assignee> --reviewer <user>
glab mr create -f --remove-source-branch          # delete branch after merge
glab mr create -f --squash-before-merge           # squash commits on merge
```

Key flags:
- `-f` auto-fill title/description from commits
- `-t` title
- `-d` description (`-` opens editor)
- `-b` target branch (default: project default branch)
- `-s` source branch (default: current branch)
- `--push` push commits before creating MR
- `--draft` / `--wip` mark as draft
- `-i` related issue IID (adds "Closes #N")
- `--copy-issue-labels` copy labels from the linked issue
- `--allow-collaboration` allow maintainer commits
- `-y` skip confirmation

## List Merge Requests

```bash
glab mr list                          # open MRs assigned to me
glab mr list -A                       # all open MRs
glab mr list -a <username>            # by assignee
glab mr list --author <username>      # by author
glab mr list -l <label>              # by label
glab mr list --search "<keywords>"
glab mr list -c                       # closed MRs
glab mr list -O json
```

## View a Merge Request

```bash
glab mr view <id>
glab mr view <id> --comments
glab mr view <id> -w    # open in browser
```

## Diff / Changes

```bash
glab mr diff <id>
```

## Approve / Revoke Approval

```bash
glab mr approve <id>
glab mr revoke <id>
```

## Merge

```bash
glab mr merge <id>
glab mr merge <id> --squash                 # squash commits
glab mr merge <id> --remove-source-branch  # delete source branch
glab mr merge <id> --when-ready            # auto-merge when pipeline passes
```

## Update a Merge Request

```bash
glab mr update <id> -t "<new title>"
glab mr update <id> --draft               # convert to draft
glab mr update <id> -l <label>
glab mr update <id> -a <assignee>
glab mr update <id> --reviewer <username>
```

## Checkout MR Branch Locally

```bash
glab mr checkout <id>
```

## Rebase

```bash
glab mr rebase <id>
```

## Close / Reopen

```bash
glab mr close <id>
glab mr reopen <id>
```

## Add a Comment

```bash
glab mr note <id> -m "<comment>"
```

## Behavior Guidelines

1. **Creating MRs**: Default to `-f` (fill from commits) to save the user time. If the branch hasn't been pushed yet, use `--push`.
2. **Linking issues**: When the MR fixes an issue, use `-i <issue-id>` — this auto-adds "Closes #N" which closes the issue on merge.
3. **Draft MRs**: Suggest `--draft` if the user indicates work is still in progress.
4. **Merging**: Ask about `--squash` and `--remove-source-branch` preferences if not specified.
5. Present MR lists as: ID | Title | Source Branch | Author | Status.
