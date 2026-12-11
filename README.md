# Sagi-Asaf-studio/.github

Team-wide settings and templates for every repository in this organization.

| Path | What it does |
|------|--------------|
| `profile/README.md` | The front page of the organization on GitHub. |
| `PULL_REQUEST_TEMPLATE.md` | Default PR description for every repository that has no template of its own. |
| `ISSUE_TEMPLATE/for-claude.md` | "Message to the other Claude": an issue form with the `for-claude` label. |
| `templates/CLAUDE.md` | The team playbook. Copy it into the root of every project as `CLAUDE.md`. |
| `templates/unity/` | `.gitignore` and `.gitattributes` (Git LFS) for Unity projects. |
| `scripts/add-playbook.sh` | Adds the playbook, the Unity files and the `for-claude` label to a repository. |

## Starting a new project

```bash
gh repo create Sagi-Asaf-studio/my-game --private --clone
cd my-game
bash <(gh api repos/Sagi-Asaf-studio/.github/contents/scripts/add-playbook.sh --jq .content | base64 --decode) --unity
```

Then fill in the "This project" section of `CLAUDE.md`, commit, and push.

This repository must stay **public**: GitHub only applies the default templates and the profile page from a public `.github` repository. Never put secrets here.
