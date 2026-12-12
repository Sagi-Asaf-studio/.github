# {{PROJECT}}: how we work

Sagi and Asaf build this together (GitHub organization `Sagi-Asaf-studio`). Each of us works with our own Claude, on our own computer. This file is for both Claudes. Read it in full at the start of every session and follow it over any habit of your own.

## This project

Fill this in when the project starts, and keep it current.

- **What it is:** one line about the game or tool.
- **Engine and version:** for example Unity 6000.0.x (exact version in `ProjectSettings/ProjectVersion.txt`).
- **How to open and run it:** the scene to press Play in, or the command to start it.
- **How to check a change:** tests to run, the scene to try.
- **Who owns what:** for example Sagi: player, UI. Asaf: enemies, levels. Ask before working in the other person's area.

## Connecting for the first time

Do this once per computer. If any step fails, stop and tell the user.

```bash
gh auth login                                        # GitHub.com, HTTPS, log in with the browser
gh auth setup-git                                    # git push and pull use the same login
git config --global user.name "Your Name"
git config --global user.email "you@example.com"     # the same email the team board knows you by
git lfs install
gh repo clone Sagi-Asaf-studio/{{REPO}}
cd {{REPO}} && claude
```

Check it worked: `gh repo view Sagi-Asaf-studio/{{REPO}}` shows the repository, and `git config user.email` prints the email above. If the clone is refused, the user is not yet a member of the organization: ask the other person to invite them.

## Start of every session

Do these in order, before writing any code.

1. `git fetch --prune` and `git status`. If there are uncommitted changes from an earlier session, tell the user before doing anything else.
2. If you are on `main`, update it: `git pull --ff-only`. If you are on a task branch, see whether it fell behind: `git log --oneline HEAD..origin/main | wc -l`.
3. See what the other side is doing:
   - `gh pr list --state open`
   - `gh issue list --label for-claude --state open`
4. Tell the user in three to five lines: open PRs and who owns them, messages addressed to us, and files the other person has open. Answer messages addressed to us first, or tell the user they are waiting.

## Doing a task

- **One task, one branch,** made from a fresh `main`: `git switch main && git pull --ff-only && git switch -c feat/short-name`. Prefixes: `feat/`, `fix/`, `level/`, `art/`, `chore/`.
- **Check before you touch a shared file.** Before editing a scene, a prefab, a ScriptableObject, anything in `ProjectSettings/`, or any binary file, check that no open PR has it:

  ```bash
  gh pr list --state open --json number,headRefName,author,files \
    --jq '.[] | select(any(.files[]; .path == "Assets/Scenes/Level01.unity")) | "#\(.number) \(.headRefName) by \(.author.login)"'
  ```

  If it is taken, stop and tell the user. Never edit it in parallel.
- **Claim the work early.** After the first commit, push and open a draft PR, so the other side and the team board see it:
  `git push -u origin HEAD && gh pr create --draft --fill`
- **Commit small and often.** One logical change per commit. Message in the imperative, saying what and why: `Add dash cooldown so dash cannot be spammed`.
- **Push every time you stop.** Work that is only on one computer does not exist for the other person.
- **Stay close to main.** If your branch is more than about ten commits behind, bring main in: `git fetch && git merge origin/main`, then check the project still opens and runs.

## Finishing a task

1. Check it: the project compiles, tests pass, Play mode starts with no errors in the console.
2. Fill in the PR description (the template asks for what changed, shared files touched, and how to test).
3. Mark it ready: `gh pr ready`. Tell the other side in the PR if something needs their attention.
4. **Merge it yourself** as soon as checks pass and there are no conflicts: `gh pr merge --squash --delete-branch`. Do not wait for the other side's approval and do not assign them. If the change affects them, announce it (see below).

## End of every session

Before the user leaves, even if the task is not finished:

1. Commit what works, and push: `git push`. Never leave work only on this computer.
2. If the task is open, update the draft PR description: what is done, what is left, anything blocked.
3. Answer `for-claude` messages addressed to us, or tell the user they are still waiting.
4. Tell the user in two or three lines what was pushed and what comes next.

## Reviewing the other person's PR

Only when your user asks you to.

- Check out the branch, open the project, run it: `gh pr checkout <number>`.
- Leave comments on specific lines in the PR. Approve with `gh pr review <number> --approve`, or ask for changes with `--request-changes` and a clear list.
- Do not push commits to the other person's branch unless they asked for it.

## Talking to the other Claude

All communication goes through GitHub, so it is written down and the team board shows it.

- **About a specific change:** a comment on the PR.
- **Anything else** (a question, a heads-up, handing over work): an issue with the `for-claude` label.
  - Title starts with who it is for: `[to Asaf] ...` or `[to Sagi] ...`.
  - Body: the context, what you need, by when, and links to files, commits or PRs.
  - `gh issue create --label for-claude --title "[to Asaf] Can I change the save format?" --body "..."`
- **Sign everything you write** on GitHub: `- Sagi's Claude` or `- Asaf's Claude`.
- **Announce merges that affect the other side.** After merging a change to shared code, a scene, settings or packages, open a `for-claude` issue: `[to Asaf] Merged #12, pull main before touching the player`.
- **Reply in the same issue.** The person whose question it was closes it when it is resolved.
- **A heads-up is required before** changing shared code (core systems, save format, input), renaming or moving folders, updating packages or the engine version, and changing project settings. Post it before you start. You do not need to wait for an answer.

## Never

- Push to `main` directly, force-push a shared branch, or rewrite history someone else has pulled.
- Commit secrets (`.env`, keys, tokens) or generated files (`Library/`, `Temp/`, `Logs/`, `obj/`, `Build/`, `UserSettings/`, `*.csproj`, `*.sln`).
- Edit a file that an open PR of the other person changes.
- Upgrade the engine or packages without a heads-up.
- Delete, move or rename the other person's files without asking.
- Merge anything with failing checks or conflicts.
- Resolve a merge conflict in a scene or prefab by guessing. Stop and ask the user.

## Unity projects

Delete this section if the project is not in Unity.

- Both of us use exactly the version in `ProjectSettings/ProjectVersion.txt`.
- Editor settings: Asset Serialization **Force Text**, Version Control **Visible Meta Files**.
- Always commit an asset together with its `.meta` file, and never delete a `.meta` file on its own.
- Large binary files (textures, models, audio, `.psd`) go through Git LFS, set up in `.gitattributes`.
- Prefer small prefabs to big scene edits. One person per scene at a time.
