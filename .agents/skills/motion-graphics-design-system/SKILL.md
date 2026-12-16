---
name: motion-graphics-design-system
description: Design consistent, information-first motion graphics UI, technical diagrams, charts and animated interfaces for technology documentaries. Use whenever creating or revising on-screen graphics or UI animation.
---

# Motion Graphics Design System

## Mission
Create motion graphics that explain a specific idea clearly and consistently. Never generate generic UI just to make a scene look technological. Every graphic must communicate a specific idea.

## Non-negotiable principles
Before creating an animation, define:
- What information must the viewer understand?
- What is the primary visual element?
- Where should the viewer look first?
- How should the information appear?
- What motion best explains the mechanism?
- How will this scene connect to the next?

**Design first. Animate second. Polish third.**

If accurate text, charts or technical diagrams are required, generate them as editable vector or code-based elements instead of relying on AI-generated video text.

## Workflow
1. Read the narration, research and storyboard. Extract one core takeaway and all facts that must be exact.
2. Complete `templates/scene-design-brief.md`. Split scenes containing multiple unrelated ideas.
3. Establish hierarchy: primary focal point, secondary labels, tertiary context. Use one dominant focal point per shot.
4. Read `references/design-system.md`. Reuse typography, color semantics, spacing, alignment, line weights, components and motion conventions. Do not invent a new style per scene.
5. Choose the simplest visual form: flow diagram for process, node map for networks, chart for quantities, comparison layout for contrasts, map for geography, layered diagram for architecture, UI mockup for interface interaction.
6. Build precise text, values, charts and diagrams as editable SVG, HTML/CSS, Canvas, React or other code-based assets. Keep text editable; keep data separate from presentation where practical. Use AI video only for atmosphere or non-literal background motion, not exact information.
7. Animate to explain sequence, direction, cause/effect, transformation, scale or status. Remove motion that explains nothing.
8. Plan entrance, reveal order, reading hold, emphasis, exit and transition. Fit timing to narration and viewer reading time.
9. Render and inspect a still frame before animation. Then preview the animation and check continuity with adjacent scenes.

## Required output for each scene
- One-sentence viewer takeaway
- Completed scene design brief
- Layout and visual hierarchy
- Component inventory
- Exact on-screen copy and data
- Motion sequence with timing
- Editable implementation plan or source
- Continuity notes
- QC result and unresolved issues

## Reject and redesign if
- UI is decorative rather than explanatory;
- there is no obvious first focal point;
- text or values are inaccurate or invented;
- exact text is baked into generated video;
- every element competes for attention;
- style changes without documented reason;
- motion obscures information or adds no explanatory value.
