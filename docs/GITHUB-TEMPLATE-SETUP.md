# GitHub Template Setup

## Repository

- Suggested owner: `faiyaj-momin`
- Suggested name: `motion-graphics-intelligence-pack`
- Visibility selected: Public
- Suggested URL: `https://github.com/faiyaj-momin/motion-graphics-intelligence-pack`

Public means anyone can view and clone this repository. For personal-only access, use a private repository instead.

The repository is already published at the URL above. To make it a GitHub template, open **Settings → General → Template repository** and enable **Template repository**.

## Use in another project

Clone this pack separately and install only its runtime files:

```powershell
git clone https://github.com/faiyaj-momin/motion-graphics-intelligence-pack.git
Set-Location .\motion-graphics-intelligence-pack
.\install-pack.ps1 -TargetPath "D:\path\to\your-video-project"
```

## Licence boundary

- Existing project-authored docs and custom skills are included.
- External skill source files with a confirmed licence are included with attribution/licence copies.
- Remotion's upstream skill files are excluded from Git by `.gitignore` until their redistribution licence is confirmed. The locally installed copies remain in this working folder.
- The custom `remotion-video-production` guide remains included.
- Do not add a blanket root licence without reviewing the included third-party licences.
- The selective installer also skips Remotion upstream skill folders if run from this local workspace.

The installer does not copy `docs/`, root reports, repository setup notes or the source repository's `.git` folder.
