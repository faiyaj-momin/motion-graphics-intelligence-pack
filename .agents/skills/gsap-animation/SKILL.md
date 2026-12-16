---
name: gsap-animation
description: Implements documented GSAP timelines for DOM and SVG motion graphics.
---
# GSAP Animation

## Purpose
Build interruptible, synchronized GSAP animations after static approval.

## Required inputs
- Approved static source
- Timeline brief
- Target browser or runtime
- Reduced-motion requirements

## Workflow
1. Load `gsap-core` and `gsap-timeline`.
2. Add labels and defaults.
3. Use transform/opacity for compositor-friendly motion.
4. Use GSAP plugins only when required.
5. Use `gsap.matchMedia()` for responsive and reduced-motion variants.
6. Revert contexts and kill timelines on teardown.
7. Review performance with `gsap-performance`.

## Quality checklist
- [ ] Static composition was approved
- [ ] Timeline follows cue sheet
- [ ] Text is never obscured
- [ ] Timelines are interruptible
- [ ] Cleanup is complete
- [ ] Reduced motion is present

## Expected outputs
- GSAP source
- Timeline labels
- Reduced-motion variant
