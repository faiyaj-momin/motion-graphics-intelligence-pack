# Technical Diagram Components

## Network node
- Purpose: identifiable participant or system
- Bounds: 280×112px default
- Text: short title, optional technical identifier
- States: normal, active, complete, warning
- Motion: entrance, activation highlight, state change

## Connection line
- Purpose: communicate actual direction
- Style: 3px stroke, arrowhead separated from source geometry
- States: idle, active, complete
- Motion: draw or directional token; never imply unsupported latency

## Process step
- Purpose: one stage in a researched process
- Layout: sequential block with short title and optional identifier
- Motion: entrance and active state; no stagger without narration order

## Architecture layer
- Purpose: one bounded system or responsibility
- Layout: aligned rectangle or stack
- Motion: layer separation, reveal or directed trace
