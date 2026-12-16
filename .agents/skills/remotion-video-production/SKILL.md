---
name: remotion-video-production
description: Builds frame-accurate Remotion compositions and exports for motion graphics scenes.
---
# Remotion Video Production

## Purpose
Create deterministic, editable React compositions for programmatic video.

## Required inputs
- Approved static React or SVG design
- Composition dimensions and FPS
- Timeline/cue sheet
- Audio and caption tracks

## Workflow
1. Load `remotion-markup` and `remotion-best-practices`.
2. Use `useCurrentFrame()` and `useVideoConfig()`.
3. Keep frame calculations in the smallest needed component.
4. Preserve exact text in JSX/SVG.
5. Build scene timing and transitions.
6. Preview in Remotion Studio.
7. Render or export only when explicitly requested.

## Quality checklist
- [ ] Frame calculations are FPS-aware
- [ ] Composition is deterministic
- [ ] Text and data are exact
- [ ] Audio/caption sync is verified
- [ ] Source remains editable

## Expected outputs
- Remotion composition
- Cue map
- Preview
- Render instructions
