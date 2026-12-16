---
name: motion-performance-optimization
description: Optimizes motion for smooth delivery and stable rendering.
---
# Motion Performance Optimization

## Purpose
Prevent jank and delivery failures in motion graphics compositions.

## Required inputs
- Source and render target
- Animation timeline
- Device/platform constraints
- Performance measurements

## Workflow
1. Profile the heaviest elements.
2. Prefer transform and opacity.
3. Reduce costly filters, shadows and continuous effects.
4. Batch SVG or DOM updates.
5. Avoid layout reads/writes in loops.
6. Test at target resolution and FPS.
7. Route GSAP work to `gsap-performance`.

## Quality checklist
- [ ] No layout thrashing
- [ ] No unnecessary rasterization
- [ ] Stable frame cadence
- [ ] Reduced-motion variant
- [ ] Rendered frames are complete

## Expected outputs
- Performance report
- Optimized source
- Remaining limitations
