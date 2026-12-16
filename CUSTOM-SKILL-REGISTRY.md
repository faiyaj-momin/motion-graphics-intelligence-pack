# Custom Skill Registry

Each registry entry is discoverable under `.agents/skills/`.
Existing external skills are linked by name where a dedicated implementation capability already exists.

| Category | Skills |
|---|---|
| Design intelligence | `visual-design-principles`, `motion-art-direction`, `professional-ui-design`, `visual-hierarchy`, `design-system-management` |
| Motion graphics | `cinematic-motion-graphics`, `infographic-animation`, `technical-diagram-design`, `data-visualization`, `kinetic-typography` |
| Animation engineering | `gsap-animation`, `remotion-video-production`, `svg-animation`, `motion-choreography`, `animation-transitions` |
| Quality control | `visual-consistency-audit`, `animation-quality-review`, `motion-performance-optimization`, `typography-readability`, `documentary-graphics-quality-control` |

## External skill routing

- GSAP implementation: `gsap-animation` routes to `gsap-core`, `gsap-timeline` and `gsap-performance`.
- Motion sequencing: `motion-choreography` routes to `emil-choreograph`.
- Remotion: `remotion-video-production` routes to `remotion-markup` and `remotion-best-practices`.
- SVG diagrams: `technical-diagram-design` and `svg-animation` route to `animated-diagrams`.
- Final video review: `documentary-graphics-quality-control` routes to `video-release-qa`.
