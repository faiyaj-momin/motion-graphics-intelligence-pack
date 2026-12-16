# Motion Design Architecture

## Authority hierarchy

1. Existing project instructions and approved visual bible.
2. `motion-graphics-design-system` as the master motion and visual authority.
3. Focused supporting skills for implementation and quality.
4. External repos are sources of capability, not independent competing systems.

## Design-first production workflow

1. **Understand:** extract narration, facts and one viewer takeaway.
2. **Brief:** complete the scene design brief.
3. **Art direct:** define visual form, focal point and hierarchy.
4. **Approve:** approve a still/static frame.
5. **Implement:** build editable vector or code-based elements.
6. **Animate:** sequence motion to explain the mechanism or relationship.
7. **Polish:** adjust restraint, timing and continuity.
8. **Audit:** validate still and motion quality before delivery.

## Responsibility routing

- `motion-art-director`: concept, composition, visual direction and static approval.
- `motion-ui-designer`: typography, tokens, layout, components and editable graphics.
- `motion-animator`: GSAP, Remotion, SVG and timeline implementation.
- `motion-quality-auditor`: accuracy, readability, consistency and motion QC.

## Unified standards

- Canvas: 1920×1080, 16:9 by default; preserve project-specific overrides.
- Typography: approved project fonts first; otherwise a restrained sans-serif family with defined roles.
- Color: semantic `Background`, `Surface`, `Primary`, `Secondary`, `Accent`, `Muted`, plus meaningful status colors.
- Grid: consistent alignment, safe margins and spacing scale.
- Components: title, label, metric, node, connector, step, callout, chart, legend, annotation, lower-third and panel.
- Infographics: choose the simplest structure that communicates the idea.
- Diagrams: use semantic SVG and exact editable labels.
- Charts: keep source data separate and verify units and values.
- Technical diagrams: preserve mechanism accuracy and editable source.
- Motion: explain sequence, direction, cause/effect, transformation, scale or state.
- Timing: entrances 0.3–0.6 s, mechanism 1–4 s, important holds 1.5–3 s+, transitions 0.3–0.8 s unless the narrative requires otherwise.
- Easing: ease-out for entrances, ease-in for exits, ease-in-out for on-screen movement, linear for constant travel.
- Reduced motion: reduce or remove position movement while retaining meaningful state and opacity changes.

## Conflict handling

Use the master system for visual authority and project-specific tokens.
GSAP and Remotion skills define implementation correctness.
UI critique skills may improve hierarchy and accessibility but must not replace documentary facts or approved branding.
For setup-heavy generators or media providers, require source assets and separate approval before paid generation or dependencies.
