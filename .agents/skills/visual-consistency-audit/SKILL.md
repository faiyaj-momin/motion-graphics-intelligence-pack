---
name: visual-consistency-audit
description: Audits visual consistency across scenes and components.
---
# Visual Consistency Audit

## Purpose
Detect drift in style, hierarchy and component reuse.

## Required inputs
- Scene stills
- Episode style reference
- Component inventory
- Approved scene briefs

## Workflow
1. Compare grid, safe margins and alignment.
2. Compare typography roles and colors.
3. Compare component geometry and states.
4. Compare reveal and exit patterns.
5. Flag intentional exceptions.
6. Assign P0/P1/P2 severity.

## Quality checklist
- [ ] System tokens are reused
- [ ] Components match adjacent scenes
- [ ] Style exceptions are documented
- [ ] Hindi/English labels remain consistent
- [ ] Visual continuity is preserved

## Expected outputs
- Consistency report
- Drift list
- Revision instructions
