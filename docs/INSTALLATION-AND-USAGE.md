# Installation and Usage

## Discoverability

Antigravity-compatible agent and skill files use:

- `.agents/agents/*.md`
- `.agents/skills/*/SKILL.md`

To install into an existing project without bringing maintainer `.md` files, clone the pack separately and run:

```powershell
.\install-pack.ps1 -TargetPath "D:\path\to\your-video-project"
```

The installer copies only `.agents/agents/`, eligible `.agents/skills/`, `motion-graphics-intelligence/` and `AGENTS.md`. Existing files are skipped, never overwritten. The target directory must already exist. Remotion upstream skill folders are skipped pending licence confirmation.

No package dependency is required for the documentation system.

## Start a scene

1. Use `motion-art-director` to analyze the script.
2. Copy `motion-graphics-intelligence/templates/scene-design-brief.md`.
3. Build the static design with `motion-ui-designer`.
4. Run visual review.
5. Obtain Art Director static approval.
6. Animate with `motion-animator`.
7. Run `motion-quality-auditor`.

## Implementation routing

- SVG-only: `svg-animation`
- GSAP: `gsap-animation`
- Remotion: `remotion-video-production`
- Choreography: `motion-choreography`
- Readability: `typography-readability`

## Sample

Open `motion-graphics-intelligence/examples/sample-documentary/index.html` in a browser.
