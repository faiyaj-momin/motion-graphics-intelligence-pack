# Motion Graphics Intelligence Architecture Report

## System architecture

The system uses the existing `motion-graphics-design-system` as the master authority.
Specialized agents own concept, design, implementation and quality.
Focused custom skills define production behavior.
Installed external skills provide technical implementation depth.

## Pipeline

SCRIPT → VISUAL CONCEPT DISCOVERY → MOTION ART DIRECTOR → SCENE DESIGN BRIEF → MOTION UI DESIGNER → STATIC GRAPHIC DESIGN → QUALITY REVIEW → DESIGN APPROVAL → MOTION ANIMATOR → ANIMATION IMPLEMENTATION → MOTION QUALITY AUDITOR → FINAL RENDER

## Authority rules

- The Master skill cannot be overridden by external or custom skills.
- Static design is approved before animation.
- Facts and exact values require source evidence.
- Important text and diagrams remain editable.
- Generated media is limited to unverified atmospheric or non-literal use.

## Workspace structure

- Agents: `.agents/agents/`
- Custom and external skills: `.agents/skills/`
- Pack documentation: `motion-graphics-intelligence/`
- Master skill: `.agents/skills/motion-graphics-design-system/`
