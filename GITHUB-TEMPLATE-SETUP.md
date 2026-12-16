# GitHub Template Setup

## Repository

- Suggested owner: `faiyaj-momin`
- Suggested name: `motion-graphics-intelligence-pack`
- Visibility selected: Public
- Suggested URL: `https://github.com/faiyaj-momin/motion-graphics-intelligence-pack`

Public means anyone can view and clone this repository. For personal-only access, use a private repository instead.

## Current limitation

This workspace does not have the GitHub CLI or a configured remote. Create the empty repository on GitHub, then push this local repository using the commands below.

## Create and push

1. On GitHub, create `motion-graphics-intelligence-pack` under `faiyaj-momin`.
2. Select **Public**.
3. Do not initialize it with a README, license or `.gitignore` (these files already exist locally).
4. In PowerShell from this folder, run:

```powershell
git remote add origin https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
git push -u origin main
```

5. To make it a GitHub template, open **Settings → General → Template repository** and enable **Template repository**.
6. Use **Use this template** to create future copies, or clone directly:

```powershell
git clone https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
```

## Licence boundary

- Existing project-authored docs and custom skills are included.
- External skill source files with a confirmed licence are included with attribution/licence copies.
- Remotion's upstream skill files are excluded from Git by `.gitignore` until their redistribution licence is confirmed. The locally installed copies remain in this working folder.
- The custom `remotion-video-production` guide remains included.
- Do not add a blanket root licence without reviewing the included third-party licences.

## Use in another project

Clone this pack, then copy `.agents/agents/`, `.agents/skills/`, `AGENTS.md` and `motion-graphics-intelligence/` into the target project. Merge existing files without overwriting them.
