---
name: infographic-animation
description: Animates charts, counters, process diagrams and infographics without changing source data.
---
# Infographic Animation

## Purpose
Reveal infographic information in a truthful, legible sequence.

## Required inputs
- Source data and units
- Approved static chart
- Narration cues
- Component states

## Workflow
1. Identify each data claim and its reveal beat.
2. Animate data representations, not decorative values.
3. Preserve axes and legends through the reveal.
4. Hold totals and final comparisons.
5. Pair counters with labels and units.
6. Verify that all interpolations are plausible and never imply false precision.

## Technical guidance
- Use SVG or code-based charts
- Keep source values separate from presentation
- Avoid count-up values for data that is not continuous
- Use GSAP or Remotion based on the project engine
- Route implementation details to `gsap-timeline`, `remotion-markup` or `emil-choreograph`

## Quality checklist
- [ ] No axis or scale distortion
- [ ] Units remain visible
- [ ] Totals and labels agree
- [ ] Animation does not imply false sequence
- [ ] Data hold is sufficient

## Expected outputs
- Animated chart
- Cue sheet
- Static fallback
