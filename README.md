# Professional Motion Graphics Intelligence Pack

Reusable Antigravity agents, skills and design references for Hindi-led, English-technical engineering documentaries.

## Install into an existing video project

Clone this repository separately, then run the installer. It copies only runtime files and does not copy maintainer reports or GitHub setup documentation:

```powershell
git clone https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
Set-Location .\motion-graphics-intelligence-pack
.\install-pack.ps1 -TargetPath "D:\path\to\your-video-project"
```

The installer adds `.agents/agents/`, `.agents/skills/`, `motion-graphics-intelligence/` and `AGENTS.md`. Existing same-path files are skipped, not overwritten.
For Windows Git Bash/WSL, macOS or Linux, use [`install-pack.sh`](install-pack.sh). Full commands for each platform are in the [clone and install guide](docs/GITHUB-TEMPLATE-SETUP.md).

## Start a scene

1. Use the Motion Art Director and the scene brief.
2. Approve the static design.
3. Implement editable graphics and animation.
4. Run the Motion Quality Auditor before delivery.

## Pack contents

- Agents and skills: `.agents/`
- Master design system, styles, components, templates and demo: `motion-graphics-intelligence/`
- Maintainer docs and installation/licence registries: `docs/`
- Selective installers: `install-pack.ps1` (PowerShell) and `install-pack.sh` (Bash)

See [pack documentation](docs/README.md) for registry and maintainer references. The UPI sample is in `motion-graphics-intelligence/examples/sample-documentary/`.
