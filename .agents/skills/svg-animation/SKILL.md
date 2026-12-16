---
name: svg-animation
description: Animates semantic SVG nodes, paths, arrows and technical diagrams.
---
# SVG Animation

## Purpose
Use SVG for precise, editable geometry and technical animation.

## Required inputs
- Semantic SVG
- Node/edge identifiers
- Timeline order
- Mechanism explanation

## Workflow
1. Add stable IDs to nodes and edges.
2. Separate geometry, text and animation state.
3. Animate direction and sequence with transforms, stroke and opacity.
4. Keep labels outside moving geometry where possible.
5. Maintain readable arrowheads.
6. Include static fallback.

## Quality checklist
- [ ] SVG remains semantic
- [ ] Labels do not collide
- [ ] Lines and arrowheads stay aligned
- [ ] Motion explains sequence
- [ ] Reduced motion preserves final state

## Expected outputs
- Editable SVG source
- Timeline hooks
- Static fallback
