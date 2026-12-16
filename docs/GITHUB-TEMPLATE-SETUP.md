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

## Add optional Remotion skills

Install these in the **video project folder**, not in the master pack clone. The commands work in PowerShell, Windows Git Bash/WSL, macOS Terminal and Linux Bash; run them from the target project's root.

Use Node.js 22.20 or newer for the current `skills` CLI.

### If this is already a Remotion project

```bash
npx remotion skills add
```

### If you want the skills but Remotion is not installed yet

```bash
npx skills add remotion-dev/skills --agent antigravity
```

In the interactive selector, choose only what the project needs, for example:

- `remotion-best-practices`
- `remotion-markup`
- `remotion-interactivity`
- `remotion-render`
- `remotion-maps` only for map/geospatial scenes

The CLI's Antigravity target installs project skills under `.agents/skills/`. Verify the selected skill's `SKILL.md` exists there and reopen/reload the workspace if it does not appear.

Official instructions: <https://www.remotion.dev/docs/agents/skills>

The Remotion upstream skill repository has no standalone licence confirmed in this pack's review. Install them directly for local use, and do not commit or redistribute their copied files in a public repo until their applicable licence terms are verified. This is separate from the locally authored `remotion-video-production` skill already included in the pack.

## Add official HyperFrames skills

HyperFrames skills need Node.js 22.19 or newer. From the target project root:

```bash
npx skills add heygen-com/hyperframes --agent antigravity
```

In the selector, start with the core workflow skills:

- `hyperframes` — composition and rendering principles
- `hyperframes-cli` — project, preview, check and render commands
- `hyperframes-registry` — use existing editable blocks before building custom effects

Choose `media-use` only if you need media sourcing or voice/music workflows; some features use a HeyGen sign-in or credits. Avoid `reverse-any-video` unless you have checked its Pro requirement and have rights to use the source video.

After installing the HyperFrames CLI in the video project, run this there to sync its skills with the CLI version:

```bash
npx hyperframes skills update
```

Official source and install notes: <https://github.com/heygen-com/hyperframes>

### Optional HyperFrames reel skill

For a beat-synced showreel workflow, install the community `hyperframes-motion-reel` skill separately:

```bash
npx skills add VisualxIntelligence/motion-tools-and-skills --skill hyperframes-motion-reel --agent antigravity
```

This is a third-party recipe, not an official HyperFrames skill. It relies on the official HyperFrames domain skills above. Keep this pack's master visual system and the Art Director's factual approval gate in force; do not use its showreel-oriented creative direction to invent documentary facts.

## Licence and media notes

- Remotion's upstream skill files are omitted pending confirmation of redistribution rights. The locally authored `remotion-video-production` guide remains available.
- HyperFrames' official framework is Apache-2.0; review terms of any optional provider, media catalogue or paid feature separately.
- The pack repository is public; anyone can view and clone it.
- Keep personal footage, voiceovers and third-party media out of a public repo unless you have the appropriate rights. Consider Git LFS or private storage for large source assets.
