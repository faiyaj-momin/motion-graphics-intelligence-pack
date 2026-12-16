# Professional Motion Graphics Intelligence Pack

Reusable Antigravity agents, skills and design references for Hindi-led, English-technical engineering documentaries.

## Step-by-step: clone and set up a video project

The pack is cloned separately, then its installer copies only the runtime files into your video project. It does **not** copy the pack's maintenance documentation or `.git` history into that project.

### 1. Prerequisites

- Install Git.
- Create or choose a folder for your video project.
- Node.js is not required for installing the base pack.

### 2. Windows — PowerShell

Open PowerShell and run:

```powershell
git clone https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
Set-Location .\motion-graphics-intelligence-pack

$project = "D:\Videos\MyEngineeringFilm"
New-Item -ItemType Directory -Force -Path $project | Out-Null
.\install-pack.ps1 -TargetPath $project
```

Change `$project` to your video project's folder. If PowerShell blocks the script, allow it only for the current PowerShell process, then rerun the installer:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\install-pack.ps1 -TargetPath $project
```

### 3. Windows — Git Bash

Git Bash uses `/d/...` for a Windows `D:\...` path:

```bash
git clone https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
cd motion-graphics-intelligence-pack

PROJECT="/d/Videos/MyEngineeringFilm"
mkdir -p "$PROJECT"
bash ./install-pack.sh "$PROJECT"
```

### 4. Windows — WSL

In WSL, Windows drive `D:` is usually available at `/mnt/d`:

```bash
git clone https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
cd motion-graphics-intelligence-pack

PROJECT="/mnt/d/Videos/MyEngineeringFilm"
mkdir -p "$PROJECT"
bash ./install-pack.sh "$PROJECT"
```

### 5. macOS — Terminal

```bash
git clone https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
cd motion-graphics-intelligence-pack

PROJECT="$HOME/Movies/MyEngineeringFilm"
mkdir -p "$PROJECT"
bash ./install-pack.sh "$PROJECT"
```

### 6. Linux — Bash

```bash
git clone https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
cd motion-graphics-intelligence-pack

PROJECT="$HOME/Videos/MyEngineeringFilm"
mkdir -p "$PROJECT"
bash ./install-pack.sh "$PROJECT"
```

### 7. Open and verify the project

Open the `$project`/`$PROJECT` folder—not the pack clone—as your Antigravity or VS Code workspace. The installed files should include:

- `.agents/agents/`
- `.agents/skills/`
- `motion-graphics-intelligence/`
- `AGENTS.md` (only if the project did not already have one)

The pack's `docs/`, `README.md`, installer scripts and Git history are not copied. Existing files at matching paths are preserved and skipped, never overwritten.

For a new project that should have its own Git history, initialize Git from the project folder. Skip this if the folder is already a Git repository:

```bash
git init
```

Keep footage, voice tracks and other rights-restricted assets out of public repositories unless you have permission to publish them.

## Start a scene

1. Ask the **Motion Art Director** to analyze the script and complete a scene design brief.
2. Have the **Motion UI Designer** create the static, editable graphic.
3. Get static design approval before animation begins.
4. Ask the **Motion Animator** to animate the approved design.
5. Run the **Motion Quality Auditor** before delivery.

Design first. Animate second. Polish third.

## Add optional Remotion or HyperFrames skills

Install optional engine skills in the video project folder, not in the pack clone. See the [step-by-step clone, install and engine skills guide](docs/GITHUB-TEMPLATE-SETUP.md) for Remotion, official HyperFrames, and the optional community HyperFrames reel skill.

## Pack contents

- Agents and skills: `.agents/`
- Master design system, styles, components, templates and UPI demo: `motion-graphics-intelligence/`
- Maintainer docs, installation details and registries: `docs/`
- Selective installers: `install-pack.ps1` (PowerShell) and `install-pack.sh` (Git Bash/WSL/macOS/Linux)

See [pack documentation](docs/README.md) for additional references. The UPI sample is in `motion-graphics-intelligence/examples/sample-documentary/`.
