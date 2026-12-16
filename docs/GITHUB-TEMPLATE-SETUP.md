# GitHub Clone and Install Guide

This guide installs the pack into a video project without copying the pack's maintainer reports, setup guides or `.git` history into that project.

## What gets installed

The installer copies:

- `.agents/agents/`
- `.agents/skills/` except the five Remotion upstream folders without a confirmed redistribution licence
- `motion-graphics-intelligence/` (design system, styles, components, templates and UPI example)
- `AGENTS.md`, only if the target project does not already have one

It does **not** copy `docs/`, root reports, `README.md`, `.gitignore`, `install-pack.*` or the pack repository's `.git` folder. Existing destination files are skipped, not overwritten.

## Before starting

1. Install Git for your operating system.
2. Make sure your video project folder already exists.
3. Keep the pack clone separate from the video project folder.
4. Do not put private footage, voice tracks or rights-restricted assets in this public repository.

Repository: <https://github.com/faiyaj-momin/motion-graphics-intelligence-pack>

## Windows — PowerShell

Open PowerShell. Change `$target` to the existing folder for your video project:

```powershell
git clone https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
Set-Location .\motion-graphics-intelligence-pack

$target = "D:\Videos\MyEngineeringFilm"
New-Item -ItemType Directory -Force -Path $target | Out-Null

.\install-pack.ps1 -TargetPath $target
```

If PowerShell says script execution is disabled, do not change the machine-wide execution policy. Run this one script in the current process instead:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\install-pack.ps1 -TargetPath $target
```

Open `$target` as the workspace in Antigravity/VS Code.

## Windows — Git Bash

Git Bash uses Unix-style paths. For example, `D:\Videos\MyEngineeringFilm` is `/d/Videos/MyEngineeringFilm`.

```bash
git clone https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
cd motion-graphics-intelligence-pack

TARGET="/d/Videos/MyEngineeringFilm"
mkdir -p "$TARGET"
bash ./install-pack.sh "$TARGET"
```

## Windows — WSL Bash

In WSL, Windows drive `D:` is usually available at `/mnt/d`:

```bash
git clone https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
cd motion-graphics-intelligence-pack

TARGET="/mnt/d/Videos/MyEngineeringFilm"
mkdir -p "$TARGET"
bash ./install-pack.sh "$TARGET"
```

For best performance, a project stored inside the WSL Linux filesystem (for example `~/projects/my-film`) can be preferable to `/mnt/d`.

## macOS — Terminal

Use the full path of your existing project folder. This example creates a new folder under `~/Movies`:

```bash
git clone https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
cd motion-graphics-intelligence-pack

TARGET="$HOME/Movies/MyEngineeringFilm"
mkdir -p "$TARGET"
bash ./install-pack.sh "$TARGET"
```

## Linux — Bash

```bash
git clone https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
cd motion-graphics-intelligence-pack

TARGET="$HOME/Videos/MyEngineeringFilm"
mkdir -p "$TARGET"
bash ./install-pack.sh "$TARGET"
```

## Verify the installation

On PowerShell:

```powershell
Get-ChildItem $target
Test-Path "$target\.agents\agents\motion-art-director.md"
Test-Path "$target\.agents\skills\motion-graphics-design-system\SKILL.md"
Test-Path "$target\motion-graphics-intelligence\templates\scene-design-brief.md"
Test-Path "$target\docs"
```

The first three checks should return `True`. On a new, empty target, the last should return `False`; if your project already had a `docs/` folder, it will remain untouched.

On Bash:

```bash
test -f "$TARGET/.agents/agents/motion-art-director.md" && echo "agent: OK"
test -f "$TARGET/.agents/skills/motion-graphics-design-system/SKILL.md" && echo "master skill: OK"
test -f "$TARGET/motion-graphics-intelligence/templates/scene-design-brief.md" && echo "design brief: OK"
test ! -e "$TARGET/docs" && echo "maintenance docs omitted: OK"
```

## Existing project files and Git remotes

- The installer never overwrites a same-path file.
- If the target already has `AGENTS.md`, it is preserved. Review the pack's rules and merge relevant lines manually.
- The installer does not copy the pack's `.git` folder or change the target project's Git remote.
- If the target is already a Git repository, its current `origin` remains unchanged.
- If this is a new project, create its own GitHub repository and remote from the target folder; do not push the pack clone as your video project.

## GitHub template option

The pack is already published at the repository URL above. To create a separate repository from GitHub's **Use this template** button, first enable **Settings → General → Template repository** on the pack. That option copies the entire repository, including `docs/`. For a cleaner existing video project, prefer the clone-plus-installer steps in this guide.

## Licence and media notes

- Remotion's upstream skill files are omitted pending confirmation of redistribution rights. The locally authored `remotion-video-production` guide remains available.
- The pack repository is public; anyone can view and clone it.
- Keep personal footage, voiceovers and third-party media out of a public repo unless you have the appropriate rights. Consider Git LFS or private storage for large source assets.
